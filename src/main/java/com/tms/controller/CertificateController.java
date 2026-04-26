package com.tms.controller;

import com.tms.dao.TraineeDAO;
import com.tms.model.Certificate;
import com.tms.model.Enrollment;
import com.tms.model.Trainee;
import com.tms.service.CertificateService;
import com.tms.service.EnrollmentService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.nio.file.Files;
import java.util.List;

@WebServlet(urlPatterns = {"/trainee/certificates",
        "/trainee/certificate/download",
        "/instructor/certificate/issue"})
public class CertificateController extends HttpServlet {

    private final CertificateService certificateService = new CertificateService();
    private final EnrollmentService enrollmentService = new EnrollmentService();
    private final TraineeDAO traineeDAO = new TraineeDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        switch (path) {
            case "/trainee/certificates":
                showCertificates(request, response);
                break;
            case "/trainee/certificate/download":
                handleDownload(request, response);
                break;
            default:
                response.sendRedirect(
                    request.getContextPath() + "/trainee/dashboard");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        if (path.equals("/instructor/certificate/issue")) {
            handleIssueCertificate(request, response);
        } else {
            response.sendRedirect(
                request.getContextPath() + "/instructor/dashboard");
        }
    }

    private void showCertificates(HttpServletRequest request,
                                   HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        int userId = (int) session.getAttribute("userId");
        Trainee trainee = traineeDAO.findByUserId(userId);

        if (trainee != null) {
            List<Certificate> certificates =
                certificateService.getCertificatesByTrainee(trainee);
            request.setAttribute("certificates", certificates);
            request.setAttribute("trainee", trainee);
        }

        request.getRequestDispatcher(
            "/WEB-INF/views/trainee/certificates.jsp")
            .forward(request, response);
    }

    private void handleDownload(HttpServletRequest request,
                                 HttpServletResponse response)
            throws IOException {

        int certificateId = Integer.parseInt(
            request.getParameter("certificateId"));
        Certificate certificate =
            certificateService.getAllCertificates().stream()
                .filter(c -> c.getCertificateId() == certificateId)
                .findFirst().orElse(null);

        if (certificate == null || certificate.getFilePath() == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND,
                "Certificate not found.");
            return;
        }

        File file = new File(certificate.getFilePath());
        if (!file.exists()) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND,
                "Certificate file not found.");
            return;
        }

        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition",
            "attachment; filename=certificate_" + certificateId + ".pdf");
        response.setContentLength((int) file.length());

        try (OutputStream out = response.getOutputStream()) {
            Files.copy(file.toPath(), out);
        }
    }

    private void handleIssueCertificate(HttpServletRequest request,
                                         HttpServletResponse response)
            throws IOException {
        try {
            int enrollmentId = Integer.parseInt(
                request.getParameter("enrollmentId"));
            Enrollment enrollment =
                enrollmentService.getEnrollmentsByTrainee(
                    traineeDAO.findByUserId(
                        (int) request.getSession().getAttribute("userId")))
                    .stream()
                    .filter(e -> e.getEnrollmentId() == enrollmentId)
                    .findFirst().orElse(null);

            if (enrollment != null) {
                String uploadDir = getServletContext()
                    .getRealPath("/assets/uploads");
                certificateService.issueCertificate(enrollment, uploadDir);
            }
        } catch (Exception e) {
            System.err.println("❌ Error issuing certificate: " + e.getMessage());
        }
        response.sendRedirect(
            request.getContextPath() + "/instructor/dashboard");
    }
}

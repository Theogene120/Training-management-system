package com.tms.controller;

import com.tms.dao.TraineeDAO;
import com.tms.dao.CourseDAO;
import com.tms.model.Course;
import com.tms.model.SuspensionRequest;
import com.tms.model.Trainee;
import com.tms.service.SuspensionService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/trainee/suspension/request",
        "/admin/suspension/review", "/admin/suspension/approve",
        "/admin/suspension/reject", "/admin/suspension/list"})
public class SuspensionController extends HttpServlet {

    private final SuspensionService suspensionService = new SuspensionService();
    private final TraineeDAO traineeDAO = new TraineeDAO();
    private final CourseDAO courseDAO = new CourseDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        switch (path) {
            case "/admin/suspension/list":
                showSuspensionList(request, response);
                break;
            case "/admin/suspension/review":
                showReview(request, response);
                break;
            case "/trainee/suspension/request":
                showSuspensionRequestForm(request, response);
                break;
            default:
                response.sendRedirect(
                    request.getContextPath() + "/admin/dashboard");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        switch (path) {
            case "/trainee/suspension/request":
                handleSubmitRequest(request, response);
                break;
            case "/admin/suspension/approve":
                handleApprove(request, response);
                break;
            case "/admin/suspension/reject":
                handleReject(request, response);
                break;
            default:
                response.sendRedirect(
                    request.getContextPath() + "/admin/dashboard");
        }
    }

    private void showSuspensionList(HttpServletRequest request,
                                     HttpServletResponse response)
            throws ServletException, IOException {
        List<SuspensionRequest> requests = suspensionService.getAllRequests();
        List<SuspensionRequest> pending =
            suspensionService.getPendingRequests();
        request.setAttribute("requests", requests);
        request.setAttribute("pendingRequests", pending);
        request.getRequestDispatcher(
            "/WEB-INF/views/admin/suspensions.jsp").forward(request, response);
    }

    private void showReview(HttpServletRequest request,
                             HttpServletResponse response)
            throws ServletException, IOException {
        int requestId = Integer.parseInt(request.getParameter("requestId"));
        SuspensionRequest suspensionRequest =
            suspensionService.getRequestById(requestId);
        request.setAttribute("suspensionRequest", suspensionRequest);
        request.getRequestDispatcher(
            "/WEB-INF/views/admin/suspension-review.jsp")
            .forward(request, response);
    }

    private void showSuspensionRequestForm(HttpServletRequest request,
                                          HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        int userId = (int) session.getAttribute("userId");
        com.tms.model.Trainee trainee = traineeDAO.findByUserId(userId);
        java.util.List<com.tms.model.Course> courses = courseDAO.findAll();
        request.setAttribute("trainee", trainee);
        request.setAttribute("courses", courses);
        request.getRequestDispatcher(
            "/WEB-INF/views/trainee/suspension-request.jsp")
            .forward(request, response);
    }

    private void handleSubmitRequest(HttpServletRequest request,
                                      HttpServletResponse response)
            throws IOException {
        try {
            HttpSession session = request.getSession();
            int userId = (int) session.getAttribute("userId");
            Trainee trainee = traineeDAO.findByUserId(userId);
            int courseId = Integer.parseInt(request.getParameter("courseId"));
            Course course = courseDAO.findById(courseId);
            String reason = request.getParameter("reason");
            suspensionService.submitRequest(trainee, course, reason);
        } catch (Exception e) {
            System.err.println("❌ Error submitting request: " + e.getMessage());
        }
        response.sendRedirect(
            request.getContextPath() + "/trainee/dashboard");
    }

    private void handleApprove(HttpServletRequest request,
                                HttpServletResponse response)
            throws IOException {
        try {
            int requestId = Integer.parseInt(request.getParameter("requestId"));
            String adminNote = request.getParameter("adminNote");
            String uploadDir = getServletContext()
                .getRealPath("/assets/uploads");
            suspensionService.approveRequest(requestId, adminNote, uploadDir);
        } catch (Exception e) {
            System.err.println("❌ Error approving request: " + e.getMessage());
        }
        response.sendRedirect(
            request.getContextPath() + "/admin/suspension/list");
    }

    private void handleReject(HttpServletRequest request,
                               HttpServletResponse response)
            throws IOException {
        try {
            int requestId = Integer.parseInt(request.getParameter("requestId"));
            String adminNote = request.getParameter("adminNote");
            suspensionService.rejectRequest(requestId, adminNote);
        } catch (Exception e) {
            System.err.println("❌ Error rejecting request: " + e.getMessage());
        }
        response.sendRedirect(
            request.getContextPath() + "/admin/suspension/list");
    }
}
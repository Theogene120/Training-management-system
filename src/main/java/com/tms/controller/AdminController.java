package com.tms.controller;

import com.tms.dao.TraineeDAO;
import com.tms.dao.InstructorDAO;
import com.tms.dao.CourseDAO;
import com.tms.model.Instructor;
import com.tms.model.Trainee;
import com.tms.model.User;
import com.tms.service.AuthService;
import com.tms.service.CourseService;
import com.tms.service.DashboardService;
import com.tms.util.FileUploadUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Map;

@WebServlet(urlPatterns = {"/admin/dashboard", "/admin/trainees",
        "/admin/instructors", "/admin/courses", "/admin/profile"})
@MultipartConfig(maxFileSize = 5242880)
public class AdminController extends HttpServlet {

    private final DashboardService dashboardService = new DashboardService();
    private final AuthService authService = new AuthService();
    private final CourseService courseService = new CourseService();
    private final TraineeDAO traineeDAO = new TraineeDAO();
    private final InstructorDAO instructorDAO = new InstructorDAO();
    private final CourseDAO courseDAO = new CourseDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        switch (path) {
            case "/admin/dashboard":
                showDashboard(request, response);
                break;
            case "/admin/trainees":
                showTrainees(request, response);
                break;
            case "/admin/instructors":
                showInstructors(request, response);
                break;
            case "/admin/courses":
                showCourses(request, response);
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

        String action = request.getParameter("action");

        if (action == null) {
            response.sendRedirect(
                request.getContextPath() + "/admin/dashboard");
            return;
        }

        switch (action) {
            case "addInstructor":
                handleAddInstructor(request, response);
                break;
            case "updateInstructor":
                handleUpdateInstructor(request, response);
                break;
            case "deleteInstructor":
                handleDeleteInstructor(request, response);
                break;
            case "updateTraineeStatus":
                handleUpdateTraineeStatus(request, response);
                break;
            default:
                response.sendRedirect(
                    request.getContextPath() + "/admin/dashboard");
        }
    }

    private void showDashboard(HttpServletRequest request,
                                HttpServletResponse response)
            throws ServletException, IOException {
        Map<String, Object> stats = dashboardService.getAdminStats();
        request.setAttribute("stats", stats);
        request.setAttribute("allTrainees", traineeDAO.findAll());
        request.getRequestDispatcher(
            "/WEB-INF/views/admin/dashboard.jsp").forward(request, response);
    }

    private void showTrainees(HttpServletRequest request,
                               HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("trainees", traineeDAO.findAll());
        request.getRequestDispatcher(
            "/WEB-INF/views/admin/trainees.jsp").forward(request, response);
    }

    private void showInstructors(HttpServletRequest request,
                                  HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("instructors", instructorDAO.findAll());
        request.setAttribute("courses", courseDAO.findAll());
        request.getRequestDispatcher(
            "/WEB-INF/views/admin/instructors.jsp").forward(request, response);
    }

    private void showCourses(HttpServletRequest request,
                              HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("courses", courseDAO.findAll());
        request.setAttribute("instructors", instructorDAO.findAll());
        request.getRequestDispatcher(
            "/WEB-INF/views/admin/courses.jsp").forward(request, response);
    }

    private void handleAddInstructor(HttpServletRequest request,
                                      HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String fieldOfInterest = request.getParameter("fieldOfInterest");
            String residenceCountry = request.getParameter("residenceCountry");
            String biography = request.getParameter("biography");

            Part photoPart = request.getPart("photograph");
            String photoPath = null;
            if (photoPart != null && photoPart.getSize() > 0) {
                String uploadDir = getServletContext()
                    .getRealPath("/assets/uploads/photos");
                String fullPhotoPath = FileUploadUtil.uploadFile(
                    photoPart, uploadDir);
                String photoFileName = fullPhotoPath.substring(
                    fullPhotoPath.lastIndexOf(java.io.File.separator) + 1);
                photoPath = "assets/uploads/photos/" + photoFileName;
            }

            User user = new User();
            user.setEmail(email);
            user.setPassword(password);

            Instructor instructor = new Instructor();
            instructor.setFirstName(firstName);
            instructor.setLastName(lastName);
            instructor.setFieldOfInterest(fieldOfInterest);
            instructor.setResidenceCountry(residenceCountry);
            instructor.setBiography(biography);
            instructor.setPhotograph(photoPath);

            boolean success = authService.registerInstructor(user, instructor);
            if (success) {
                request.setAttribute("success", "Instructor added successfully.");
            } else {
                request.setAttribute("error", "Failed to add instructor.");
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error: " + e.getMessage());
        }
        showInstructors(request, response);
    }

    private void handleUpdateInstructor(HttpServletRequest request,
                                         HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int instructorId = Integer.parseInt(
                request.getParameter("instructorId"));
            Instructor instructor = instructorDAO.findById(instructorId);
            if (instructor != null) {
                instructor.setFirstName(request.getParameter("firstName"));
                instructor.setLastName(request.getParameter("lastName"));
                instructor.setFieldOfInterest(
                    request.getParameter("fieldOfInterest"));
                instructor.setResidenceCountry(
                    request.getParameter("residenceCountry"));
                instructor.setBiography(request.getParameter("biography"));
                instructorDAO.update(instructor);
                request.setAttribute("success",
                    "Instructor updated successfully.");
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error: " + e.getMessage());
        }
        showInstructors(request, response);
    }

    private void handleDeleteInstructor(HttpServletRequest request,
                                         HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int instructorId = Integer.parseInt(
                request.getParameter("instructorId"));
            instructorDAO.delete(instructorId);
            request.setAttribute("success", "Instructor deleted successfully.");
        } catch (Exception e) {
            request.setAttribute("error", "Error: " + e.getMessage());
        }
        showInstructors(request, response);
    }

    private void handleUpdateTraineeStatus(HttpServletRequest request,
                                            HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int traineeId = Integer.parseInt(request.getParameter("traineeId"));
            String status = request.getParameter("status");
            traineeDAO.updateStatus(traineeId,
                Trainee.TraineeStatus.valueOf(status));
            request.setAttribute("success", "Trainee status updated.");
        } catch (Exception e) {
            request.setAttribute("error", "Error: " + e.getMessage());
        }
        showTrainees(request, response);
    }
}
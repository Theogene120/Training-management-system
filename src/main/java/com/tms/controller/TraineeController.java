package com.tms.controller;

import com.tms.dao.CourseDAO;
import com.tms.dao.TraineeDAO;
import com.tms.model.Course;
import com.tms.model.Enrollment;
import com.tms.model.Trainee;
import com.tms.service.CourseService;
import com.tms.service.EnrollmentService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/trainee/dashboard", "/trainee/courses",
        "/trainee/enroll", "/trainee/payment", "/trainee/materials"})
public class TraineeController extends HttpServlet {

    private final TraineeDAO traineeDAO = new TraineeDAO();
    private final CourseDAO courseDAO = new CourseDAO();
    private final CourseService courseService = new CourseService();
    private final EnrollmentService enrollmentService = new EnrollmentService();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        switch (path) {
            case "/trainee/dashboard":
                showDashboard(request, response);
                break;
            case "/trainee/courses":
                showCourses(request, response);
                break;
            case "/trainee/materials":
                showMaterials(request, response);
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

        switch (path) {
            case "/trainee/enroll":
                handleEnroll(request, response);
                break;
            case "/trainee/payment":
                handlePayment(request, response);
                break;
            default:
                response.sendRedirect(
                    request.getContextPath() + "/trainee/dashboard");
        }
    }

    private void showDashboard(HttpServletRequest request,
                                HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        int userId = (int) session.getAttribute("userId");
        Trainee trainee = traineeDAO.findByUserId(userId);

        if (trainee != null) {
            List<Enrollment> enrollments =
                enrollmentService.getEnrollmentsByTrainee(trainee);
            request.setAttribute("trainee", trainee);
            request.setAttribute("enrollments", enrollments);
            request.setAttribute("totalCourses", enrollments.size());
        }

        request.getRequestDispatcher(
            "/WEB-INF/views/trainee/dashboard.jsp")
            .forward(request, response);
    }

    private void showCourses(HttpServletRequest request,
                              HttpServletResponse response)
            throws ServletException, IOException {

        List<Course> allCourses = courseDAO.findAll();
        request.setAttribute("courses", allCourses);

        HttpSession session = request.getSession();
        int userId = (int) session.getAttribute("userId");
        Trainee trainee = traineeDAO.findByUserId(userId);

        if (trainee != null) {
            request.setAttribute("trainee", trainee);
            request.setAttribute("enrollments",
                enrollmentService.getEnrollmentsByTrainee(trainee));
        }

        request.getRequestDispatcher(
            "/WEB-INF/views/trainee/courses.jsp")
            .forward(request, response);
    }

    private void showMaterials(HttpServletRequest request,
                                HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        int userId = (int) session.getAttribute("userId");
        Trainee trainee = traineeDAO.findByUserId(userId);

        String courseIdParam = request.getParameter("courseId");
        if (courseIdParam != null && trainee != null) {
            Course course = courseService.getCourseById(
                Integer.parseInt(courseIdParam));

            if (!enrollmentService.hasAccessToMaterials(trainee, course)) {
                request.setAttribute("error",
                    "Please complete payment to access materials.");
                request.getRequestDispatcher(
                    "/WEB-INF/views/trainee/courses.jsp")
                    .forward(request, response);
                return;
            }

            request.setAttribute("course", course);
            request.setAttribute("units",
                courseService.getUnitsByCourse(course));
        }

        request.getRequestDispatcher(
            "/WEB-INF/views/trainee/materials.jsp")
            .forward(request, response);
    }

    private void handleEnroll(HttpServletRequest request,
                               HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession();
            int userId = (int) session.getAttribute("userId");
            Trainee trainee = traineeDAO.findByUserId(userId);
            int courseId = Integer.parseInt(request.getParameter("courseId"));
            Course course = courseService.getCourseById(courseId);

            boolean success = enrollmentService.enrollTrainee(trainee, course);
            if (success) {
                request.setAttribute("success",
                    "Enrolled successfully! Please complete payment.");
            } else {
                request.setAttribute("error",
                    "Already enrolled in this course.");
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error: " + e.getMessage());
        }
        response.sendRedirect(
            request.getContextPath() + "/trainee/courses");
    }

    private void handlePayment(HttpServletRequest request,
                                HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int enrollmentId = Integer.parseInt(
                request.getParameter("enrollmentId"));
            String transactionRef = "TXN-" + System.currentTimeMillis();
            boolean success = enrollmentService.processPayment(
                enrollmentId, transactionRef);
            if (success) {
                request.setAttribute("success",
                    "Payment successful! You now have full access.");
            } else {
                request.setAttribute("error", "Payment failed. Try again.");
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error: " + e.getMessage());
        }
        response.sendRedirect(
            request.getContextPath() + "/trainee/dashboard");
    }
}

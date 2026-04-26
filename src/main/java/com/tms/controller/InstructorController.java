package com.tms.controller;

import com.tms.dao.InstructorDAO;
import com.tms.model.Course;
import com.tms.model.Instructor;
import com.tms.service.CourseService;
import com.tms.service.DashboardService;
import com.tms.service.EnrollmentService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/instructor/dashboard", "/instructor/students"})
public class InstructorController extends HttpServlet {

    private final InstructorDAO instructorDAO = new InstructorDAO();
    private final CourseService courseService = new CourseService();
    private final EnrollmentService enrollmentService = new EnrollmentService();
    private final DashboardService dashboardService = new DashboardService();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        switch (path) {
            case "/instructor/dashboard":
                showDashboard(request, response);
                break;
            case "/instructor/students":
                showStudents(request, response);
                break;
            default:
                response.sendRedirect(
                    request.getContextPath() + "/instructor/dashboard");
        }
    }

    private void showDashboard(HttpServletRequest request,
                                HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        int userId = (int) session.getAttribute("userId");
        Instructor instructor = instructorDAO.findByUserId(userId);

        if (instructor != null) {
            List<Course> courses =
                courseService.getCoursesByInstructor(instructor);
            request.setAttribute("instructor", instructor);
            request.setAttribute("courses", courses);
            request.setAttribute("totalCourses", courses.size());

            // Count total students across all courses
            long totalStudents = courses.stream()
                .mapToLong(c -> enrollmentService.countEnrollments(c))
                .sum();
            request.setAttribute("totalStudents", totalStudents);
        }

        request.getRequestDispatcher(
            "/WEB-INF/views/instructor/dashboard.jsp")
            .forward(request, response);
    }

    private void showStudents(HttpServletRequest request,
                               HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        int userId = (int) session.getAttribute("userId");
        Instructor instructor = instructorDAO.findByUserId(userId);

        if (instructor != null) {
            String courseIdParam = request.getParameter("courseId");
            if (courseIdParam != null) {
                Course course = courseService.getCourseById(
                    Integer.parseInt(courseIdParam));
                request.setAttribute("course", course);
                request.setAttribute("enrollments",
                    enrollmentService.getEnrollmentsByCourse(course));
            }
            request.setAttribute("courses",
                courseService.getCoursesByInstructor(instructor));
        }

        request.getRequestDispatcher(
            "/WEB-INF/views/instructor/students.jsp")
            .forward(request, response);
    }
}

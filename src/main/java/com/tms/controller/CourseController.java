package com.tms.controller;

import com.tms.dao.InstructorDAO;
import com.tms.model.Course;
import com.tms.model.CourseUnit;
import com.tms.model.Instructor;
import com.tms.model.Material;
import com.tms.service.CourseService;
import com.tms.util.FileUploadUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/admin/courses/add", "/admin/courses/edit",
        "/admin/courses/delete", "/instructor/courses",
        "/instructor/courses/unit/add", "/instructor/courses/material/upload"})
@MultipartConfig(maxFileSize = 5242880)
public class CourseController extends HttpServlet {

    private final CourseService courseService = new CourseService();
    private final InstructorDAO instructorDAO = new InstructorDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        switch (path) {
            case "/instructor/courses":
                showInstructorCourses(request, response);
                break;
            default:
                response.sendRedirect(
                    request.getContextPath() + "/admin/courses");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        switch (path) {
            case "/admin/courses/add":
                handleAddCourse(request, response);
                break;
            case "/admin/courses/edit":
                handleEditCourse(request, response);
                break;
            case "/admin/courses/delete":
                handleDeleteCourse(request, response);
                break;
            case "/instructor/courses/unit/add":
                handleAddUnit(request, response);
                break;
            case "/instructor/courses/material/upload":
                handleUploadMaterial(request, response);
                break;
            default:
                response.sendRedirect(
                    request.getContextPath() + "/admin/courses");
        }
    }

    private void showInstructorCourses(HttpServletRequest request,
                                        HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        int userId = (int) session.getAttribute("userId");
        Instructor instructor = instructorDAO.findByUserId(userId);

        if (instructor != null) {
            List<Course> courses =
                courseService.getCoursesByInstructor(instructor);
            request.setAttribute("courses", courses);

            String courseIdParam = request.getParameter("courseId");
            if (courseIdParam != null) {
                int courseId = Integer.parseInt(courseIdParam);
                Course selectedCourse = courseService.getCourseById(courseId);
                request.setAttribute("selectedCourse", selectedCourse);
                request.setAttribute("units",
                    courseService.getUnitsByCourse(selectedCourse));
            }
        }
        request.getRequestDispatcher(
            "/WEB-INF/views/instructor/courses.jsp").forward(request, response);
    }

    private void handleAddCourse(HttpServletRequest request,
                                  HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String courseCode = request.getParameter("courseCode");
            String courseName = request.getParameter("courseName");
            int lengthHours = Integer.parseInt(
                request.getParameter("courseLengthHours"));
            String summary = request.getParameter("summary");
            double fee = Double.parseDouble(request.getParameter("fee"));
            int instructorId = Integer.parseInt(
                request.getParameter("instructorId"));

            Course course = new Course(courseCode, courseName,
                lengthHours, summary, fee);
            Instructor instructor = instructorDAO.findById(instructorId);
            course.setInstructor(instructor);

            boolean success = courseService.createCourse(course);
            if (success) {
                request.setAttribute("success", "Course created successfully.");
            } else {
                request.setAttribute("error", "Course code already exists.");
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error: " + e.getMessage());
        }
        response.sendRedirect(request.getContextPath() + "/admin/courses");
    }

    private void handleEditCourse(HttpServletRequest request,
                                   HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int courseId = Integer.parseInt(request.getParameter("courseId"));
            Course course = courseService.getCourseById(courseId);
            if (course != null) {
                course.setCourseName(request.getParameter("courseName"));
                course.setCourseLengthHours(Integer.parseInt(
                    request.getParameter("courseLengthHours")));
                course.setSummary(request.getParameter("summary"));
                course.setFee(Double.parseDouble(request.getParameter("fee")));
                courseService.updateCourse(course);
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error: " + e.getMessage());
        }
        response.sendRedirect(request.getContextPath() + "/admin/courses");
    }

    private void handleDeleteCourse(HttpServletRequest request,
                                     HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int courseId = Integer.parseInt(request.getParameter("courseId"));
            courseService.deleteCourse(courseId);
        } catch (Exception e) {
            request.setAttribute("error", "Error: " + e.getMessage());
        }
        response.sendRedirect(request.getContextPath() + "/admin/courses");
    }

    private void handleAddUnit(HttpServletRequest request,
                                HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int courseId = Integer.parseInt(request.getParameter("courseId"));
            int unitNumber = Integer.parseInt(
                request.getParameter("unitNumber"));
            String unitTitle = request.getParameter("unitTitle");
            String unitDescription = request.getParameter("unitDescription");

            Course course = courseService.getCourseById(courseId);
            CourseUnit unit = new CourseUnit(course, unitNumber,
                unitTitle, unitDescription);
            courseService.addUnit(unit);
            request.setAttribute("success", "Unit added successfully.");
        } catch (Exception e) {
            request.setAttribute("error", "Error: " + e.getMessage());
        }
        response.sendRedirect(request.getContextPath() +
            "/instructor/courses?courseId=" +
            request.getParameter("courseId"));
    }

    private void handleUploadMaterial(HttpServletRequest request,
                                       HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int unitId = Integer.parseInt(request.getParameter("unitId"));
            String title = request.getParameter("title");
            Part filePart = request.getPart("materialFile");

            CourseUnit unit = courseService.getUnitById(unitId);
            String uploadDir = getServletContext()
                .getRealPath("/assets/uploads/materials");
            String fullMatPath = FileUploadUtil.uploadFile(filePart, uploadDir);
            String matFileName = fullMatPath.substring(
                fullMatPath.lastIndexOf(java.io.File.separator) + 1);
            String filePath = "assets/uploads/materials/" + matFileName;
            String fileType = filePart.getContentType();

            Material material = new Material(unit, title, filePath, fileType);
            courseService.uploadMaterial(material);
            request.setAttribute("success", "Material uploaded successfully.");
        } catch (Exception e) {
            request.setAttribute("error", "Error: " + e.getMessage());
        }
        response.sendRedirect(request.getContextPath() +
            "/instructor/courses?courseId=" +
            request.getParameter("courseId"));
    }
}
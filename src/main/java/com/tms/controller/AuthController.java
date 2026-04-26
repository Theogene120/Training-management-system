package com.tms.controller;

import com.tms.model.User;
import com.tms.model.Trainee;
import com.tms.service.AuthService;
import com.tms.util.FileUploadUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;

@WebServlet(urlPatterns = {"/login", "/logout", "/register"})
@MultipartConfig(maxFileSize = 5242880)
public class AuthController extends HttpServlet {

    private final AuthService authService = new AuthService();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        switch (path) {
            case "/login":
                request.getRequestDispatcher(
                    "/WEB-INF/views/auth/login.jsp").forward(request, response);
                break;
            case "/register":
                request.getRequestDispatcher(
                    "/WEB-INF/views/auth/register.jsp").forward(request, response);
                break;
            case "/logout":
                handleLogout(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/login");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        switch (path) {
            case "/login":
                handleLogin(request, response);
                break;
            case "/register":
                handleRegister(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/login");
        }
    }

    private void handleLogin(HttpServletRequest request,
                              HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || email.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Email and password are required.");
            request.getRequestDispatcher(
                "/WEB-INF/views/auth/login.jsp").forward(request, response);
            return;
        }

        User user = authService.login(email.trim(), password);

        if (user == null) {
            request.setAttribute("error",
                "Invalid email or password. Please try again.");
            request.getRequestDispatcher(
                "/WEB-INF/views/auth/login.jsp").forward(request, response);
            return;
        }

        // Create session
        HttpSession session = request.getSession();
        session.setAttribute("loggedInUser", user);
        session.setAttribute("userId", user.getUserId());
        session.setAttribute("userRole", user.getRole().name());
        session.setMaxInactiveInterval(30 * 60);

        // Redirect based on role
        switch (user.getRole()) {
            case ADMIN:
                response.sendRedirect(
                    request.getContextPath() + "/admin/dashboard");
                break;
            case INSTRUCTOR:
                response.sendRedirect(
                    request.getContextPath() + "/instructor/dashboard");
                break;
            case TRAINEE:
                response.sendRedirect(
                    request.getContextPath() + "/trainee/dashboard");
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/login");
        }
    }

    private void handleRegister(HttpServletRequest request,
                                 HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String birthDate = request.getParameter("birthDate");
            String birthLocation = request.getParameter("birthLocation");
            String birthCountry = request.getParameter("birthCountry");
            String birthCity = request.getParameter("birthCity");
            String residenceCountry = request.getParameter("residenceCountry");
            String residenceCity = request.getParameter("residenceCity");
            String passportOrId = request.getParameter("passportOrId");
            String idType = request.getParameter("idType");
            String educationLevel = request.getParameter("educationLevel");
            String attendanceMode = request.getParameter("attendanceMode");

            // Handle photo upload
            Part photoPart = request.getPart("photograph");
            String photoPath = null;
            if (photoPart != null && photoPart.getSize() > 0) {
                String uploadDir = getServletContext()
                    .getRealPath("/assets/uploads/photos");
                String fullPath = FileUploadUtil.uploadFile(photoPart, uploadDir);
                String fileName = fullPath.substring(
                    fullPath.lastIndexOf(java.io.File.separator) + 1);
                photoPath = "assets/uploads/photos/" + fileName;
            }

            User user = new User();
            user.setEmail(email);
            user.setPassword(password);
            user.setRole(User.Role.TRAINEE);

            Trainee trainee = new Trainee();
            trainee.setFirstName(firstName);
            trainee.setLastName(lastName);
            trainee.setBirthDate(LocalDate.parse(birthDate));
            trainee.setBirthLocation(birthLocation);
            trainee.setBirthCountry(birthCountry);
            trainee.setBirthCity(birthCity);
            trainee.setResidenceCountry(residenceCountry);
            trainee.setResidenceCity(residenceCity);
            trainee.setPassportOrId(passportOrId);
            trainee.setIdType(Trainee.IdType.valueOf(idType));
            trainee.setEducationLevel(
                Trainee.EducationLevel.valueOf(educationLevel));
            trainee.setAttendanceMode(
                Trainee.AttendanceMode.valueOf(attendanceMode));
            trainee.setPhotograph(photoPath);

            boolean success = authService.registerTrainee(user, trainee);

            if (success) {
                request.setAttribute("success",
                    "Registration successful! Please login.");
                request.getRequestDispatcher(
                    "/WEB-INF/views/auth/login.jsp").forward(request, response);
            } else {
                request.setAttribute("error",
                    "Registration failed. Email or ID already exists.");
                request.getRequestDispatcher(
                    "/WEB-INF/views/auth/register.jsp").forward(request, response);
            }

        } catch (Exception e) {
            System.err.println("❌ Registration error: " + e.getMessage());
            request.setAttribute("error", "An error occurred. Please try again.");
            request.getRequestDispatcher(
                "/WEB-INF/views/auth/register.jsp").forward(request, response);
        }
    }

    private void handleLogout(HttpServletRequest request,
                               HttpServletResponse response)
            throws IOException {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        response.sendRedirect(request.getContextPath() + "/login");
    }
}
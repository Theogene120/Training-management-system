package com.tms.filter;

import com.tms.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter(urlPatterns = {"/admin/*", "/instructor/*", "/trainee/*"})
public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        System.out.println("✅ AuthFilter initialized");
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response,
                         FilterChain chain) throws IOException, ServletException {

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);

        String requestURI = httpRequest.getRequestURI();
        System.out.println("🔒 AuthFilter checking: " + requestURI);

        // Check if user is logged in
        boolean isLoggedIn = (session != null &&
            session.getAttribute("loggedInUser") != null);

        if (!isLoggedIn) {
            // Not logged in — redirect to login page
            System.out.println("❌ Unauthorized access attempt: " + requestURI);
            httpResponse.sendRedirect(
                httpRequest.getContextPath() + "/login");
            return;
        }

        // User is logged in — check role-based access
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        String role = loggedInUser.getRole().name();

        // Admin trying to access instructor or trainee area
        if (requestURI.contains("/instructor/") &&
            !role.equals("INSTRUCTOR") && !role.equals("ADMIN")) {
            httpResponse.sendRedirect(
                httpRequest.getContextPath() + "/unauthorized");
            return;
        }

        // Trainee trying to access admin or instructor area
        if (requestURI.contains("/admin/") && !role.equals("ADMIN")) {
            httpResponse.sendRedirect(
                httpRequest.getContextPath() + "/unauthorized");
            return;
        }

        // Instructor trying to access admin area
        if (requestURI.contains("/trainee/") &&
            !role.equals("TRAINEE") && !role.equals("ADMIN")) {
            httpResponse.sendRedirect(
                httpRequest.getContextPath() + "/unauthorized");
            return;
        }

        // All checks passed — continue to requested resource
        System.out.println("✅ Access granted for role: " + role);
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
        System.out.println("AuthFilter destroyed");
    }
}
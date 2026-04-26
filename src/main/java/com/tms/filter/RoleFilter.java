package com.tms.filter;

import com.tms.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter(urlPatterns = {"/*"})
public class RoleFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        System.out.println("✅ RoleFilter initialized");
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response,
                         FilterChain chain) throws IOException, ServletException {

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);

        String requestURI = httpRequest.getRequestURI();
        String contextPath = httpRequest.getContextPath();

        // Allow public resources to pass through without checks
        if (isPublicResource(requestURI, contextPath)) {
            chain.doFilter(request, response);
            return;
        }

        // Get logged in user from session
        User loggedInUser = null;
        if (session != null) {
            loggedInUser = (User) session.getAttribute("loggedInUser");
        }

        // If not logged in and trying to access protected resource
        if (loggedInUser == null) {
            chain.doFilter(request, response);
            return;
        }

        // Redirect logged-in users away from login/register pages
        if (requestURI.equals(contextPath + "/login") ||
            requestURI.equals(contextPath + "/register")) {
            redirectByRole(loggedInUser, httpResponse, contextPath);
            return;
        }

        // Continue with the request
        chain.doFilter(request, response);
    }

    // Redirect user to their dashboard based on role
    private void redirectByRole(User user, HttpServletResponse response,
                                 String contextPath) throws IOException {
        switch (user.getRole()) {
            case ADMIN:
                response.sendRedirect(contextPath + "/admin/dashboard");
                break;
            case INSTRUCTOR:
                response.sendRedirect(contextPath + "/instructor/dashboard");
                break;
            case TRAINEE:
                response.sendRedirect(contextPath + "/trainee/dashboard");
                break;
            default:
                response.sendRedirect(contextPath + "/login");
        }
    }

    // Define public resources that don't need authentication
    private boolean isPublicResource(String requestURI, String contextPath) {
        return requestURI.equals(contextPath + "/") ||
               requestURI.equals(contextPath + "/index.jsp") ||
               requestURI.equals(contextPath + "/login") ||
               requestURI.equals(contextPath + "/register") ||
               requestURI.equals(contextPath + "/unauthorized") ||
               requestURI.startsWith(contextPath + "/assets/") ||
               requestURI.endsWith(".css") ||
               requestURI.endsWith(".js") ||
               requestURI.endsWith(".png") ||
               requestURI.endsWith(".jpg") ||
               requestURI.endsWith(".jpeg") ||
               requestURI.endsWith(".ico") ||
               requestURI.endsWith(".woff") ||
               requestURI.endsWith(".woff2");
    }

    @Override
    public void destroy() {
        System.out.println("RoleFilter destroyed");
    }
}
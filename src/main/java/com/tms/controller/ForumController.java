package com.tms.controller;

import com.tms.dao.CourseDAO;
import com.tms.model.Course;
import com.tms.model.ForumPost;
import com.tms.model.User;
import com.tms.service.ForumService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/forum", "/forum/post",
        "/forum/reply", "/forum/moderate", "/forum/delete"})
public class ForumController extends HttpServlet {

    private final ForumService forumService = new ForumService();
    private final CourseDAO courseDAO = new CourseDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        if (path.equals("/forum")) {
            String courseIdParam = request.getParameter("courseId");
            if (courseIdParam != null) {
                int courseId = Integer.parseInt(courseIdParam);
                Course course = courseDAO.findById(courseId);
                List<ForumPost> posts =
                    forumService.getMainPostsByCourse(course);
                request.setAttribute("course", course);
                request.setAttribute("posts", posts);
            }
            request.getRequestDispatcher(
                "/WEB-INF/views/forum/forum.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        switch (path) {
            case "/forum/post":
                handleCreatePost(request, response);
                break;
            case "/forum/reply":
                handleReply(request, response);
                break;
            case "/forum/moderate":
                handleModerate(request, response);
                break;
            case "/forum/delete":
                handleDelete(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/forum");
        }
    }

    private void handleCreatePost(HttpServletRequest request,
                                   HttpServletResponse response)
            throws IOException {
        try {
            HttpSession session = request.getSession();
            User user = (User) session.getAttribute("loggedInUser");
            int courseId = Integer.parseInt(request.getParameter("courseId"));
            String title = request.getParameter("title");
            String content = request.getParameter("content");
            Course course = courseDAO.findById(courseId);
            forumService.createPost(course, user, title, content);
        } catch (Exception e) {
            System.err.println("❌ Error creating post: " + e.getMessage());
        }
        response.sendRedirect(request.getContextPath() +
            "/forum?courseId=" + request.getParameter("courseId"));
    }

    private void handleReply(HttpServletRequest request,
                              HttpServletResponse response)
            throws IOException {
        try {
            HttpSession session = request.getSession();
            User user = (User) session.getAttribute("loggedInUser");
            int courseId = Integer.parseInt(request.getParameter("courseId"));
            int parentPostId = Integer.parseInt(
                request.getParameter("parentPostId"));
            String content = request.getParameter("content");
            Course course = courseDAO.findById(courseId);
            forumService.replyToPost(course, user, content, parentPostId);
        } catch (Exception e) {
            System.err.println("❌ Error replying to post: " + e.getMessage());
        }
        response.sendRedirect(request.getContextPath() +
            "/forum?courseId=" + request.getParameter("courseId"));
    }

    private void handleModerate(HttpServletRequest request,
                                 HttpServletResponse response)
            throws IOException {
        try {
            int postId = Integer.parseInt(request.getParameter("postId"));
            boolean moderated = Boolean.parseBoolean(
                request.getParameter("moderated"));
            forumService.moderatePost(postId, moderated);
        } catch (Exception e) {
            System.err.println("❌ Error moderating post: " + e.getMessage());
        }
        response.sendRedirect(request.getContextPath() +
            "/forum?courseId=" + request.getParameter("courseId"));
    }

    private void handleDelete(HttpServletRequest request,
                               HttpServletResponse response)
            throws IOException {
        try {
            int postId = Integer.parseInt(request.getParameter("postId"));
            forumService.deletePost(postId);
        } catch (Exception e) {
            System.err.println("❌ Error deleting post: " + e.getMessage());
        }
        response.sendRedirect(request.getContextPath() +
            "/forum?courseId=" + request.getParameter("courseId"));
    }
}

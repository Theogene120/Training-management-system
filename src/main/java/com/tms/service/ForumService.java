package com.tms.service;

import com.tms.dao.ForumPostDAO;
import com.tms.model.Course;
import com.tms.model.ForumPost;
import com.tms.model.User;
import java.util.List;

public class ForumService {

    private final ForumPostDAO forumPostDAO = new ForumPostDAO();

    // Create a new main post
    public boolean createPost(Course course, User user,
                              String title, String content) {
        try {
            ForumPost post = new ForumPost(course, user, title, content);
            forumPostDAO.save(post);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error creating post: " + e.getMessage());
            return false;
        }
    }

    // Reply to a post
    public boolean replyToPost(Course course, User user,
                               String content, int parentPostId) {
        try {
            ForumPost parentPost = forumPostDAO.findById(parentPostId);
            if (parentPost == null) {
                System.out.println("❌ Parent post not found");
                return false;
            }
            ForumPost reply = new ForumPost(course, user, content, parentPost);
            forumPostDAO.save(reply);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error replying to post: " + e.getMessage());
            return false;
        }
    }

    // Delete a post
    public boolean deletePost(int postId) {
        try {
            forumPostDAO.delete(postId);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error deleting post: " + e.getMessage());
            return false;
        }
    }

    // Get post by ID
    public ForumPost getPostById(int postId) {
        return forumPostDAO.findById(postId);
    }

    // Get all main posts for a course
    public List<ForumPost> getMainPostsByCourse(Course course) {
        return forumPostDAO.findMainPostsByCourse(course);
    }

    // Get replies for a post
    public List<ForumPost> getRepliesByPost(ForumPost post) {
        return forumPostDAO.findRepliesByPost(post);
    }

    // Moderate a post (approve/hide)
    public boolean moderatePost(int postId, boolean moderated) {
        try {
            forumPostDAO.moderatePost(postId, moderated);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error moderating post: " + e.getMessage());
            return false;
        }
    }

    // Get all unmoderated posts
    public List<ForumPost> getUnmoderatedPosts() {
        return forumPostDAO.findUnmoderated();
    }

    // Get all posts by a user
    public List<ForumPost> getPostsByUser(User user) {
        return forumPostDAO.findByUser(user);
    }

    // Count posts in a course
    public long countPostsByCourse(Course course) {
        return forumPostDAO.countByCourse(course);
    }
}
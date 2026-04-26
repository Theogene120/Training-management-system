package com.tms.dao;

import com.tms.model.Course;
import com.tms.model.ForumPost;
import com.tms.model.User;
import com.tms.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import java.util.List;

public class ForumPostDAO {

    // Save a new post
    public void save(ForumPost post) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.persist(post);
            transaction.commit();
            System.out.println("✅ Forum post saved: " + post.getTitle());
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Update existing post
    public void update(ForumPost post) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.merge(post);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Delete a post
    public void delete(int postId) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            ForumPost post = session.get(ForumPost.class, postId);
            if (post != null) session.remove(post);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Find post by ID
    public ForumPost findById(int postId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(ForumPost.class, postId);
        }
    }

    // Get all main posts for a course (no parent)
    public List<ForumPost> findMainPostsByCourse(Course course) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<ForumPost> query = session.createQuery(
                "FROM ForumPost WHERE course = :course " +
                "AND parentPost IS NULL ORDER BY postedAt DESC",
                ForumPost.class);
            query.setParameter("course", course);
            return query.list();
        }
    }

    // Get all replies to a post
    public List<ForumPost> findRepliesByPost(ForumPost parentPost) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<ForumPost> query = session.createQuery(
                "FROM ForumPost WHERE parentPost = :parentPost " +
                "ORDER BY postedAt ASC", ForumPost.class);
            query.setParameter("parentPost", parentPost);
            return query.list();
        }
    }

    // Get all posts by a user
    public List<ForumPost> findByUser(User user) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<ForumPost> query = session.createQuery(
                "FROM ForumPost WHERE user = :user ORDER BY postedAt DESC",
                ForumPost.class);
            query.setParameter("user", user);
            return query.list();
        }
    }

    // Get all unmoderated posts
    public List<ForumPost> findUnmoderated() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                "FROM ForumPost WHERE isModerated = false ORDER BY postedAt DESC",
                ForumPost.class).list();
        }
    }

    // Moderate a post
    public void moderatePost(int postId, boolean moderated) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            ForumPost post = session.get(ForumPost.class, postId);
            if (post != null) {
                post.setModerated(moderated);
                session.merge(post);
            }
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Count posts by course
    public long countByCourse(Course course) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Long> query = session.createQuery(
                "SELECT COUNT(p) FROM ForumPost p WHERE p.course = :course",
                Long.class);
            query.setParameter("course", course);
            return query.uniqueResult();
        }
    }
}
package com.tms.dao;

import com.tms.model.Course;
import com.tms.model.Course.CourseStatus;
import com.tms.model.Instructor;
import com.tms.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import java.util.List;

public class CourseDAO {

    // Save a new course
    public void save(Course course) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.persist(course);
            transaction.commit();
            System.out.println("✅ Course saved: " + course.getCourseName());
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Update existing course
    public void update(Course course) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.merge(course);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Delete a course
    public void delete(int courseId) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            Course course = session.get(Course.class, courseId);
            if (course != null) session.remove(course);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Find course by ID
    public Course findById(int courseId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Course.class, courseId);
        }
    }

    // Find course by course code
    public Course findByCourseCode(String courseCode) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Course> query = session.createQuery(
                "FROM Course WHERE courseCode = :courseCode", Course.class);
            query.setParameter("courseCode", courseCode);
            return query.uniqueResult();
        }
    }

    // Get all courses
    public List<Course> findAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                "FROM Course ORDER BY createdAt DESC", Course.class).list();
        }
    }

    // Get courses by status
    public List<Course> findByStatus(CourseStatus status) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Course> query = session.createQuery(
                "FROM Course WHERE status = :status", Course.class);
            query.setParameter("status", status);
            return query.list();
        }
    }

    // Get courses by instructor
    public List<Course> findByInstructor(Instructor instructor) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Course> query = session.createQuery(
                "FROM Course WHERE instructor = :instructor", Course.class);
            query.setParameter("instructor", instructor);
            return query.list();
        }
    }

    // Update course status
    public void updateStatus(int courseId, CourseStatus status) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            Course course = session.get(Course.class, courseId);
            if (course != null) {
                course.setStatus(status);
                session.merge(course);
            }
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Assign instructor to course
    public void assignInstructor(int courseId, Instructor instructor) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            Course course = session.get(Course.class, courseId);
            if (course != null) {
                course.setInstructor(instructor);
                session.merge(course);
            }
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Count all courses
    public long countAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                "SELECT COUNT(c) FROM Course c", Long.class).uniqueResult();
        }
    }

    // Count courses by status
    public long countByStatus(CourseStatus status) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Long> query = session.createQuery(
                "SELECT COUNT(c) FROM Course c WHERE c.status = :status", Long.class);
            query.setParameter("status", status);
            return query.uniqueResult();
        }
    }

    // Search courses by name
    public List<Course> searchByName(String keyword) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Course> query = session.createQuery(
                "FROM Course WHERE courseName LIKE :keyword", Course.class);
            query.setParameter("keyword", "%" + keyword + "%");
            return query.list();
        }
    }
}
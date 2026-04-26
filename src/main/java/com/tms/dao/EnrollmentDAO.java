package com.tms.dao;

import com.tms.model.Course;
import com.tms.model.Enrollment;
import com.tms.model.Trainee;
import com.tms.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import java.time.LocalDate;
import java.util.List;

public class EnrollmentDAO {

    // Save a new enrollment
    public void save(Enrollment enrollment) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.persist(enrollment);
            transaction.commit();
            System.out.println("✅ Enrollment saved for trainee: " +
                enrollment.getTrainee().getFirstName());
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Update existing enrollment
    public void update(Enrollment enrollment) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.merge(enrollment);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Find enrollment by ID
    public Enrollment findById(int enrollmentId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Enrollment.class, enrollmentId);
        }
    }

    // Find enrollment by trainee and course
    public Enrollment findByTraineeAndCourse(Trainee trainee, Course course) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Enrollment> query = session.createQuery(
                "FROM Enrollment WHERE trainee = :trainee AND course = :course",
                Enrollment.class);
            query.setParameter("trainee", trainee);
            query.setParameter("course", course);
            return query.uniqueResult();
        }
    }

    // Get all enrollments for a trainee
    public List<Enrollment> findByTrainee(Trainee trainee) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Enrollment> query = session.createQuery(
                "FROM Enrollment WHERE trainee = :trainee", Enrollment.class);
            query.setParameter("trainee", trainee);
            return query.list();
        }
    }

    // Get all enrollments for a course
    public List<Enrollment> findByCourse(Course course) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Enrollment> query = session.createQuery(
                "FROM Enrollment WHERE course = :course", Enrollment.class);
            query.setParameter("course", course);
            return query.list();
        }
    }

    // Check if trainee is enrolled in a course
    public boolean isEnrolled(Trainee trainee, Course course) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Long> query = session.createQuery(
                "SELECT COUNT(e) FROM Enrollment e WHERE e.trainee = :trainee " +
                "AND e.course = :course", Long.class);
            query.setParameter("trainee", trainee);
            query.setParameter("course", course);
            return query.uniqueResult() > 0;
        }
    }

    // Check if trainee has paid for a course
    public boolean hasPaid(Trainee trainee, Course course) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Long> query = session.createQuery(
                "SELECT COUNT(p) FROM Payment p WHERE p.enrollment.trainee = :trainee " +
                "AND p.enrollment.course = :course AND p.paymentStatus = 'PAID'",
                Long.class);
            query.setParameter("trainee", trainee);
            query.setParameter("course", course);
            return query.uniqueResult() > 0;
        }
    }

    // Grant completion to a trainee
    public void grantCompletion(int enrollmentId) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            Enrollment enrollment = session.get(Enrollment.class, enrollmentId);
            if (enrollment != null) {
                enrollment.setCompletionGranted(true);
                enrollment.setCompletionDate(LocalDate.now());
                session.merge(enrollment);
            }
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Get all completed enrollments
    public List<Enrollment> findCompleted() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                "FROM Enrollment WHERE completionGranted = true",
                Enrollment.class).list();
        }
    }

    // Count enrollments per course
    public long countByCourse(Course course) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Long> query = session.createQuery(
                "SELECT COUNT(e) FROM Enrollment e WHERE e.course = :course",
                Long.class);
            query.setParameter("course", course);
            return query.uniqueResult();
        }
    }
}
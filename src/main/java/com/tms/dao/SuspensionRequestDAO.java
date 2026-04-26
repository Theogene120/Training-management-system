package com.tms.dao;

import com.tms.model.Course;
import com.tms.model.SuspensionRequest;
import com.tms.model.SuspensionRequest.SuspensionStatus;
import com.tms.model.Trainee;
import com.tms.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import java.time.LocalDateTime;
import java.util.List;

public class SuspensionRequestDAO {

    // Save a new suspension request
    public void save(SuspensionRequest request) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.persist(request);
            transaction.commit();
            System.out.println("✅ Suspension request saved for: " +
                request.getTrainee().getFirstName());
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Update existing request
    public void update(SuspensionRequest request) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.merge(request);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Find request by ID
    public SuspensionRequest findById(int requestId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(SuspensionRequest.class, requestId);
        }
    }

    // Get all suspension requests
    public List<SuspensionRequest> findAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                "FROM SuspensionRequest ORDER BY submittedAt DESC",
                SuspensionRequest.class).list();
        }
    }

    // Get requests by status
    public List<SuspensionRequest> findByStatus(SuspensionStatus status) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<SuspensionRequest> query = session.createQuery(
                "FROM SuspensionRequest WHERE status = :status " +
                "ORDER BY submittedAt DESC", SuspensionRequest.class);
            query.setParameter("status", status);
            return query.list();
        }
    }

    // Get requests by trainee
    public List<SuspensionRequest> findByTrainee(Trainee trainee) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<SuspensionRequest> query = session.createQuery(
                "FROM SuspensionRequest WHERE trainee = :trainee " +
                "ORDER BY submittedAt DESC", SuspensionRequest.class);
            query.setParameter("trainee", trainee);
            return query.list();
        }
    }

    // Get requests by trainee and course
    public SuspensionRequest findByTraineeAndCourse(Trainee trainee, Course course) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<SuspensionRequest> query = session.createQuery(
                "FROM SuspensionRequest WHERE trainee = :trainee " +
                "AND course = :course ORDER BY submittedAt DESC",
                SuspensionRequest.class);
            query.setParameter("trainee", trainee);
            query.setParameter("course", course);
            query.setMaxResults(1);
            return query.uniqueResult();
        }
    }

    // Approve a suspension request
    public void approveRequest(int requestId, String adminNote, String letterPath) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            SuspensionRequest request = session.get(SuspensionRequest.class, requestId);
            if (request != null) {
                request.setStatus(SuspensionStatus.APPROVED);
                request.setAdminNote(adminNote);
                request.setLetterPath(letterPath);
                request.setReviewedAt(LocalDateTime.now());
                session.merge(request);
            }
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Reject a suspension request
    public void rejectRequest(int requestId, String adminNote) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            SuspensionRequest request = session.get(SuspensionRequest.class, requestId);
            if (request != null) {
                request.setStatus(SuspensionStatus.REJECTED);
                request.setAdminNote(adminNote);
                request.setReviewedAt(LocalDateTime.now());
                session.merge(request);
            }
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Count pending requests
    public long countPending() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                "SELECT COUNT(r) FROM SuspensionRequest r WHERE r.status = 'PENDING'",
                Long.class).uniqueResult();
        }
    }
}
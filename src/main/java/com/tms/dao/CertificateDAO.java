package com.tms.dao;

import com.tms.model.Certificate;
import com.tms.model.Enrollment;
import com.tms.model.Trainee;
import com.tms.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import java.util.List;

public class CertificateDAO {

    // Save a new certificate
    public void save(Certificate certificate) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.persist(certificate);
            transaction.commit();
            System.out.println("✅ Certificate saved for enrollment: " +
                certificate.getEnrollment().getEnrollmentId());
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Update existing certificate
    public void update(Certificate certificate) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.merge(certificate);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Find certificate by ID
    public Certificate findById(int certificateId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Certificate.class, certificateId);
        }
    }

    // Find certificate by enrollment
    public Certificate findByEnrollment(Enrollment enrollment) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Certificate> query = session.createQuery(
                "FROM Certificate WHERE enrollment = :enrollment",
                Certificate.class);
            query.setParameter("enrollment", enrollment);
            return query.uniqueResult();
        }
    }

    // Get all certificates for a trainee
    public List<Certificate> findByTrainee(Trainee trainee) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Certificate> query = session.createQuery(
                "FROM Certificate WHERE enrollment.trainee = :trainee " +
                "ORDER BY issueDate DESC", Certificate.class);
            query.setParameter("trainee", trainee);
            return query.list();
        }
    }

    // Get all certificates
    public List<Certificate> findAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                "FROM Certificate ORDER BY issueDate DESC",
                Certificate.class).list();
        }
    }

    // Check if certificate already exists for enrollment
    public boolean existsForEnrollment(Enrollment enrollment) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Long> query = session.createQuery(
                "SELECT COUNT(c) FROM Certificate c " +
                "WHERE c.enrollment = :enrollment", Long.class);
            query.setParameter("enrollment", enrollment);
            return query.uniqueResult() > 0;
        }
    }

    // Update certificate file path
    public void updateFilePath(int certificateId, String filePath) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            Certificate certificate = session.get(Certificate.class, certificateId);
            if (certificate != null) {
                certificate.setFilePath(filePath);
                session.merge(certificate);
            }
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Count all certificates issued
    public long countAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                "SELECT COUNT(c) FROM Certificate c", Long.class).uniqueResult();
        }
    }
}
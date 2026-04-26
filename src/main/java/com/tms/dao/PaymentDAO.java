package com.tms.dao;

import com.tms.model.Enrollment;
import com.tms.model.Payment;
import com.tms.model.Payment.PaymentStatus;
import com.tms.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import java.util.List;

public class PaymentDAO {

    // Save a new payment
    public void save(Payment payment) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.persist(payment);
            transaction.commit();
            System.out.println("✅ Payment saved: " + payment.getTransactionRef());
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Update existing payment
    public void update(Payment payment) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.merge(payment);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Find payment by ID
    public Payment findById(int paymentId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Payment.class, paymentId);
        }
    }

    // Find payment by enrollment
    public Payment findByEnrollment(Enrollment enrollment) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Payment> query = session.createQuery(
                "FROM Payment WHERE enrollment = :enrollment", Payment.class);
            query.setParameter("enrollment", enrollment);
            return query.uniqueResult();
        }
    }

    // Get all payments
    public List<Payment> findAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                "FROM Payment ORDER BY paymentDate DESC", Payment.class).list();
        }
    }

    // Get payments by status
    public List<Payment> findByStatus(PaymentStatus status) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Payment> query = session.createQuery(
                "FROM Payment WHERE paymentStatus = :status", Payment.class);
            query.setParameter("status", status);
            return query.list();
        }
    }

    // Update payment status
    public void updateStatus(int paymentId, PaymentStatus status) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            Payment payment = session.get(Payment.class, paymentId);
            if (payment != null) {
                payment.setPaymentStatus(status);
                session.merge(payment);
            }
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Check if enrollment has been paid
    public boolean isPaid(Enrollment enrollment) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Long> query = session.createQuery(
                "SELECT COUNT(p) FROM Payment p WHERE p.enrollment = :enrollment " +
                "AND p.paymentStatus = :status", Long.class);
            query.setParameter("enrollment", enrollment);
            query.setParameter("status", PaymentStatus.PAID);
            return query.uniqueResult() > 0;
        }
    }

    // Get total revenue
    public double getTotalRevenue() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Double total = session.createQuery(
                "SELECT SUM(p.amount) FROM Payment p WHERE p.paymentStatus = 'PAID'",
                Double.class).uniqueResult();
            return total != null ? total : 0.0;
        }
    }

    // Count all payments
    public long countAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                "SELECT COUNT(p) FROM Payment p", Long.class).uniqueResult();
        }
    }
}
package com.tms.dao;

import com.tms.model.Trainee;
import com.tms.model.Trainee.TraineeStatus;
import com.tms.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import java.util.List;

public class TraineeDAO {

    // Save a new trainee
    public void save(Trainee trainee) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.persist(trainee);
            transaction.commit();
            System.out.println("✅ Trainee saved: " + trainee.getFirstName());
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Update existing trainee
    public void update(Trainee trainee) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.merge(trainee);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Delete a trainee
    public void delete(int traineeId) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            Trainee trainee = session.get(Trainee.class, traineeId);
            if (trainee != null) session.remove(trainee);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Find trainee by ID
    public Trainee findById(int traineeId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Trainee.class, traineeId);
        }
    }

    // Find trainee by user ID
    public Trainee findByUserId(int userId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Trainee> query = session.createQuery(
                "FROM Trainee WHERE user.userId = :userId", Trainee.class);
            query.setParameter("userId", userId);
            return query.uniqueResult();
        }
    }

    // Get all trainees
    public List<Trainee> findAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("FROM Trainee", Trainee.class).list();
        }
    }

    // Get trainees by status
    public List<Trainee> findByStatus(TraineeStatus status) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Trainee> query = session.createQuery(
                "FROM Trainee WHERE status = :status", Trainee.class);
            query.setParameter("status", status);
            return query.list();
        }
    }

    // Update trainee status
    public void updateStatus(int traineeId, TraineeStatus status) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            Trainee trainee = session.get(Trainee.class, traineeId);
            if (trainee != null) {
                trainee.setStatus(status);
                session.merge(trainee);
            }
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Count all trainees
    public long countAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                "SELECT COUNT(t) FROM Trainee t", Long.class).uniqueResult();
        }
    }

    // Count trainees by status
    public long countByStatus(TraineeStatus status) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Long> query = session.createQuery(
                "SELECT COUNT(t) FROM Trainee t WHERE t.status = :status", Long.class);
            query.setParameter("status", status);
            return query.uniqueResult();
        }
    }

    // Check if passport/ID already exists
    public boolean passportOrIdExists(String passportOrId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Long> query = session.createQuery(
                "SELECT COUNT(t) FROM Trainee t WHERE t.passportOrId = :passportOrId",
                Long.class);
            query.setParameter("passportOrId", passportOrId);
            return query.uniqueResult() > 0;
        }
    }
}
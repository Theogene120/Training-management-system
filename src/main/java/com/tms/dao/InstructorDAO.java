package com.tms.dao;

import com.tms.model.Instructor;
import com.tms.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import java.util.List;

public class InstructorDAO {

    // Save a new instructor
    public void save(Instructor instructor) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.persist(instructor);
            transaction.commit();
            System.out.println("✅ Instructor saved: " + instructor.getFirstName());
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Update existing instructor
    public void update(Instructor instructor) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.merge(instructor);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Delete an instructor
    public void delete(int instructorId) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            Instructor instructor = session.get(Instructor.class, instructorId);
            if (instructor != null) session.remove(instructor);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Find instructor by ID
    public Instructor findById(int instructorId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Instructor.class, instructorId);
        }
    }

    // Find instructor by user ID
    public Instructor findByUserId(int userId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Instructor> query = session.createQuery(
                "FROM Instructor WHERE user.userId = :userId", Instructor.class);
            query.setParameter("userId", userId);
            return query.uniqueResult();
        }
    }

    // Get all instructors
    public List<Instructor> findAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                "FROM Instructor", Instructor.class).list();
        }
    }

    // Find instructors by field of interest
    public List<Instructor> findByFieldOfInterest(String field) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Instructor> query = session.createQuery(
                "FROM Instructor WHERE fieldOfInterest LIKE :field", Instructor.class);
            query.setParameter("field", "%" + field + "%");
            return query.list();
        }
    }

    // Find instructors by country
    public List<Instructor> findByCountry(String country) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Instructor> query = session.createQuery(
                "FROM Instructor WHERE residenceCountry = :country", Instructor.class);
            query.setParameter("country", country);
            return query.list();
        }
    }

    // Count all instructors
    public long countAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                "SELECT COUNT(i) FROM Instructor i", Long.class).uniqueResult();
        }
    }
}

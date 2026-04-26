package com.tms.dao;

import com.tms.model.Course;
import com.tms.model.CourseUnit;
import com.tms.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import java.util.List;

public class CourseUnitDAO {

    public void save(CourseUnit unit) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.persist(unit);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    public void update(CourseUnit unit) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.merge(unit);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    public void delete(int unitId) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            CourseUnit unit = session.get(CourseUnit.class, unitId);
            if (unit != null) session.remove(unit);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    public CourseUnit findById(int unitId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(CourseUnit.class, unitId);
        }
    }

    public List<CourseUnit> findByCourse(Course course) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<CourseUnit> query = session.createQuery(
                "FROM CourseUnit WHERE course = :course ORDER BY unitNumber ASC",
                CourseUnit.class);
            query.setParameter("course", course);
            return query.list();
        }
    }

    public long countByCourse(Course course) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Long> query = session.createQuery(
                "SELECT COUNT(u) FROM CourseUnit u WHERE u.course = :course",
                Long.class);
            query.setParameter("course", course);
            return query.uniqueResult();
        }
    }
}
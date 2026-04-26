package com.tms.dao;

import com.tms.model.CourseUnit;
import com.tms.model.Material;
import com.tms.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import java.util.List;

public class MaterialDAO {

    public void save(Material material) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.persist(material);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    public void update(Material material) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.merge(material);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    public void delete(int materialId) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            Material material = session.get(Material.class, materialId);
            if (material != null) session.remove(material);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    public Material findById(int materialId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Material.class, materialId);
        }
    }

    public List<Material> findByUnit(CourseUnit unit) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Material> query = session.createQuery(
                "FROM Material WHERE unit = :unit ORDER BY uploadedAt DESC",
                Material.class);
            query.setParameter("unit", unit);
            return query.list();
        }
    }

    public void deleteByUnit(CourseUnit unit) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.createMutationQuery(
                "DELETE FROM Material WHERE unit = :unit")
                .setParameter("unit", unit)
                .executeUpdate();
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }
}
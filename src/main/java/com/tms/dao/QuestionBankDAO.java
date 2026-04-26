package com.tms.dao;

import com.tms.model.AnswerOption;
import com.tms.model.CourseUnit;
import com.tms.model.QuestionBank;
import com.tms.model.QuestionBank.QuestionType;
import com.tms.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import java.util.List;

public class QuestionBankDAO {

    // Save a new question
    public void save(QuestionBank question) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.persist(question);
            transaction.commit();
            System.out.println("✅ Question saved: " + question.getQuestionText());
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Update existing question
    public void update(QuestionBank question) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.merge(question);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Delete a question
    public void delete(int questionId) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            QuestionBank question = session.get(QuestionBank.class, questionId);
            if (question != null) session.remove(question);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Find question by ID
    public QuestionBank findById(int questionId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(QuestionBank.class, questionId);
        }
    }

    // Get all questions by unit
    public List<QuestionBank> findByUnit(CourseUnit unit) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<QuestionBank> query = session.createQuery(
                "FROM QuestionBank WHERE unit = :unit", QuestionBank.class);
            query.setParameter("unit", unit);
            return query.list();
        }
    }

    // Get questions by unit and type
    public List<QuestionBank> findByUnitAndType(CourseUnit unit, QuestionType type) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<QuestionBank> query = session.createQuery(
                "FROM QuestionBank WHERE unit = :unit AND questionType = :type",
                QuestionBank.class);
            query.setParameter("unit", unit);
            query.setParameter("type", type);
            return query.list();
        }
    }

    // Get all questions
    public List<QuestionBank> findAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                "FROM QuestionBank", QuestionBank.class).list();
        }
    }

    // Randomly select N questions from a unit
    public List<QuestionBank> findRandomByUnit(CourseUnit unit, int count) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<QuestionBank> query = session.createQuery(
                "FROM QuestionBank WHERE unit = :unit ORDER BY RAND()",
                QuestionBank.class);
            query.setParameter("unit", unit);
            query.setMaxResults(count);
            return query.list();
        }
    }

    // Randomly select N questions from multiple units
    public List<QuestionBank> findRandomByUnits(List<CourseUnit> units, int count) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<QuestionBank> query = session.createQuery(
                "FROM QuestionBank WHERE unit IN :units ORDER BY RAND()",
                QuestionBank.class);
            query.setParameter("units", units);
            query.setMaxResults(count);
            return query.list();
        }
    }

    // Count questions by unit
    public long countByUnit(CourseUnit unit) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Long> query = session.createQuery(
                "SELECT COUNT(q) FROM QuestionBank q WHERE q.unit = :unit",
                Long.class);
            query.setParameter("unit", unit);
            return query.uniqueResult();
        }
    }

    // =====================
    // ANSWER OPTION OPERATIONS
    // =====================

    // Save answer option
    public void saveAnswerOption(AnswerOption option) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.persist(option);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Get answer options by question
    public List<AnswerOption> findAnswersByQuestion(QuestionBank question) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<AnswerOption> query = session.createQuery(
                "FROM AnswerOption WHERE question = :question", AnswerOption.class);
            query.setParameter("question", question);
            return query.list();
        }
    }

    // Get correct answer for a question
    public AnswerOption findCorrectAnswer(QuestionBank question) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<AnswerOption> query = session.createQuery(
                "FROM AnswerOption WHERE question = :question AND isCorrect = true",
                AnswerOption.class);
            query.setParameter("question", question);
            return query.uniqueResult();
        }
    }
}
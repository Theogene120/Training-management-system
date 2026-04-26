package com.tms.dao;

import com.tms.model.CourseUnit;
import com.tms.model.Quiz;
import com.tms.model.QuizSubmission;
import com.tms.model.Trainee;
import com.tms.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import java.util.List;

public class QuizDAO {

    // Save a new quiz
    public void save(Quiz quiz) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.persist(quiz);
            transaction.commit();
            System.out.println("✅ Quiz saved: " + quiz.getTitle());
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Update existing quiz
    public void update(Quiz quiz) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.merge(quiz);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Delete a quiz
    public void delete(int quizId) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            Quiz quiz = session.get(Quiz.class, quizId);
            if (quiz != null) session.remove(quiz);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Find quiz by ID
    public Quiz findById(int quizId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Quiz.class, quizId);
        }
    }

    // Get all quizzes by unit
    public List<Quiz> findByUnit(CourseUnit unit) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Quiz> query = session.createQuery(
                "FROM Quiz WHERE unit = :unit ORDER BY createdAt DESC",
                Quiz.class);
            query.setParameter("unit", unit);
            return query.list();
        }
    }

    // Get all quizzes
    public List<Quiz> findAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                "FROM Quiz ORDER BY createdAt DESC", Quiz.class).list();
        }
    }

    // =====================
    // SUBMISSION OPERATIONS
    // =====================

    // Save quiz submission
    public void saveSubmission(QuizSubmission submission) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.persist(submission);
            transaction.commit();
            System.out.println("✅ Quiz submission saved for: " +
                submission.getTrainee().getFirstName());
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Update quiz submission
    public void updateSubmission(QuizSubmission submission) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.merge(submission);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Find submission by quiz and trainee
    public QuizSubmission findSubmissionByQuizAndTrainee(Quiz quiz, Trainee trainee) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<QuizSubmission> query = session.createQuery(
                "FROM QuizSubmission WHERE quiz = :quiz AND trainee = :trainee",
                QuizSubmission.class);
            query.setParameter("quiz", quiz);
            query.setParameter("trainee", trainee);
            return query.uniqueResult();
        }
    }

    // Get all submissions for a quiz
    public List<QuizSubmission> findSubmissionsByQuiz(Quiz quiz) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<QuizSubmission> query = session.createQuery(
                "FROM QuizSubmission WHERE quiz = :quiz ORDER BY submittedAt DESC",
                QuizSubmission.class);
            query.setParameter("quiz", quiz);
            return query.list();
        }
    }

    // Get all submissions by a trainee
    public List<QuizSubmission> findSubmissionsByTrainee(Trainee trainee) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<QuizSubmission> query = session.createQuery(
                "FROM QuizSubmission WHERE trainee = :trainee ORDER BY submittedAt DESC",
                QuizSubmission.class);
            query.setParameter("trainee", trainee);
            return query.list();
        }
    }

    // Check if trainee already took a quiz
    public boolean hasSubmitted(Quiz quiz, Trainee trainee) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Long> query = session.createQuery(
                "SELECT COUNT(s) FROM QuizSubmission s " +
                "WHERE s.quiz = :quiz AND s.trainee = :trainee", Long.class);
            query.setParameter("quiz", quiz);
            query.setParameter("trainee", trainee);
            return query.uniqueResult() > 0;
        }
    }

    // Get average score for a quiz
    public double getAverageScore(Quiz quiz) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Double> query = session.createQuery(
                "SELECT AVG(s.score) FROM QuizSubmission s WHERE s.quiz = :quiz",
                Double.class);
            query.setParameter("quiz", quiz);
            Double avg = query.uniqueResult();
            return avg != null ? avg : 0.0;
        }
    }
    // Find all by course (via unit)
    public java.util.List<Quiz> findByCourse(com.tms.model.Course course) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Quiz> query = session.createQuery(
                "FROM Quiz WHERE unit.course = :course", Quiz.class);
            query.setParameter("course", course);
            return query.list();
        }
    }
}
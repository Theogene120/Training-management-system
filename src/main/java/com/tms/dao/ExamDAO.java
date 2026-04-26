package com.tms.dao;

import com.tms.model.Course;
import com.tms.model.Exam;
import com.tms.model.Exam.ExamType;
import com.tms.model.ExamSubmission;
import com.tms.model.Trainee;
import com.tms.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import java.util.List;

public class ExamDAO {

    // Save a new exam
    public void save(Exam exam) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.persist(exam);
            transaction.commit();
            System.out.println("✅ Exam saved: " + exam.getTitle());
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Update existing exam
    public void update(Exam exam) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.merge(exam);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Delete an exam
    public void delete(int examId) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            Exam exam = session.get(Exam.class, examId);
            if (exam != null) session.remove(exam);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Find exam by ID
    public Exam findById(int examId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Exam.class, examId);
        }
    }

    // Get all exams by course
    public List<Exam> findByCourse(Course course) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Exam> query = session.createQuery(
                "FROM Exam WHERE course = :course ORDER BY createdAt DESC",
                Exam.class);
            query.setParameter("course", course);
            return query.list();
        }
    }

    // Get exams by course and type
    public List<Exam> findByCourseAndType(Course course, ExamType type) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Exam> query = session.createQuery(
                "FROM Exam WHERE course = :course AND examType = :type",
                Exam.class);
            query.setParameter("course", course);
            query.setParameter("type", type);
            return query.list();
        }
    }

    // Get all exams
    public List<Exam> findAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                "FROM Exam ORDER BY createdAt DESC", Exam.class).list();
        }
    }

    // =====================
    // SUBMISSION OPERATIONS
    // =====================

    // Save exam submission
    public void saveSubmission(ExamSubmission submission) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.persist(submission);
            transaction.commit();
            System.out.println("✅ Exam submission saved for: " +
                submission.getTrainee().getFirstName());
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Update exam submission
    public void updateSubmission(ExamSubmission submission) {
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

    // Find submission by exam and trainee
    public ExamSubmission findSubmissionByExamAndTrainee(Exam exam, Trainee trainee) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<ExamSubmission> query = session.createQuery(
                "FROM ExamSubmission WHERE exam = :exam AND trainee = :trainee",
                ExamSubmission.class);
            query.setParameter("exam", exam);
            query.setParameter("trainee", trainee);
            return query.uniqueResult();
        }
    }

    // Get all submissions for an exam
    public List<ExamSubmission> findSubmissionsByExam(Exam exam) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<ExamSubmission> query = session.createQuery(
                "FROM ExamSubmission WHERE exam = :exam ORDER BY submittedAt DESC",
                ExamSubmission.class);
            query.setParameter("exam", exam);
            return query.list();
        }
    }

    // Get all submissions by a trainee
    public List<ExamSubmission> findSubmissionsByTrainee(Trainee trainee) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<ExamSubmission> query = session.createQuery(
                "FROM ExamSubmission WHERE trainee = :trainee ORDER BY submittedAt DESC",
                ExamSubmission.class);
            query.setParameter("trainee", trainee);
            return query.list();
        }
    }

    // Check if trainee already took an exam
    public boolean hasSubmitted(Exam exam, Trainee trainee) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Long> query = session.createQuery(
                "SELECT COUNT(s) FROM ExamSubmission s " +
                "WHERE s.exam = :exam AND s.trainee = :trainee", Long.class);
            query.setParameter("exam", exam);
            query.setParameter("trainee", trainee);
            return query.uniqueResult() > 0;
        }
    }

    // Get average score for an exam
    public double getAverageScore(Exam exam) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Double> query = session.createQuery(
                "SELECT AVG(s.score) FROM ExamSubmission s WHERE s.exam = :exam",
                Double.class);
            query.setParameter("exam", exam);
            Double avg = query.uniqueResult();
            return avg != null ? avg : 0.0;
        }
    }

    // Get highest score for an exam
    public double getHighestScore(Exam exam) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Double> query = session.createQuery(
                "SELECT MAX(s.score) FROM ExamSubmission s WHERE s.exam = :exam",
                Double.class);
            query.setParameter("exam", exam);
            Double max = query.uniqueResult();
            return max != null ? max : 0.0;
        }
    }
    // Find exam submission by ID
    public com.tms.model.ExamSubmission findSubmissionById(int submissionId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(com.tms.model.ExamSubmission.class, submissionId);
        }
    }
}
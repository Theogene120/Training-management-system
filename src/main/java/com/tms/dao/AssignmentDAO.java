package com.tms.dao;

import com.tms.model.Assignment;
import com.tms.model.AssignmentSubmission;
import com.tms.model.CourseUnit;
import com.tms.model.Trainee;
import com.tms.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import java.util.List;

public class AssignmentDAO {

    // Save a new assignment
    public void save(Assignment assignment) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.persist(assignment);
            transaction.commit();
            System.out.println("✅ Assignment saved: " + assignment.getTitle());
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Update existing assignment
    public void update(Assignment assignment) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.merge(assignment);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Delete an assignment
    public void delete(int assignmentId) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            Assignment assignment = session.get(Assignment.class, assignmentId);
            if (assignment != null) session.remove(assignment);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Find assignment by ID
    public Assignment findById(int assignmentId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Assignment.class, assignmentId);
        }
    }

    // Get all assignments by unit
    public List<Assignment> findByUnit(CourseUnit unit) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Assignment> query = session.createQuery(
                "FROM Assignment WHERE unit = :unit ORDER BY createdAt DESC",
                Assignment.class);
            query.setParameter("unit", unit);
            return query.list();
        }
    }

    // Get all assignments
    public List<Assignment> findAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                "FROM Assignment ORDER BY createdAt DESC", Assignment.class).list();
        }
    }

    // =====================
    // SUBMISSION OPERATIONS
    // =====================

    // Save a new submission
    public void saveSubmission(AssignmentSubmission submission) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.persist(submission);
            transaction.commit();
            System.out.println("✅ Submission saved for: " +
                submission.getTrainee().getFirstName());
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            throw e;
        }
    }

    // Update submission (for grading)
    public void updateSubmission(AssignmentSubmission submission) {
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

    // Find submission by ID
    public AssignmentSubmission findSubmissionById(int submissionId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(AssignmentSubmission.class, submissionId);
        }
    }

    // Find submission by assignment and trainee
    public AssignmentSubmission findSubmissionByAssignmentAndTrainee(
            Assignment assignment, Trainee trainee) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<AssignmentSubmission> query = session.createQuery(
                "FROM AssignmentSubmission WHERE assignment = :assignment " +
                "AND trainee = :trainee", AssignmentSubmission.class);
            query.setParameter("assignment", assignment);
            query.setParameter("trainee", trainee);
            return query.uniqueResult();
        }
    }

    // Get all submissions for an assignment
    public List<AssignmentSubmission> findSubmissionsByAssignment(Assignment assignment) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<AssignmentSubmission> query = session.createQuery(
                "FROM AssignmentSubmission WHERE assignment = :assignment " +
                "ORDER BY submittedAt DESC", AssignmentSubmission.class);
            query.setParameter("assignment", assignment);
            return query.list();
        }
    }

    // Get all submissions by a trainee
    public List<AssignmentSubmission> findSubmissionsByTrainee(Trainee trainee) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<AssignmentSubmission> query = session.createQuery(
                "FROM AssignmentSubmission WHERE trainee = :trainee " +
                "ORDER BY submittedAt DESC", AssignmentSubmission.class);
            query.setParameter("trainee", trainee);
            return query.list();
        }
    }

    // Check if trainee already submitted
    public boolean hasSubmitted(Assignment assignment, Trainee trainee) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Long> query = session.createQuery(
                "SELECT COUNT(s) FROM AssignmentSubmission s " +
                "WHERE s.assignment = :assignment AND s.trainee = :trainee",
                Long.class);
            query.setParameter("assignment", assignment);
            query.setParameter("trainee", trainee);
            return query.uniqueResult() > 0;
        }
    }
    // Find all by course (via unit)
    public java.util.List<Assignment> findByCourse(com.tms.model.Course course) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Assignment> query = session.createQuery(
                "FROM Assignment WHERE unit.course = :course", Assignment.class);
            query.setParameter("course", course);
            return query.list();
        }
    }
}
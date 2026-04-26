package com.tms.service;

import com.tms.dao.AssignmentDAO;
import com.tms.model.Assignment;
import com.tms.model.AssignmentSubmission;
import com.tms.model.CourseUnit;
import com.tms.model.Trainee;
import java.time.LocalDateTime;
import java.util.List;

public class AssignmentService {

    private final AssignmentDAO assignmentDAO = new AssignmentDAO();

    // Create a new assignment
    public boolean createAssignment(Assignment assignment) {
        try {
            assignmentDAO.save(assignment);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error creating assignment: " + e.getMessage());
            return false;
        }
    }

    // Update an assignment
    public boolean updateAssignment(Assignment assignment) {
        try {
            assignmentDAO.update(assignment);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error updating assignment: " + e.getMessage());
            return false;
        }
    }

    // Delete an assignment
    public boolean deleteAssignment(int assignmentId) {
        try {
            assignmentDAO.delete(assignmentId);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error deleting assignment: " + e.getMessage());
            return false;
        }
    }

    // Get assignment by ID
    public Assignment getAssignmentById(int assignmentId) {
        return assignmentDAO.findById(assignmentId);
    }

    // Get assignments by unit
    public List<Assignment> getAssignmentsByUnit(CourseUnit unit) {
        return assignmentDAO.findByUnit(unit);
    }

    // Submit assignment
    public boolean submitAssignment(Assignment assignment, Trainee trainee,
                                    String filePath) {
        try {
            if (assignmentDAO.hasSubmitted(assignment, trainee)) {
                System.out.println("❌ Trainee already submitted this assignment");
                return false;
            }
            AssignmentSubmission submission = new AssignmentSubmission(
                assignment, trainee, filePath);
            assignmentDAO.saveSubmission(submission);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error submitting assignment: " + e.getMessage());
            return false;
        }
    }

    // Grade a submission
    public boolean gradeSubmission(int submissionId, double grade, String feedback) {
        try {
            AssignmentSubmission submission =
                assignmentDAO.findSubmissionById(submissionId);
            if (submission == null) return false;
            submission.setGrade(grade);
            submission.setFeedback(feedback);
            submission.setGradedAt(LocalDateTime.now());
            assignmentDAO.updateSubmission(submission);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error grading submission: " + e.getMessage());
            return false;
        }
    }

    // Get all submissions for an assignment
    public List<AssignmentSubmission> getSubmissionsByAssignment(Assignment assignment) {
        return assignmentDAO.findSubmissionsByAssignment(assignment);
    }

    // Get all submissions by a trainee
    public List<AssignmentSubmission> getSubmissionsByTrainee(Trainee trainee) {
        return assignmentDAO.findSubmissionsByTrainee(trainee);
    }

    // Get submission by assignment and trainee
    public AssignmentSubmission getSubmission(Assignment assignment, Trainee trainee) {
        return assignmentDAO.findSubmissionByAssignmentAndTrainee(assignment, trainee);
    }

    // Check if trainee has submitted
    public boolean hasSubmitted(Assignment assignment, Trainee trainee) {
        return assignmentDAO.hasSubmitted(assignment, trainee);
    }
}
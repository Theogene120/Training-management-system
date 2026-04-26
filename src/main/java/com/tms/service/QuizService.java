package com.tms.service;

import com.tms.dao.QuizDAO;
import com.tms.dao.QuestionBankDAO;
import com.tms.model.CourseUnit;
import com.tms.model.Quiz;
import com.tms.model.QuizSubmission;
import com.tms.model.Trainee;
import com.tms.model.QuestionBank;
import java.util.List;

public class QuizService {

    private final QuizDAO quizDAO = new QuizDAO();
    private final QuestionBankDAO questionBankDAO = new QuestionBankDAO();

    // Create a new quiz
    public boolean createQuiz(Quiz quiz) {
        try {
            quizDAO.save(quiz);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error creating quiz: " + e.getMessage());
            return false;
        }
    }

    // Update a quiz
    public boolean updateQuiz(Quiz quiz) {
        try {
            quizDAO.update(quiz);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error updating quiz: " + e.getMessage());
            return false;
        }
    }

    // Delete a quiz
    public boolean deleteQuiz(int quizId) {
        try {
            quizDAO.delete(quizId);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error deleting quiz: " + e.getMessage());
            return false;
        }
    }

    // Get quiz by ID
    public Quiz getQuizById(int quizId) {
        return quizDAO.findById(quizId);
    }

    // Get quizzes by unit
    public List<Quiz> getQuizzesByUnit(CourseUnit unit) {
        return quizDAO.findByUnit(unit);
    }

    // Submit a quiz and auto-calculate score
    public boolean submitQuiz(Quiz quiz, Trainee trainee,
                              List<Integer> selectedOptionIds) {
        try {
            if (quizDAO.hasSubmitted(quiz, trainee)) {
                System.out.println("❌ Trainee already submitted this quiz");
                return false;
            }
            // Calculate score
            double score = calculateScore(quiz, selectedOptionIds);
            QuizSubmission submission = new QuizSubmission(quiz, trainee);
            submission.setScore(score);
            quizDAO.saveSubmission(submission);
            System.out.println("✅ Quiz submitted with score: " + score);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error submitting quiz: " + e.getMessage());
            return false;
        }
    }

    // Calculate quiz score based on selected options
    private double calculateScore(Quiz quiz, List<Integer> selectedOptionIds) {
        double score = 0;
        for (QuestionBank question : quiz.getQuestions()) {
            var correctOption = questionBankDAO.findCorrectAnswer(question);
            if (correctOption != null &&
                selectedOptionIds.contains(correctOption.getOptionId())) {
                score += question.getMarks();
            }
        }
        return score;
    }

    // Get submission by quiz and trainee
    public QuizSubmission getSubmission(Quiz quiz, Trainee trainee) {
        return quizDAO.findSubmissionByQuizAndTrainee(quiz, trainee);
    }

    // Get all submissions for a quiz
    public List<QuizSubmission> getSubmissionsByQuiz(Quiz quiz) {
        return quizDAO.findSubmissionsByQuiz(quiz);
    }

    // Get all quiz submissions by a trainee
    public List<QuizSubmission> getSubmissionsByTrainee(Trainee trainee) {
        return quizDAO.findSubmissionsByTrainee(trainee);
    }

    // Check if trainee already took a quiz
    public boolean hasSubmitted(Quiz quiz, Trainee trainee) {
        return quizDAO.hasSubmitted(quiz, trainee);
    }

    // Get average score for a quiz
    public double getAverageScore(Quiz quiz) {
        return quizDAO.getAverageScore(quiz);
    }
}
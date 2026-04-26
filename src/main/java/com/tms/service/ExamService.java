package com.tms.service;

import com.tms.dao.ExamDAO;
import com.tms.dao.QuestionBankDAO;
import com.tms.model.Course;
import com.tms.model.CourseUnit;
import com.tms.model.Exam;
import com.tms.model.Exam.ExamType;
import com.tms.model.ExamSubmission;
import com.tms.model.QuestionBank;
import com.tms.model.Trainee;
import java.time.LocalDateTime;
import java.util.List;

public class ExamService {

    private final ExamDAO examDAO = new ExamDAO();
    private final QuestionBankDAO questionBankDAO = new QuestionBankDAO();

    // Create an exam with randomly selected questions
    public boolean createExam(Exam exam, List<CourseUnit> units, int questionCount) {
        try {
            // Randomly select questions from specified units
            List<QuestionBank> randomQuestions =
                questionBankDAO.findRandomByUnits(units, questionCount);
            if (randomQuestions.isEmpty()) {
                System.out.println("❌ No questions available in selected units");
                return false;
            }
            exam.setQuestions(randomQuestions);
            // Calculate total marks
            int totalMarks = randomQuestions.stream()
                .mapToInt(QuestionBank::getMarks).sum();
            exam.setTotalMarks(totalMarks);
            examDAO.save(exam);
            System.out.println("✅ Exam created with " + randomQuestions.size() +
                " questions, total marks: " + totalMarks);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error creating exam: " + e.getMessage());
            return false;
        }
    }

    // Get exam by ID
    public Exam getExamById(int examId) {
        return examDAO.findById(examId);
    }

    // Get exams by course
    public List<Exam> getExamsByCourse(Course course) {
        return examDAO.findByCourse(course);
    }

    // Get exams by course and type
    public List<Exam> getExamsByCourseAndType(Course course, ExamType type) {
        return examDAO.findByCourseAndType(course, type);
    }

    // Submit an exam
    public boolean submitExam(Exam exam, Trainee trainee,
                              List<Integer> selectedOptionIds) {
        try {
            if (examDAO.hasSubmitted(exam, trainee)) {
                System.out.println("❌ Trainee already submitted this exam");
                return false;
            }
            double score = calculateScore(exam, selectedOptionIds);
            ExamSubmission submission = new ExamSubmission(exam, trainee);
            submission.setScore(score);
            examDAO.saveSubmission(submission);
            System.out.println("✅ Exam submitted with score: " + score);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error submitting exam: " + e.getMessage());
            return false;
        }
    }

    // Grade an exam manually
    public boolean gradeExam(int submissionId, double score) {
        try {
            ExamSubmission submission = examDAO.findSubmissionById(submissionId);
            if (submission == null) return false;
            submission.setScore(score);
            submission.setGradedAt(LocalDateTime.now());
            examDAO.updateSubmission(submission);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error grading exam: " + e.getMessage());
            return false;
        }
    }

    // Calculate exam score
    private double calculateScore(Exam exam, List<Integer> selectedOptionIds) {
        double score = 0;
        for (QuestionBank question : exam.getQuestions()) {
            var correctOption = questionBankDAO.findCorrectAnswer(question);
            if (correctOption != null &&
                selectedOptionIds.contains(correctOption.getOptionId())) {
                score += question.getMarks();
            }
        }
        return score;
    }

    // Get submission by exam and trainee
    public ExamSubmission getSubmission(Exam exam, Trainee trainee) {
        return examDAO.findSubmissionByExamAndTrainee(exam, trainee);
    }

    // Get all submissions for an exam
    public List<ExamSubmission> getSubmissionsByExam(Exam exam) {
        return examDAO.findSubmissionsByExam(exam);
    }

    // Get all exam submissions by a trainee
    public List<ExamSubmission> getSubmissionsByTrainee(Trainee trainee) {
        return examDAO.findSubmissionsByTrainee(trainee);
    }

    // Check if trainee already took an exam
    public boolean hasSubmitted(Exam exam, Trainee trainee) {
        return examDAO.hasSubmitted(exam, trainee);
    }

    // Get average score for an exam
    public double getAverageScore(Exam exam) {
        return examDAO.getAverageScore(exam);
    }

    // Get highest score for an exam
    public double getHighestScore(Exam exam) {
        return examDAO.getHighestScore(exam);
    }
}
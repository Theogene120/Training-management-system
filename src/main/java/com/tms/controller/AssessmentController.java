package com.tms.controller;

import com.tms.dao.TraineeDAO;
import com.tms.model.*;
import com.tms.service.*;
import com.tms.util.FileUploadUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet(urlPatterns = {"/trainee/quiz", "/trainee/exam",
        "/trainee/assignment", "/instructor/quiz/create",
        "/instructor/exam/create", "/instructor/assignment/create",
        "/instructor/grade/assignment", "/instructor/grade/exam",
        "/instructor/question/add", "/instructor/assessments"})
@MultipartConfig(maxFileSize = 5242880)
public class AssessmentController extends HttpServlet {

    private final TraineeDAO traineeDAO = new TraineeDAO();
    private final QuizService quizService = new QuizService();
    private final ExamService examService = new ExamService();
    private final AssignmentService assignmentService = new AssignmentService();
    private final CourseService courseService = new CourseService();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        switch (path) {
            case "/trainee/quiz":
                showQuiz(request, response);
                break;
            case "/trainee/exam":
                showExam(request, response);
                break;
            case "/trainee/assignment":
                showAssignment(request, response);
                break;
            case "/instructor/assessments":
                showAssessmentsPage(request, response);
                break;
            default:
                response.sendRedirect(
                    request.getContextPath() + "/trainee/dashboard");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        switch (path) {
            case "/trainee/quiz":
                handleSubmitQuiz(request, response);
                break;
            case "/trainee/exam":
                handleSubmitExam(request, response);
                break;
            case "/trainee/assignment":
                handleSubmitAssignment(request, response);
                break;
            case "/instructor/quiz/create":
                handleCreateQuiz(request, response);
                break;
            case "/instructor/exam/create":
                handleCreateExam(request, response);
                break;
            case "/instructor/assignment/create":
                handleCreateAssignment(request, response);
                break;
            case "/instructor/grade/assignment":
                handleGradeAssignment(request, response);
                break;
            case "/instructor/question/add":
                handleAddQuestion(request, response);
                break;
            default:
                response.sendRedirect(
                    request.getContextPath() + "/instructor/dashboard");
        }
    }

    private void showAssessmentsPage(HttpServletRequest request,
                                     HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        int userId = (int) session.getAttribute("userId");
        com.tms.dao.InstructorDAO instructorDAO =
            new com.tms.dao.InstructorDAO();
        com.tms.model.Instructor instructor =
            instructorDAO.findByUserId(userId);
        if (instructor != null) {
            java.util.List<Course> courses =
                courseService.getCoursesByInstructor(instructor);
            request.setAttribute("courses", courses);
            String courseIdParam = request.getParameter("courseId");
            if (courseIdParam != null) {
                Course course = courseService.getCourseById(
                    Integer.parseInt(courseIdParam));
                request.setAttribute("selectedCourse", course);
                request.setAttribute("units",
                    courseService.getUnitsByCourse(course));
                com.tms.dao.QuizDAO quizDAO = new com.tms.dao.QuizDAO();
                com.tms.dao.ExamDAO examDAO = new com.tms.dao.ExamDAO();
                com.tms.dao.AssignmentDAO assignmentDAO =
                    new com.tms.dao.AssignmentDAO();
                request.setAttribute("quizzes", quizDAO.findByCourse(course));
                request.setAttribute("exams", examDAO.findByCourse(course));
                request.setAttribute("assignments",
                    assignmentDAO.findByCourse(course));
            }
        }
        request.getRequestDispatcher(
            "/WEB-INF/views/instructor/assessments.jsp")
            .forward(request, response);
    }

    private void handleAddQuestion(HttpServletRequest request,
                                   HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int unitId = Integer.parseInt(request.getParameter("unitId"));
            String questionText = request.getParameter("questionText");
            String questionType = request.getParameter("questionType");
            int marks = Integer.parseInt(request.getParameter("marks"));
            CourseUnit unit = courseService.getUnitById(unitId);

            com.tms.model.QuestionBank question =
                new com.tms.model.QuestionBank(unit, questionText,
                    com.tms.model.QuestionBank.QuestionType
                        .valueOf(questionType), marks);

            com.tms.dao.QuestionBankDAO qbDAO =
                new com.tms.dao.QuestionBankDAO();
            qbDAO.save(question);

            String[] options = request.getParameterValues("optionText");
            String correctOption = request.getParameter("correctOption");
            if (options != null) {
                for (int i = 0; i < options.length; i++) {
                    if (options[i] != null && !options[i].trim().isEmpty()) {
                        boolean isCorrect =
                            String.valueOf(i).equals(correctOption);
                        com.tms.model.AnswerOption ao =
                            new com.tms.model.AnswerOption(
                                question, options[i].trim(), isCorrect);
                        qbDAO.saveAnswerOption(ao);
                    }
                }
            }
            request.setAttribute("success", "Question added successfully.");
        } catch (Exception e) {
            request.setAttribute("error",
                "Error adding question: " + e.getMessage());
        }
        String courseId = request.getParameter("courseId");
        response.sendRedirect(request.getContextPath() +
            "/instructor/assessments?courseId=" + courseId);
    }

    private void showQuiz(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {
        int quizId = Integer.parseInt(request.getParameter("quizId"));
        Quiz quiz = quizService.getQuizById(quizId);
        request.setAttribute("quiz", quiz);
        request.getRequestDispatcher(
            "/WEB-INF/views/trainee/quiz.jsp").forward(request, response);
    }

    private void showExam(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {
        int examId = Integer.parseInt(request.getParameter("examId"));
        Exam exam = examService.getExamById(examId);
        request.setAttribute("exam", exam);
        request.getRequestDispatcher(
            "/WEB-INF/views/trainee/exam.jsp").forward(request, response);
    }

    private void showAssignment(HttpServletRequest request,
                                HttpServletResponse response)
            throws ServletException, IOException {
        int assignmentId = Integer.parseInt(
            request.getParameter("assignmentId"));
        Assignment assignment =
            assignmentService.getAssignmentById(assignmentId);
        request.setAttribute("assignment", assignment);
        request.getRequestDispatcher(
            "/WEB-INF/views/trainee/assignment.jsp")
            .forward(request, response);
    }

    private void handleSubmitQuiz(HttpServletRequest request,
                                   HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession();
            int userId = (int) session.getAttribute("userId");
            Trainee trainee = traineeDAO.findByUserId(userId);
            int quizId = Integer.parseInt(request.getParameter("quizId"));
            Quiz quiz = quizService.getQuizById(quizId);

            String[] selectedOptions = request.getParameterValues("answers");
            List<Integer> optionIds = Arrays.stream(selectedOptions)
                .map(Integer::parseInt).collect(Collectors.toList());

            boolean success = quizService.submitQuiz(quiz, trainee, optionIds);
            if (success) {
                request.setAttribute("success", "Quiz submitted successfully!");
            } else {
                request.setAttribute("error", "Already submitted this quiz.");
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error: " + e.getMessage());
        }
        response.sendRedirect(
            request.getContextPath() + "/trainee/dashboard");
    }

    private void handleSubmitExam(HttpServletRequest request,
                                   HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession();
            int userId = (int) session.getAttribute("userId");
            Trainee trainee = traineeDAO.findByUserId(userId);
            int examId = Integer.parseInt(request.getParameter("examId"));
            Exam exam = examService.getExamById(examId);

            String[] selectedOptions = request.getParameterValues("answers");
            List<Integer> optionIds = Arrays.stream(selectedOptions)
                .map(Integer::parseInt).collect(Collectors.toList());

            boolean success = examService.submitExam(exam, trainee, optionIds);
            if (success) {
                request.setAttribute("success", "Exam submitted successfully!");
            } else {
                request.setAttribute("error", "Already submitted this exam.");
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error: " + e.getMessage());
        }
        response.sendRedirect(
            request.getContextPath() + "/trainee/dashboard");
    }

    private void handleSubmitAssignment(HttpServletRequest request,
                                         HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession();
            int userId = (int) session.getAttribute("userId");
            Trainee trainee = traineeDAO.findByUserId(userId);
            int assignmentId = Integer.parseInt(
                request.getParameter("assignmentId"));
            Assignment assignment =
                assignmentService.getAssignmentById(assignmentId);

            Part filePart = request.getPart("submissionFile");
            String uploadDir = getServletContext()
                .getRealPath("/assets/uploads/submissions");
            String fullSubPath = FileUploadUtil.uploadFile(filePart, uploadDir);
            String subFileName = fullSubPath.substring(
                fullSubPath.lastIndexOf(java.io.File.separator) + 1);
            String filePath = "assets/uploads/submissions/" + subFileName;

            boolean success = assignmentService.submitAssignment(
                assignment, trainee, filePath);
            if (success) {
                request.setAttribute("success",
                    "Assignment submitted successfully!");
            } else {
                request.setAttribute("error",
                    "Already submitted this assignment.");
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error: " + e.getMessage());
        }
        response.sendRedirect(
            request.getContextPath() + "/trainee/dashboard");
    }

    private void handleCreateQuiz(HttpServletRequest request,
                                   HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int unitId = Integer.parseInt(request.getParameter("unitId"));
            String title = request.getParameter("title");
            int totalMarks = Integer.parseInt(
                request.getParameter("totalMarks"));
            CourseUnit unit = courseService.getUnitById(unitId);
            Quiz quiz = new Quiz(unit, title, totalMarks);
            quizService.createQuiz(quiz);
            request.setAttribute("success", "Quiz created successfully.");
        } catch (Exception e) {
            request.setAttribute("error", "Error: " + e.getMessage());
        }
        response.sendRedirect(
            request.getContextPath() + "/instructor/dashboard");
    }

    private void handleCreateExam(HttpServletRequest request,
                                   HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int courseId = Integer.parseInt(request.getParameter("courseId"));
            String examType = request.getParameter("examType");
            String title = request.getParameter("title");
            int duration = Integer.parseInt(
                request.getParameter("durationMinutes"));
            int questionCount = Integer.parseInt(
                request.getParameter("questionCount"));

            Course course = courseService.getCourseById(courseId);
            List<CourseUnit> units = courseService.getUnitsByCourse(course);

            Exam exam = new Exam(course, Exam.ExamType.valueOf(examType),
                title, 0, duration);
            examService.createExam(exam, units, questionCount);
            request.setAttribute("success", "Exam created successfully.");
        } catch (Exception e) {
            request.setAttribute("error", "Error: " + e.getMessage());
        }
        response.sendRedirect(
            request.getContextPath() + "/instructor/dashboard");
    }

    private void handleCreateAssignment(HttpServletRequest request,
                                         HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int unitId = Integer.parseInt(request.getParameter("unitId"));
            String title = request.getParameter("title");
            String description = request.getParameter("description");
            String instructions = request.getParameter("instructions");
            String dueDateStr = request.getParameter("dueDate");

            CourseUnit unit = courseService.getUnitById(unitId);
            Assignment assignment = new Assignment(unit, title, description,
                instructions, java.time.LocalDate.parse(dueDateStr));

            Part filePart = request.getPart("instructionFile");
            if (filePart != null && filePart.getSize() > 0) {
                String uploadDir = getServletContext()
                    .getRealPath("/assets/uploads/assignments");
                String fullAssPath = FileUploadUtil.uploadFile(
                    filePart, uploadDir);
                String assFileName = fullAssPath.substring(
                    fullAssPath.lastIndexOf(java.io.File.separator) + 1);
                String filePath = "assets/uploads/assignments/" + assFileName;
                assignment.setInstructionFile(filePath);
            }

            assignmentService.createAssignment(assignment);
            request.setAttribute("success", "Assignment created successfully.");
        } catch (Exception e) {
            request.setAttribute("error", "Error: " + e.getMessage());
        }
        response.sendRedirect(
            request.getContextPath() + "/instructor/dashboard");
    }

    private void handleGradeAssignment(HttpServletRequest request,
                                        HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int submissionId = Integer.parseInt(
                request.getParameter("submissionId"));
            double grade = Double.parseDouble(request.getParameter("grade"));
            String feedback = request.getParameter("feedback");
            assignmentService.gradeSubmission(submissionId, grade, feedback);
            request.setAttribute("success", "Assignment graded successfully.");
        } catch (Exception e) {
            request.setAttribute("error", "Error: " + e.getMessage());
        }
        response.sendRedirect(
            request.getContextPath() + "/instructor/dashboard");
    }
}
package com.tms.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;
import java.util.List;

@Entity
@Table(name = "exams")
public class Exam {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "exam_id")
    private int examId;

    @ManyToOne
    @JoinColumn(name = "course_id", nullable = false)
    private Course course;

    @Enumerated(EnumType.STRING)
    @Column(name = "exam_type", nullable = false)
    private ExamType examType;

    @Column(name = "title", nullable = false, length = 150)
    private String title;

    @Column(name = "total_marks", nullable = false)
    private int totalMarks = 0;

    @Column(name = "duration_minutes", nullable = false)
    private int durationMinutes = 60;

    @Column(name = "created_at")
    private LocalDateTime createdAt;

    @ManyToMany
    @JoinTable(
        name = "exam_questions",
        joinColumns = @JoinColumn(name = "exam_id"),
        inverseJoinColumns = @JoinColumn(name = "question_id")
    )
    private List<QuestionBank> questions;

    // Enum
    public enum ExamType {
        CAT, FINAL
    }

    // Constructors
    public Exam() {}

    public Exam(Course course, ExamType examType, String title,
                int totalMarks, int durationMinutes) {
        this.course = course;
        this.examType = examType;
        this.title = title;
        this.totalMarks = totalMarks;
        this.durationMinutes = durationMinutes;
        this.createdAt = LocalDateTime.now();
    }

    // Getters and Setters
    public int getExamId() { return examId; }
    public void setExamId(int examId) { this.examId = examId; }

    public Course getCourse() { return course; }
    public void setCourse(Course course) { this.course = course; }

    public ExamType getExamType() { return examType; }
    public void setExamType(ExamType examType) { this.examType = examType; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public int getTotalMarks() { return totalMarks; }
    public void setTotalMarks(int totalMarks) { this.totalMarks = totalMarks; }

    public int getDurationMinutes() { return durationMinutes; }
    public void setDurationMinutes(int durationMinutes) { this.durationMinutes = durationMinutes; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

    public List<QuestionBank> getQuestions() { return questions; }
    public void setQuestions(List<QuestionBank> questions) { this.questions = questions; }

    @Override
    public String toString() {
        return "Exam{examId=" + examId +
               ", type=" + examType +
               ", title='" + title +
               "', totalMarks=" + totalMarks + "}";
    }
}

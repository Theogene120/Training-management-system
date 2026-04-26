package com.tms.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;
import java.util.List;

@Entity
@Table(name = "quizzes")
public class Quiz {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "quiz_id")
    private int quizId;

    @ManyToOne
    @JoinColumn(name = "unit_id", nullable = false)
    private CourseUnit unit;

    @Column(name = "title", nullable = false, length = 150)
    private String title;

    @Column(name = "total_marks", nullable = false)
    private int totalMarks = 0;

    @Column(name = "created_at")
    private LocalDateTime createdAt;

    @ManyToMany
    @JoinTable(
        name = "quiz_questions",
        joinColumns = @JoinColumn(name = "quiz_id"),
        inverseJoinColumns = @JoinColumn(name = "question_id")
    )
    private List<QuestionBank> questions;

    // Constructors
    public Quiz() {}

    public Quiz(CourseUnit unit, String title, int totalMarks) {
        this.unit = unit;
        this.title = title;
        this.totalMarks = totalMarks;
        this.createdAt = LocalDateTime.now();
    }

    // Getters and Setters
    public int getQuizId() { return quizId; }
    public void setQuizId(int quizId) { this.quizId = quizId; }

    public CourseUnit getUnit() { return unit; }
    public void setUnit(CourseUnit unit) { this.unit = unit; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public int getTotalMarks() { return totalMarks; }
    public void setTotalMarks(int totalMarks) { this.totalMarks = totalMarks; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

    public List<QuestionBank> getQuestions() { return questions; }
    public void setQuestions(List<QuestionBank> questions) { this.questions = questions; }

    @Override
    public String toString() {
        return "Quiz{quizId=" + quizId +
               ", title='" + title +
               "', totalMarks=" + totalMarks + "}";
    }
}
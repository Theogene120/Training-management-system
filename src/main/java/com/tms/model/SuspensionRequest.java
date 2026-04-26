package com.tms.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "suspension_requests")
public class SuspensionRequest {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "request_id")
    private int requestId;

    @ManyToOne
    @JoinColumn(name = "trainee_id", nullable = false)
    private Trainee trainee;

    @ManyToOne
    @JoinColumn(name = "course_id", nullable = false)
    private Course course;

    @Column(name = "reason", nullable = false, columnDefinition = "TEXT")
    private String reason;

    @Enumerated(EnumType.STRING)
    @Column(name = "status")
    private SuspensionStatus status = SuspensionStatus.PENDING;

    @Column(name = "submitted_at")
    private LocalDateTime submittedAt;

    @Column(name = "reviewed_at")
    private LocalDateTime reviewedAt;

    @Column(name = "admin_note", columnDefinition = "TEXT")
    private String adminNote;

    @Column(name = "letter_path", length = 255)
    private String letterPath;

    // Enum
    public enum SuspensionStatus {
        PENDING, APPROVED, REJECTED
    }

    // Constructors
    public SuspensionRequest() {}

    public SuspensionRequest(Trainee trainee, Course course, String reason) {
        this.trainee = trainee;
        this.course = course;
        this.reason = reason;
        this.submittedAt = LocalDateTime.now();
    }

    // Getters and Setters
    public int getRequestId() { return requestId; }
    public void setRequestId(int requestId) { this.requestId = requestId; }

    public Trainee getTrainee() { return trainee; }
    public void setTrainee(Trainee trainee) { this.trainee = trainee; }

    public Course getCourse() { return course; }
    public void setCourse(Course course) { this.course = course; }

    public String getReason() { return reason; }
    public void setReason(String reason) { this.reason = reason; }

    public SuspensionStatus getStatus() { return status; }
    public void setStatus(SuspensionStatus status) { this.status = status; }

    public LocalDateTime getSubmittedAt() { return submittedAt; }
    public void setSubmittedAt(LocalDateTime submittedAt) { this.submittedAt = submittedAt; }

    public LocalDateTime getReviewedAt() { return reviewedAt; }
    public void setReviewedAt(LocalDateTime reviewedAt) { this.reviewedAt = reviewedAt; }

    public String getAdminNote() { return adminNote; }
    public void setAdminNote(String adminNote) { this.adminNote = adminNote; }

    public String getLetterPath() { return letterPath; }
    public void setLetterPath(String letterPath) { this.letterPath = letterPath; }

    @Override
    public String toString() {
        return "SuspensionRequest{requestId=" + requestId +
               ", trainee='" + trainee.getFirstName() +
               "', status=" + status + "}";
    }
}
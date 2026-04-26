package com.tms.model;

import jakarta.persistence.*;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Entity
@Table(name = "enrollments")
public class Enrollment {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "enrollment_id")
    private int enrollmentId;

    @ManyToOne
    @JoinColumn(name = "trainee_id", nullable = false)
    private Trainee trainee;

    @ManyToOne
    @JoinColumn(name = "course_id", nullable = false)
    private Course course;

    @Column(name = "enrolled_at")
    private LocalDateTime enrolledAt;

    @Column(name = "completion_granted")
    private boolean completionGranted = false;

    @Column(name = "completion_date")
    private LocalDate completionDate;

    // Constructors
    public Enrollment() {}

    public Enrollment(Trainee trainee, Course course) {
        this.trainee = trainee;
        this.course = course;
        this.enrolledAt = LocalDateTime.now();
    }

    // Getters and Setters
    public int getEnrollmentId() { return enrollmentId; }
    public void setEnrollmentId(int enrollmentId) { this.enrollmentId = enrollmentId; }

    public Trainee getTrainee() { return trainee; }
    public void setTrainee(Trainee trainee) { this.trainee = trainee; }

    public Course getCourse() { return course; }
    public void setCourse(Course course) { this.course = course; }

    public LocalDateTime getEnrolledAt() { return enrolledAt; }
    public void setEnrolledAt(LocalDateTime enrolledAt) { this.enrolledAt = enrolledAt; }

    public boolean isCompletionGranted() { return completionGranted; }
    public void setCompletionGranted(boolean completionGranted) { this.completionGranted = completionGranted; }

    public LocalDate getCompletionDate() { return completionDate; }
    public void setCompletionDate(LocalDate completionDate) { this.completionDate = completionDate; }

    @Override
    public String toString() {
        return "Enrollment{enrollmentId=" + enrollmentId + 
               ", trainee='" + trainee.getFirstName() + 
               "', course='" + course.getCourseName() + "'}";
    }
}

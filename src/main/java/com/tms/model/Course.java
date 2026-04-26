package com.tms.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "courses")
public class Course {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "course_id")
    private int courseId;

    @Column(name = "course_code", nullable = false, unique = true, length = 20)
    private String courseCode;

    @Column(name = "course_name", nullable = false, length = 150)
    private String courseName;

    @Column(name = "course_length_hours", nullable = false)
    private int courseLengthHours;

    @Column(name = "summary", columnDefinition = "TEXT")
    private String summary;

    @Column(name = "fee", nullable = false)
    private double fee;

    @ManyToOne
    @JoinColumn(name = "instructor_id")
    private Instructor instructor;

    @Enumerated(EnumType.STRING)
    @Column(name = "status")
    private CourseStatus status = CourseStatus.NOT_STARTED;

    @Column(name = "created_at")
    private LocalDateTime createdAt;

    // Enum
    public enum CourseStatus {
        NOT_STARTED, ONGOING, COMPLETED
    }

    // Constructors
    public Course() {}

    public Course(String courseCode, String courseName, int courseLengthHours,
                  String summary, double fee) {
        this.courseCode = courseCode;
        this.courseName = courseName;
        this.courseLengthHours = courseLengthHours;
        this.summary = summary;
        this.fee = fee;
        this.createdAt = LocalDateTime.now();
    }

    // Getters and Setters
    public int getCourseId() { return courseId; }
    public void setCourseId(int courseId) { this.courseId = courseId; }

    public String getCourseCode() { return courseCode; }
    public void setCourseCode(String courseCode) { this.courseCode = courseCode; }

    public String getCourseName() { return courseName; }
    public void setCourseName(String courseName) { this.courseName = courseName; }

    public int getCourseLengthHours() { return courseLengthHours; }
    public void setCourseLengthHours(int courseLengthHours) { this.courseLengthHours = courseLengthHours; }

    public String getSummary() { return summary; }
    public void setSummary(String summary) { this.summary = summary; }

    public double getFee() { return fee; }
    public void setFee(double fee) { this.fee = fee; }

    public Instructor getInstructor() { return instructor; }
    public void setInstructor(Instructor instructor) { this.instructor = instructor; }

    public CourseStatus getStatus() { return status; }
    public void setStatus(CourseStatus status) { this.status = status; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

    @Override
    public String toString() {
        return "Course{courseId=" + courseId + ", code='" + courseCode + 
               "', name='" + courseName + "'}";
    }
}

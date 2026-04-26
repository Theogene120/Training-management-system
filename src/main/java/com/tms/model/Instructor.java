package com.tms.model;

import jakarta.persistence.*;

@Entity
@Table(name = "instructors")
public class Instructor {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "instructor_id")
    private int instructorId;

    @OneToOne
    @JoinColumn(name = "user_id", nullable = false, unique = true)
    private User user;

    @Column(name = "first_name", nullable = false, length = 50)
    private String firstName;

    @Column(name = "last_name", nullable = false, length = 50)
    private String lastName;

    @Column(name = "field_of_interest", nullable = false, length = 100)
    private String fieldOfInterest;

    @Column(name = "residence_country", nullable = false, length = 50)
    private String residenceCountry;

    @Column(name = "photograph", length = 255)
    private String photograph;

    @Column(name = "biography", columnDefinition = "TEXT")
    private String biography;

    // Constructors
    public Instructor() {}

    public Instructor(User user, String firstName, String lastName,
                      String fieldOfInterest, String residenceCountry) {
        this.user = user;
        this.firstName = firstName;
        this.lastName = lastName;
        this.fieldOfInterest = fieldOfInterest;
        this.residenceCountry = residenceCountry;
    }

    // Getters and Setters
    public int getInstructorId() { return instructorId; }
    public void setInstructorId(int instructorId) { this.instructorId = instructorId; }

    public User getUser() { return user; }
    public void setUser(User user) { this.user = user; }

    public String getFirstName() { return firstName; }
    public void setFirstName(String firstName) { this.firstName = firstName; }

    public String getLastName() { return lastName; }
    public void setLastName(String lastName) { this.lastName = lastName; }

    public String getFieldOfInterest() { return fieldOfInterest; }
    public void setFieldOfInterest(String fieldOfInterest) { this.fieldOfInterest = fieldOfInterest; }

    public String getResidenceCountry() { return residenceCountry; }
    public void setResidenceCountry(String residenceCountry) { this.residenceCountry = residenceCountry; }

    public String getPhotograph() { return photograph; }
    public void setPhotograph(String photograph) { this.photograph = photograph; }

    public String getBiography() { return biography; }
    public void setBiography(String biography) { this.biography = biography; }

    @Override
    public String toString() {
        return "Instructor{instructorId=" + instructorId + ", name='" + firstName + " " + lastName + "'}";
    }
}

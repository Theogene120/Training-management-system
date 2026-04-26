package com.tms.model;

import jakarta.persistence.*;

@Entity
@Table(name = "trainees")
public class Trainee {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "trainee_id")
    private int traineeId;

    @OneToOne
    @JoinColumn(name = "user_id", nullable = false, unique = true)
    private User user;

    @Column(name = "first_name", nullable = false, length = 50)
    private String firstName;

    @Column(name = "last_name", nullable = false, length = 50)
    private String lastName;

    @Column(name = "birth_date", nullable = false)
    private java.time.LocalDate birthDate;

    @Column(name = "birth_location", nullable = false, length = 100)
    private String birthLocation;

    @Column(name = "birth_country", nullable = false, length = 50)
    private String birthCountry;

    @Column(name = "birth_city", nullable = false, length = 50)
    private String birthCity;

    @Column(name = "residence_country", nullable = false, length = 50)
    private String residenceCountry;

    @Column(name = "residence_city", nullable = false, length = 50)
    private String residenceCity;

    @Column(name = "passport_or_id", nullable = false, unique = true, length = 50)
    private String passportOrId;

    @Enumerated(EnumType.STRING)
    @Column(name = "id_type", nullable = false)
    private IdType idType;

    @Enumerated(EnumType.STRING)
    @Column(name = "education_level", nullable = false)
    private EducationLevel educationLevel;

    @Enumerated(EnumType.STRING)
    @Column(name = "attendance_mode", nullable = false)
    private AttendanceMode attendanceMode;

    @Column(name = "photograph", length = 255)
    private String photograph;

    @Enumerated(EnumType.STRING)
    @Column(name = "status")
    private TraineeStatus status = TraineeStatus.ONGOING;

    // Enums
    public enum IdType {
        PASSPORT, NATIONAL_ID
    }

    public enum EducationLevel {
        HIGH_SCHOOL, ASSOCIATE, BACHELOR, MASTER, DOCTORATE, OTHER
    }

    public enum AttendanceMode {
        ONLINE, FACE_TO_FACE, BLENDED
    }

    public enum TraineeStatus {
        ONGOING, COMPLETED, SUSPENDED, ABANDONED
    }

    // Constructors
    public Trainee() {}

    // Getters and Setters
    public int getTraineeId() { return traineeId; }
    public void setTraineeId(int traineeId) { this.traineeId = traineeId; }

    public User getUser() { return user; }
    public void setUser(User user) { this.user = user; }

    public String getFirstName() { return firstName; }
    public void setFirstName(String firstName) { this.firstName = firstName; }

    public String getLastName() { return lastName; }
    public void setLastName(String lastName) { this.lastName = lastName; }

    public java.time.LocalDate getBirthDate() { return birthDate; }
    public void setBirthDate(java.time.LocalDate birthDate) { this.birthDate = birthDate; }

    public String getBirthLocation() { return birthLocation; }
    public void setBirthLocation(String birthLocation) { this.birthLocation = birthLocation; }

    public String getBirthCountry() { return birthCountry; }
    public void setBirthCountry(String birthCountry) { this.birthCountry = birthCountry; }

    public String getBirthCity() { return birthCity; }
    public void setBirthCity(String birthCity) { this.birthCity = birthCity; }

    public String getResidenceCountry() { return residenceCountry; }
    public void setResidenceCountry(String residenceCountry) { this.residenceCountry = residenceCountry; }

    public String getResidenceCity() { return residenceCity; }
    public void setResidenceCity(String residenceCity) { this.residenceCity = residenceCity; }

    public String getPassportOrId() { return passportOrId; }
    public void setPassportOrId(String passportOrId) { this.passportOrId = passportOrId; }

    public IdType getIdType() { return idType; }
    public void setIdType(IdType idType) { this.idType = idType; }

    public EducationLevel getEducationLevel() { return educationLevel; }
    public void setEducationLevel(EducationLevel educationLevel) { this.educationLevel = educationLevel; }

    public AttendanceMode getAttendanceMode() { return attendanceMode; }
    public void setAttendanceMode(AttendanceMode attendanceMode) { this.attendanceMode = attendanceMode; }

    public String getPhotograph() { return photograph; }
    public void setPhotograph(String photograph) { this.photograph = photograph; }

    public TraineeStatus getStatus() { return status; }
    public void setStatus(TraineeStatus status) { this.status = status; }

    @Override
    public String toString() {
        return "Trainee{traineeId=" + traineeId + ", name='" + firstName + " " + lastName + "'}";
    }
}

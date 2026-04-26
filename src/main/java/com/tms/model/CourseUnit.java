package com.tms.model;

import jakarta.persistence.*;
import java.util.List;

@Entity
@Table(name = "course_units")
public class CourseUnit {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "unit_id")
    private int unitId;

    @ManyToOne
    @JoinColumn(name = "course_id", nullable = false)
    private Course course;

    @Column(name = "unit_number", nullable = false)
    private int unitNumber;

    @Column(name = "unit_title", nullable = false, length = 150)
    private String unitTitle;

    @Column(name = "unit_description", columnDefinition = "TEXT")
    private String unitDescription;

    @OneToMany(mappedBy = "unit", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    @OrderBy("uploadedAt ASC")
    private List<Material> materials;

    // Constructors
    public CourseUnit() {}

    public CourseUnit(Course course, int unitNumber, String unitTitle, String unitDescription) {
        this.course = course;
        this.unitNumber = unitNumber;
        this.unitTitle = unitTitle;
        this.unitDescription = unitDescription;
    }

    // Getters and Setters
    public int getUnitId() { return unitId; }
    public void setUnitId(int unitId) { this.unitId = unitId; }

    public Course getCourse() { return course; }
    public void setCourse(Course course) { this.course = course; }

    public int getUnitNumber() { return unitNumber; }
    public void setUnitNumber(int unitNumber) { this.unitNumber = unitNumber; }

    public String getUnitTitle() { return unitTitle; }
    public void setUnitTitle(String unitTitle) { this.unitTitle = unitTitle; }

    public String getUnitDescription() { return unitDescription; }
    public void setUnitDescription(String unitDescription) { this.unitDescription = unitDescription; }

    public List<Material> getMaterials() { return materials; }
    public void setMaterials(List<Material> materials) { this.materials = materials; }

    @Override
    public String toString() {
        return "CourseUnit{unitId=" + unitId + ", unitNumber=" + unitNumber + 
               ", title='" + unitTitle + "'}";
    }
}

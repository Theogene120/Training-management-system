package com.tms.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "materials")
public class Material {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "material_id")
    private int materialId;

    @ManyToOne
    @JoinColumn(name = "unit_id", nullable = false)
    private CourseUnit unit;

    @Column(name = "title", nullable = false, length = 150)
    private String title;

    @Column(name = "file_path", nullable = false, length = 255)
    private String filePath;

    @Column(name = "file_type", length = 50)
    private String fileType;

    @Column(name = "uploaded_at")
    private LocalDateTime uploadedAt;

    // Constructors
    public Material() {}

    public Material(CourseUnit unit, String title, String filePath, String fileType) {
        this.unit = unit;
        this.title = title;
        this.filePath = filePath;
        this.fileType = fileType;
        this.uploadedAt = LocalDateTime.now();
    }

    // Getters and Setters
    public int getMaterialId() { return materialId; }
    public void setMaterialId(int materialId) { this.materialId = materialId; }

    public CourseUnit getUnit() { return unit; }
    public void setUnit(CourseUnit unit) { this.unit = unit; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getFilePath() { return filePath; }
    public void setFilePath(String filePath) { this.filePath = filePath; }

    public String getFileType() { return fileType; }
    public void setFileType(String fileType) { this.fileType = fileType; }

    public LocalDateTime getUploadedAt() { return uploadedAt; }
    public void setUploadedAt(LocalDateTime uploadedAt) { this.uploadedAt = uploadedAt; }

    @Override
    public String toString() {
        return "Material{materialId=" + materialId + ", title='" + title + 
               "', fileType='" + fileType + "'}";
    }
}
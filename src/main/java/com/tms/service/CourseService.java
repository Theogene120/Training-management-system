package com.tms.service;

import com.tms.dao.CourseDAO;
import com.tms.dao.CourseUnitDAO;
import com.tms.dao.MaterialDAO;
import com.tms.model.Course;
import com.tms.model.Course.CourseStatus;
import com.tms.model.CourseUnit;
import com.tms.model.Instructor;
import com.tms.model.Material;
import java.util.List;

public class CourseService {

    private final CourseDAO courseDAO = new CourseDAO();
    private final CourseUnitDAO courseUnitDAO = new CourseUnitDAO();
    private final MaterialDAO materialDAO = new MaterialDAO();

    // Create a new course
    public boolean createCourse(Course course) {
        try {
            if (courseDAO.findByCourseCode(course.getCourseCode()) != null) {
                System.out.println("❌ Course code already exists");
                return false;
            }
            courseDAO.save(course);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error creating course: " + e.getMessage());
            return false;
        }
    }

    // Update a course
    public boolean updateCourse(Course course) {
        try {
            courseDAO.update(course);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error updating course: " + e.getMessage());
            return false;
        }
    }

    // Delete a course
    public boolean deleteCourse(int courseId) {
        try {
            courseDAO.delete(courseId);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error deleting course: " + e.getMessage());
            return false;
        }
    }

    // Get course by ID
    public Course getCourseById(int courseId) {
        return courseDAO.findById(courseId);
    }

    // Get all courses
    public List<Course> getAllCourses() {
        return courseDAO.findAll();
    }

    // Get courses by status
    public List<Course> getCoursesByStatus(CourseStatus status) {
        return courseDAO.findByStatus(status);
    }

    // Get courses by instructor
    public List<Course> getCoursesByInstructor(Instructor instructor) {
        return courseDAO.findByInstructor(instructor);
    }

    // Assign instructor to course
    public boolean assignInstructor(int courseId, Instructor instructor) {
        try {
            courseDAO.assignInstructor(courseId, instructor);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error assigning instructor: " + e.getMessage());
            return false;
        }
    }

    // Update course status
    public boolean updateCourseStatus(int courseId, CourseStatus status) {
        try {
            courseDAO.updateStatus(courseId, status);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error updating course status: " + e.getMessage());
            return false;
        }
    }

    // Search courses by name
    public List<Course> searchCourses(String keyword) {
        return courseDAO.searchByName(keyword);
    }

    // Add a unit to a course
    public boolean addUnit(CourseUnit unit) {
        try {
            courseUnitDAO.save(unit);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error adding unit: " + e.getMessage());
            return false;
        }
    }

    // Update a unit
    public boolean updateUnit(CourseUnit unit) {
        try {
            courseUnitDAO.update(unit);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error updating unit: " + e.getMessage());
            return false;
        }
    }

    // Delete a unit
    public boolean deleteUnit(int unitId) {
        try {
            courseUnitDAO.delete(unitId);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error deleting unit: " + e.getMessage());
            return false;
        }
    }

    // Get all units for a course
    public List<CourseUnit> getUnitsByCourse(Course course) {
        return courseUnitDAO.findByCourse(course);
    }

    // Get unit by ID
    public CourseUnit getUnitById(int unitId) {
        return courseUnitDAO.findById(unitId);
    }

    // Upload material to a unit
    public boolean uploadMaterial(Material material) {
        try {
            materialDAO.save(material);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error uploading material: " + e.getMessage());
            return false;
        }
    }

    // Delete material
    public boolean deleteMaterial(int materialId) {
        try {
            materialDAO.delete(materialId);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error deleting material: " + e.getMessage());
            return false;
        }
    }

    // Get materials by unit
    public List<Material> getMaterialsByUnit(CourseUnit unit) {
        return materialDAO.findByUnit(unit);
    }

    // Count all courses
    public long countAllCourses() {
        return courseDAO.countAll();
    }

    // Count courses by status
    public long countCoursesByStatus(CourseStatus status) {
        return courseDAO.countByStatus(status);
    }
}
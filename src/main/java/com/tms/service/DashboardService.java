package com.tms.service;

import com.tms.dao.CourseDAO;
import com.tms.dao.TraineeDAO;
import com.tms.dao.InstructorDAO;
import com.tms.dao.CertificateDAO;
import com.tms.dao.PaymentDAO;
import com.tms.dao.SuspensionRequestDAO;
import com.tms.model.Course.CourseStatus;
import com.tms.model.Trainee.TraineeStatus;
import java.util.HashMap;
import java.util.Map;

public class DashboardService {

    private final TraineeDAO traineeDAO = new TraineeDAO();
    private final InstructorDAO instructorDAO = new InstructorDAO();
    private final CourseDAO courseDAO = new CourseDAO();
    private final CertificateDAO certificateDAO = new CertificateDAO();
    private final PaymentDAO paymentDAO = new PaymentDAO();
    private final SuspensionRequestDAO suspensionRequestDAO = new SuspensionRequestDAO();

    // Get all admin dashboard statistics in one call
    public Map<String, Object> getAdminStats() {
        Map<String, Object> stats = new HashMap<>();

        // Trainee stats
        stats.put("totalTrainees", traineeDAO.countAll());
        stats.put("ongoingTrainees",
            traineeDAO.countByStatus(TraineeStatus.ONGOING));
        stats.put("completedTrainees",
            traineeDAO.countByStatus(TraineeStatus.COMPLETED));
        stats.put("suspendedTrainees",
            traineeDAO.countByStatus(TraineeStatus.SUSPENDED));
        stats.put("abandonedTrainees",
            traineeDAO.countByStatus(TraineeStatus.ABANDONED));

        // Course stats
        stats.put("totalCourses", courseDAO.countAll());
        stats.put("notStartedCourses",
            courseDAO.countByStatus(CourseStatus.NOT_STARTED));
        stats.put("ongoingCourses",
            courseDAO.countByStatus(CourseStatus.ONGOING));
        stats.put("completedCourses",
            courseDAO.countByStatus(CourseStatus.COMPLETED));

        // Instructor stats
        stats.put("totalInstructors", instructorDAO.countAll());

        // Certificate stats
        stats.put("totalCertificates", certificateDAO.countAll());

        // Financial stats
        stats.put("totalRevenue", paymentDAO.getTotalRevenue());

        // Pending suspension requests
        stats.put("pendingSuspensions", suspensionRequestDAO.countPending());

        return stats;
    }

    // Get trainee dashboard stats
    public Map<String, Object> getTraineeStats(
            com.tms.model.Trainee trainee) {
        Map<String, Object> stats = new HashMap<>();
        stats.put("traineeStatus", trainee.getStatus());
        stats.put("certificates",
            new CertificateDAO().findByTrainee(trainee).size());
        return stats;
    }
}
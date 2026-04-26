package com.tms.service;

import com.tms.dao.SuspensionRequestDAO;
import com.tms.dao.TraineeDAO;
import com.tms.model.Course;
import com.tms.model.SuspensionRequest;
import com.tms.model.SuspensionRequest.SuspensionStatus;
import com.tms.model.Trainee;
import com.tms.model.Trainee.TraineeStatus;
import com.tms.util.PdfUtil;
import java.util.List;

public class SuspensionService {

    private final SuspensionRequestDAO suspensionRequestDAO = new SuspensionRequestDAO();
    private final TraineeDAO traineeDAO = new TraineeDAO();

    // Submit a suspension request
    public boolean submitRequest(Trainee trainee, Course course, String reason) {
        try {
            SuspensionRequest request = new SuspensionRequest(trainee, course, reason);
            suspensionRequestDAO.save(request);
            System.out.println("✅ Suspension request submitted for: " +
                trainee.getFirstName());
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error submitting suspension request: " +
                e.getMessage());
            return false;
        }
    }

    // Approve a suspension request
    public boolean approveRequest(int requestId, String adminNote,
                                  String uploadDir) {
        try {
            SuspensionRequest request = suspensionRequestDAO.findById(requestId);
            if (request == null) return false;
            // Generate suspension letter PDF
            String letterPath = PdfUtil.generateSuspensionLetter(request, uploadDir);
            // Update request status
            suspensionRequestDAO.approveRequest(requestId, adminNote, letterPath);
            // Update trainee status to SUSPENDED
            traineeDAO.updateStatus(
                request.getTrainee().getTraineeId(), TraineeStatus.SUSPENDED);
            System.out.println("✅ Suspension request approved for: " +
                request.getTrainee().getFirstName());
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error approving suspension: " + e.getMessage());
            return false;
        }
    }

    // Reject a suspension request
    public boolean rejectRequest(int requestId, String adminNote) {
        try {
            suspensionRequestDAO.rejectRequest(requestId, adminNote);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error rejecting suspension: " + e.getMessage());
            return false;
        }
    }

    // Get all suspension requests
    public List<SuspensionRequest> getAllRequests() {
        return suspensionRequestDAO.findAll();
    }

    // Get pending requests
    public List<SuspensionRequest> getPendingRequests() {
        return suspensionRequestDAO.findByStatus(SuspensionStatus.PENDING);
    }

    // Get requests by trainee
    public List<SuspensionRequest> getRequestsByTrainee(Trainee trainee) {
        return suspensionRequestDAO.findByTrainee(trainee);
    }

    // Get request by ID
    public SuspensionRequest getRequestById(int requestId) {
        return suspensionRequestDAO.findById(requestId);
    }

    // Count pending requests
    public long countPendingRequests() {
        return suspensionRequestDAO.countPending();
    }
}

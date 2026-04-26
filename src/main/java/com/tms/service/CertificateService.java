package com.tms.service;

import com.tms.dao.CertificateDAO;
import com.tms.dao.EnrollmentDAO;
import com.tms.dao.TraineeDAO;
import com.tms.model.Certificate;
import com.tms.model.Course;
import com.tms.model.Enrollment;
import com.tms.model.Trainee;
import com.tms.model.Trainee.TraineeStatus;
import com.tms.util.PdfUtil;
import java.time.LocalDate;
import java.util.List;

public class CertificateService {

    private final CertificateDAO certificateDAO = new CertificateDAO();
    private final EnrollmentDAO enrollmentDAO = new EnrollmentDAO();
    private final TraineeDAO traineeDAO = new TraineeDAO();

    // Generate and issue a certificate
    public boolean issueCertificate(Enrollment enrollment, String uploadDir) {
        try {
            // Check if already issued
            if (certificateDAO.existsForEnrollment(enrollment)) {
                System.out.println("❌ Certificate already issued for this enrollment");
                return false;
            }
            // Check if completion was granted
            if (!enrollment.isCompletionGranted()) {
                System.out.println("❌ Completion not granted yet");
                return false;
            }
            // Create certificate record
            Certificate certificate = new Certificate(enrollment, LocalDate.now());
            certificateDAO.save(certificate);
            // Generate PDF
            String filePath = PdfUtil.generateCertificate(certificate, uploadDir);
            certificateDAO.updateFilePath(certificate.getCertificateId(), filePath);
            // Update trainee status to COMPLETED
            traineeDAO.updateStatus(
                enrollment.getTrainee().getTraineeId(), TraineeStatus.COMPLETED);
            System.out.println("✅ Certificate issued for: " +
                enrollment.getTrainee().getFirstName());
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error issuing certificate: " + e.getMessage());
            return false;
        }
    }

    // Get certificate by enrollment
    public Certificate getCertificateByEnrollment(Enrollment enrollment) {
        return certificateDAO.findByEnrollment(enrollment);
    }

    // Get all certificates for a trainee
    public List<Certificate> getCertificatesByTrainee(Trainee trainee) {
        return certificateDAO.findByTrainee(trainee);
    }

    // Get all certificates
    public List<Certificate> getAllCertificates() {
        return certificateDAO.findAll();
    }

    // Check if certificate exists for enrollment
    public boolean certificateExists(Enrollment enrollment) {
        return certificateDAO.existsForEnrollment(enrollment);
    }

    // Count all certificates issued
    public long countAllCertificates() {
        return certificateDAO.countAll();
    }
}
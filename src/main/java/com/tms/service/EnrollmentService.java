package com.tms.service;

import com.tms.dao.EnrollmentDAO;
import com.tms.dao.PaymentDAO;
import com.tms.model.Course;
import com.tms.model.Enrollment;
import com.tms.model.Payment;
import com.tms.model.Payment.PaymentStatus;
import com.tms.model.Trainee;
import java.util.List;

public class EnrollmentService {

    private final EnrollmentDAO enrollmentDAO = new EnrollmentDAO();
    private final PaymentDAO paymentDAO = new PaymentDAO();

    // Enroll a trainee in a course
    public boolean enrollTrainee(Trainee trainee, Course course) {
        try {
            if (enrollmentDAO.isEnrolled(trainee, course)) {
                System.out.println("❌ Trainee already enrolled in this course");
                return false;
            }
            Enrollment enrollment = new Enrollment(trainee, course);
            enrollmentDAO.save(enrollment);
            // Create a pending payment record
            Payment payment = new Payment(enrollment, course.getFee(),
                "TXN-" + System.currentTimeMillis());
            paymentDAO.save(payment);
            System.out.println("✅ Trainee enrolled: " + trainee.getFirstName());
            return true;
        } catch (Exception e) {
            System.err.println("❌ Enrollment error: " + e.getMessage());
            return false;
        }
    }

    // Process payment for an enrollment
    public boolean processPayment(int enrollmentId, String transactionRef) {
        try {
            Enrollment enrollment = enrollmentDAO.findById(enrollmentId);
            if (enrollment == null) return false;
            Payment payment = paymentDAO.findByEnrollment(enrollment);
            if (payment == null) return false;
            payment.setPaymentStatus(PaymentStatus.PAID);
            payment.setTransactionRef(transactionRef);
            paymentDAO.update(payment);
            System.out.println("✅ Payment processed for enrollment: " + enrollmentId);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Payment error: " + e.getMessage());
            return false;
        }
    }

    // Check if trainee has access to course materials
    public boolean hasAccessToMaterials(Trainee trainee, Course course) {
        if (!enrollmentDAO.isEnrolled(trainee, course)) return false;
        return enrollmentDAO.hasPaid(trainee, course);
    }

    // Get all enrollments for a trainee
    public List<Enrollment> getEnrollmentsByTrainee(Trainee trainee) {
        return enrollmentDAO.findByTrainee(trainee);
    }

    // Get all enrollments for a course
    public List<Enrollment> getEnrollmentsByCourse(Course course) {
        return enrollmentDAO.findByCourse(course);
    }

    // Get enrollment by trainee and course
    public Enrollment getEnrollment(Trainee trainee, Course course) {
        return enrollmentDAO.findByTraineeAndCourse(trainee, course);
    }

    // Grant completion to a trainee
    public boolean grantCompletion(int enrollmentId) {
        try {
            enrollmentDAO.grantCompletion(enrollmentId);
            return true;
        } catch (Exception e) {
            System.err.println("❌ Error granting completion: " + e.getMessage());
            return false;
        }
    }

    // Check if trainee has completed a course
    public boolean hasCompleted(Trainee trainee, Course course) {
        Enrollment enrollment = enrollmentDAO.findByTraineeAndCourse(trainee, course);
        return enrollment != null && enrollment.isCompletionGranted();
    }

    // Get payment for an enrollment
    public Payment getPayment(Enrollment enrollment) {
        return paymentDAO.findByEnrollment(enrollment);
    }

    // Get total revenue
    public double getTotalRevenue() {
        return paymentDAO.getTotalRevenue();
    }

    // Count enrollments for a course
    public long countEnrollments(Course course) {
        return enrollmentDAO.countByCourse(course);
    }
}
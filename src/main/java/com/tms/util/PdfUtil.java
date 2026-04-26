package com.tms.util;

import com.itextpdf.kernel.colors.ColorConstants;
import com.itextpdf.kernel.font.PdfFont;
import com.itextpdf.kernel.font.PdfFontFactory;
import com.itextpdf.kernel.pdf.PdfDocument;
import com.itextpdf.kernel.pdf.PdfWriter;
import com.itextpdf.layout.Document;
import com.itextpdf.layout.element.Paragraph;
import com.itextpdf.layout.element.Text;
import com.itextpdf.layout.properties.TextAlignment;
import com.tms.model.Certificate;
import com.tms.model.SuspensionRequest;
import java.io.File;
import java.time.format.DateTimeFormatter;

public class PdfUtil {

    private static final DateTimeFormatter DATE_FORMAT =
        DateTimeFormatter.ofPattern("dd MMMM yyyy");

    // Generate suspension letter PDF
    public static String generateSuspensionLetter(SuspensionRequest request,
                                                   String uploadDir) {
        String fileName = "suspension_" + request.getRequestId() + "_" +
            request.getTrainee().getTraineeId() + ".pdf";
        String filePath = uploadDir + File.separator + "letters" +
            File.separator + fileName;

        try {
            // Create directories if they don't exist
            new File(uploadDir + File.separator + "letters").mkdirs();

            PdfWriter writer = new PdfWriter(filePath);
            PdfDocument pdfDoc = new PdfDocument(writer);
            Document document = new Document(pdfDoc);

            // Title
            document.add(new Paragraph("TRAINING MANAGEMENT SYSTEM")
                .setTextAlignment(TextAlignment.CENTER)
                .setFontSize(18)
                .setFontColor(ColorConstants.DARK_GRAY)
                .setBold());

            document.add(new Paragraph("COURSE SUSPENSION LETTER")
                .setTextAlignment(TextAlignment.CENTER)
                .setFontSize(14)
                .setBold());

            document.add(new Paragraph("\n"));

            // Date
            document.add(new Paragraph("Date: " +
                request.getReviewedAt().format(DATE_FORMAT))
                .setTextAlignment(TextAlignment.RIGHT));

            document.add(new Paragraph("\n"));

            // Trainee info
            document.add(new Paragraph("Dear " +
                request.getTrainee().getFirstName() + " " +
                request.getTrainee().getLastName() + ",")
                .setFontSize(12));

            document.add(new Paragraph("\n"));

            // Body
            document.add(new Paragraph(
                "This letter is to formally confirm that your request for " +
                "suspension from the course \"" +
                request.getCourse().getCourseName() +
                "\" has been reviewed and approved by the Administration.")
                .setFontSize(11));

            document.add(new Paragraph("\n"));

            document.add(new Paragraph("Reason for Suspension:")
                .setBold().setFontSize(11));

            document.add(new Paragraph(request.getReason())
                .setFontSize(11));

            document.add(new Paragraph("\n"));

            // Admin note
            if (request.getAdminNote() != null &&
                !request.getAdminNote().isEmpty()) {
                document.add(new Paragraph("Administrator Note:")
                    .setBold().setFontSize(11));
                document.add(new Paragraph(request.getAdminNote())
                    .setFontSize(11));
                document.add(new Paragraph("\n"));
            }

            document.add(new Paragraph(
                "Your suspension is effective immediately. Please contact " +
                "the administration for reinstatement procedures.")
                .setFontSize(11));

            document.add(new Paragraph("\n\n"));

            // Signature
            document.add(new Paragraph("Authorized by:")
                .setFontSize(11));
            document.add(new Paragraph("TMS Administration")
                .setBold().setFontSize(11));
            document.add(new Paragraph("Training Management System")
                .setFontSize(10)
                .setFontColor(ColorConstants.GRAY));

            document.close();
            System.out.println("✅ Suspension letter generated: " + filePath);
            return filePath;

        } catch (Exception e) {
            System.err.println("❌ Error generating suspension letter: " +
                e.getMessage());
            return null;
        }
    }

    // Generate certificate PDF
    public static String generateCertificate(Certificate certificate,
                                              String uploadDir) {
        String fileName = "certificate_" + certificate.getCertificateId() + "_" +
            certificate.getEnrollment().getTrainee().getTraineeId() + ".pdf";
        String filePath = uploadDir + File.separator + "certificates" +
            File.separator + fileName;

        try {
            // Create directories if they don't exist
            new File(uploadDir + File.separator + "certificates").mkdirs();

            PdfWriter writer = new PdfWriter(filePath);
            PdfDocument pdfDoc = new PdfDocument(writer);
            Document document = new Document(pdfDoc);

            String traineeName =
                certificate.getEnrollment().getTrainee().getFirstName() + " " +
                certificate.getEnrollment().getTrainee().getLastName();
            String courseName =
                certificate.getEnrollment().getCourse().getCourseName();
            String courseSummary =
                certificate.getEnrollment().getCourse().getSummary();

            // Header
            document.add(new Paragraph("TRAINING MANAGEMENT SYSTEM")
                .setTextAlignment(TextAlignment.CENTER)
                .setFontSize(20)
                .setFontColor(ColorConstants.DARK_GRAY)
                .setBold());

            document.add(new Paragraph("CERTIFICATE OF COMPLETION")
                .setTextAlignment(TextAlignment.CENTER)
                .setFontSize(16)
                .setBold());

            document.add(new Paragraph("\n\n"));

            // Body
            document.add(new Paragraph("This is to certify that")
                .setTextAlignment(TextAlignment.CENTER)
                .setFontSize(12));

            document.add(new Paragraph(traineeName)
                .setTextAlignment(TextAlignment.CENTER)
                .setFontSize(18)
                .setBold()
                .setFontColor(ColorConstants.DARK_GRAY));

            document.add(new Paragraph(
                "has successfully completed the course")
                .setTextAlignment(TextAlignment.CENTER)
                .setFontSize(12));

            document.add(new Paragraph(courseName)
                .setTextAlignment(TextAlignment.CENTER)
                .setFontSize(16)
                .setBold());

            document.add(new Paragraph("\n"));

            // Course summary (3 lines)
            if (courseSummary != null && !courseSummary.isEmpty()) {
                String shortSummary = courseSummary.length() > 300
                    ? courseSummary.substring(0, 300) + "..."
                    : courseSummary;
                document.add(new Paragraph(shortSummary)
                    .setTextAlignment(TextAlignment.CENTER)
                    .setFontSize(10)
                    .setFontColor(ColorConstants.GRAY));
            }

            document.add(new Paragraph("\n\n"));

            // Issue date
            document.add(new Paragraph("Date of Issue: " +
                certificate.getIssueDate().format(DATE_FORMAT))
                .setTextAlignment(TextAlignment.CENTER)
                .setFontSize(11));

            document.add(new Paragraph("\n\n\n"));

            // Instructor signature and stamp
            document.add(new Paragraph("_______________________")
                .setTextAlignment(TextAlignment.CENTER));
            document.add(new Paragraph("Instructor Signature")
                .setTextAlignment(TextAlignment.CENTER)
                .setFontSize(10)
                .setFontColor(ColorConstants.GRAY));

            document.add(new Paragraph("\n"));

            document.add(new Paragraph("[COMPANY STAMP]")
                .setTextAlignment(TextAlignment.CENTER)
                .setFontSize(10)
                .setFontColor(ColorConstants.LIGHT_GRAY));

            document.close();
            System.out.println("✅ Certificate generated: " + filePath);
            return filePath;

        } catch (Exception e) {
            System.err.println("❌ Error generating certificate: " + e.getMessage());
            return null;
        }
    }
}
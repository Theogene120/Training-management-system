package com.tms.service;

import com.tms.dao.UserDAO;
import com.tms.dao.TraineeDAO;
import com.tms.dao.InstructorDAO;
import com.tms.model.User;
import com.tms.model.Trainee;
import com.tms.model.Instructor;
import org.mindrot.jbcrypt.BCrypt;

public class AuthService {

    private final UserDAO userDAO = new UserDAO();
    private final TraineeDAO traineeDAO = new TraineeDAO();
    private final InstructorDAO instructorDAO = new InstructorDAO();

    // Hash a password
    public String hashPassword(String plainPassword) {
        return BCrypt.hashpw(plainPassword, BCrypt.gensalt());
    }

    // Verify a password against its hash
    public boolean verifyPassword(String plainPassword, String hashedPassword) {
        return BCrypt.checkpw(plainPassword, hashedPassword);
    }

    // Login - returns user if credentials are valid
    public User login(String email, String password) {
        User user = userDAO.findByEmail(email);
        if (user == null) {
            System.out.println("❌ Login failed: email not found - " + email);
            return null;
        }
        if (!verifyPassword(password, user.getPassword())) {
            System.out.println("❌ Login failed: wrong password for - " + email);
            return null;
        }
        if (!user.isActive()) {
            System.out.println("❌ Login failed: account inactive - " + email);
            return null;
        }
        System.out.println("✅ Login successful: " + email);
        return user;
    }

    // Register a new trainee
    public boolean registerTrainee(User user, Trainee trainee) {
        try {
            // Check if email already exists
            if (userDAO.emailExists(user.getEmail())) {
                System.out.println("❌ Registration failed: email already exists");
                return false;
            }
            // Check if passport/ID already exists
            if (traineeDAO.passportOrIdExists(trainee.getPassportOrId())) {
                System.out.println("❌ Registration failed: passport/ID already exists");
                return false;
            }
            // Hash password before saving
            user.setPassword(hashPassword(user.getPassword()));
            user.setRole(User.Role.TRAINEE);
            // Save user first
            userDAO.save(user);
            // Link trainee to user and save
            trainee.setUser(user);
            traineeDAO.save(trainee);
            System.out.println("✅ Trainee registered: " + user.getEmail());
            return true;
        } catch (Exception e) {
            System.err.println("❌ Registration error: " + e.getMessage());
            return false;
        }
    }

    // Register a new instructor (done by admin)
    public boolean registerInstructor(User user, Instructor instructor) {
        try {
            if (userDAO.emailExists(user.getEmail())) {
                System.out.println("❌ Registration failed: email already exists");
                return false;
            }
            user.setPassword(hashPassword(user.getPassword()));
            user.setRole(User.Role.INSTRUCTOR);
            userDAO.save(user);
            instructor.setUser(user);
            instructorDAO.save(instructor);
            System.out.println("✅ Instructor registered: " + user.getEmail());
            return true;
        } catch (Exception e) {
            System.err.println("❌ Instructor registration error: " + e.getMessage());
            return false;
        }
    }

    // Change password
    public boolean changePassword(int userId, String oldPassword, String newPassword) {
        try {
            User user = userDAO.findById(userId);
            if (user == null) return false;
            if (!verifyPassword(oldPassword, user.getPassword())) {
                System.out.println("❌ Change password failed: wrong old password");
                return false;
            }
            user.setPassword(hashPassword(newPassword));
            userDAO.update(user);
            System.out.println("✅ Password changed for: " + user.getEmail());
            return true;
        } catch (Exception e) {
            System.err.println("❌ Change password error: " + e.getMessage());
            return false;
        }
    }

    // Deactivate a user account
    public boolean deactivateUser(int userId) {
        try {
            User user = userDAO.findById(userId);
            if (user == null) return false;
            user.setActive(false);
            userDAO.update(user);
            System.out.println("✅ User deactivated: " + user.getEmail());
            return true;
        } catch (Exception e) {
            System.err.println("❌ Deactivation error: " + e.getMessage());
            return false;
        }
    }

    // Reactivate a user account
    public boolean reactivateUser(int userId) {
        try {
            User user = userDAO.findById(userId);
            if (user == null) return false;
            user.setActive(true);
            userDAO.update(user);
            System.out.println("✅ User reactivated: " + user.getEmail());
            return true;
        } catch (Exception e) {
            System.err.println("❌ Reactivation error: " + e.getMessage());
            return false;
        }
    }

    // Get user role
    public User.Role getUserRole(int userId) {
        User user = userDAO.findById(userId);
        return user != null ? user.getRole() : null;
    }
}

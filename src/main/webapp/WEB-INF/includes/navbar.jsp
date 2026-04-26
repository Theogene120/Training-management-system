<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<% 
    String role = (String) session.getAttribute("userRole");
    String contextPath = request.getContextPath();
%>

<!-- Top Navigation Bar -->
<nav class="bg-primary-700 text-white px-6 py-3 flex items-center justify-between shadow-lg fixed top-0 left-0 right-0 z-50">
    
    <!-- Logo -->
    <div class="flex items-center gap-3">
        <div class="bg-white rounded-lg p-1.5">
            <i class="fa-solid fa-graduation-cap text-primary-700 text-xl"></i>
        </div>
        <span class="font-bold text-lg tracking-tight">TMS</span>
        <span class="text-primary-200 text-sm hidden md:block">Training Management System</span>
    </div>

    <!-- Role Badge + User Info -->
    <div class="flex items-center gap-4">
        
        <!-- Notification Bell (Admin only) -->
        <% if ("ADMIN".equals(role)) { %>
        <a href="<%= contextPath %>/admin/suspension/list" 
           class="relative text-white hover:text-primary-200 transition">
            <i class="fa-solid fa-bell text-lg"></i>
        </a>
        <% } %>

        <!-- Role Badge -->
        <span class="hidden md:inline-block text-xs font-semibold px-3 py-1 rounded-full
            <%= "ADMIN".equals(role) ? "bg-red-500" : 
                "INSTRUCTOR".equals(role) ? "bg-green-500" : "bg-blue-500" %>">
            <%= role != null ? role : "GUEST" %>
        </span>

        <!-- User Email -->
        <span class="hidden md:block text-sm text-primary-200">
            ${sessionScope.loggedInUser.email}
        </span>

        <!-- Logout -->
        <a href="<%= contextPath %>/logout" 
           class="flex items-center gap-2 bg-primary-800 hover:bg-primary-900 
                  px-3 py-1.5 rounded-lg text-sm transition">
            <i class="fa-solid fa-right-from-bracket"></i>
            <span class="hidden md:block">Logout</span>
        </a>
    </div>
</nav>

<!-- Sidebar -->
<aside class="bg-primary-800 text-white fixed top-14 left-0 bottom-0 w-56 
              overflow-y-auto z-40 shadow-xl">
    <div class="p-4">

        <!-- Admin Sidebar -->
        <% if ("ADMIN".equals(role)) { %>
        <p class="text-primary-300 text-xs font-semibold uppercase tracking-widest mb-3">
            Admin Panel
        </p>
        <ul class="space-y-1">
            <li>
                <a href="<%= contextPath %>/admin/dashboard" 
                   class="sidebar-link flex items-center gap-3 px-3 py-2.5 rounded-lg text-sm transition">
                    <i class="fa-solid fa-gauge-high w-4"></i> Dashboard
                </a>
            </li>
            <li>
                <a href="<%= contextPath %>/admin/trainees" 
                   class="sidebar-link flex items-center gap-3 px-3 py-2.5 rounded-lg text-sm transition">
                    <i class="fa-solid fa-users w-4"></i> Trainees
                </a>
            </li>
            <li>
                <a href="<%= contextPath %>/admin/instructors" 
                   class="sidebar-link flex items-center gap-3 px-3 py-2.5 rounded-lg text-sm transition">
                    <i class="fa-solid fa-chalkboard-user w-4"></i> Instructors
                </a>
            </li>
            <li>
                <a href="<%= contextPath %>/admin/courses" 
                   class="sidebar-link flex items-center gap-3 px-3 py-2.5 rounded-lg text-sm transition">
                    <i class="fa-solid fa-book-open w-4"></i> Courses
                </a>
            </li>
            <li>
                <a href="<%= contextPath %>/admin/suspension/list" 
                   class="sidebar-link flex items-center gap-3 px-3 py-2.5 rounded-lg text-sm transition">
                    <i class="fa-solid fa-pause-circle w-4"></i> Suspensions
                </a>
            </li>
        </ul>

        <!-- Instructor Sidebar -->
        <% } else if ("INSTRUCTOR".equals(role)) { %>
        <p class="text-primary-300 text-xs font-semibold uppercase tracking-widest mb-3">
            Instructor Panel
        </p>
        <ul class="space-y-1">
            <li>
                <a href="<%= contextPath %>/instructor/dashboard" 
                   class="sidebar-link flex items-center gap-3 px-3 py-2.5 rounded-lg text-sm transition">
                    <i class="fa-solid fa-gauge-high w-4"></i> Dashboard
                </a>
            </li>
            <li>
                <a href="<%= contextPath %>/instructor/courses" 
                   class="sidebar-link flex items-center gap-3 px-3 py-2.5 rounded-lg text-sm transition">
                    <i class="fa-solid fa-book-open w-4"></i> My Courses
                </a>
            </li>
            <li>
                <a href="<%= contextPath %>/instructor/students" 
                   class="sidebar-link flex items-center gap-3 px-3 py-2.5 rounded-lg text-sm transition">
                    <i class="fa-solid fa-users w-4"></i> Students
                </a>
            </li>
            <li>
                <a href="<%= contextPath %>/instructor/assessments" 
                   class="sidebar-link flex items-center gap-3 px-3 py-2.5 rounded-lg text-sm transition">
                    <i class="fa-solid fa-clipboard-check w-4"></i> Assessments
                </a>
            </li>
            <li>
                <a href="<%= contextPath %>/forum" 
                   class="sidebar-link flex items-center gap-3 px-3 py-2.5 rounded-lg text-sm transition">
                    <i class="fa-solid fa-comments w-4"></i> Forum
                </a>
            </li>
        </ul>

        <!-- Trainee Sidebar -->
        <% } else if ("TRAINEE".equals(role)) { %>
        <p class="text-primary-300 text-xs font-semibold uppercase tracking-widest mb-3">
            Student Panel
        </p>
        <ul class="space-y-1">
            <li>
                <a href="<%= contextPath %>/trainee/dashboard" 
                   class="sidebar-link flex items-center gap-3 px-3 py-2.5 rounded-lg text-sm transition">
                    <i class="fa-solid fa-gauge-high w-4"></i> Dashboard
                </a>
            </li>
            <li>
                <a href="<%= contextPath %>/trainee/courses" 
                   class="sidebar-link flex items-center gap-3 px-3 py-2.5 rounded-lg text-sm transition">
                    <i class="fa-solid fa-book-open w-4"></i> Courses
                </a>
            </li>
            <li>
                <a href="<%= contextPath %>/trainee/certificates" 
                   class="sidebar-link flex items-center gap-3 px-3 py-2.5 rounded-lg text-sm transition">
                    <i class="fa-solid fa-certificate w-4"></i> Certificates
                </a>
            </li>
            <li>
                <a href="<%= contextPath %>/forum" 
                   class="sidebar-link flex items-center gap-3 px-3 py-2.5 rounded-lg text-sm transition">
                    <i class="fa-solid fa-comments w-4"></i> Forum
                </a>
            </li>
            <li>
                <a href="<%= contextPath %>/trainee/suspension/request" 
                   class="sidebar-link flex items-center gap-3 px-3 py-2.5 rounded-lg text-sm transition">
                    <i class="fa-solid fa-hand w-4"></i> Request Suspension
                </a>
            </li>
        </ul>
        <% } %>

    </div>
</aside>

<!-- Main Content Wrapper -->
<main class="ml-56 mt-14 p-6 min-h-screen">
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<% request.setAttribute("pageTitle", "My Dashboard — TMS"); %>
<%@ include file="/WEB-INF/includes/header.jsp" %>
<%@ include file="/WEB-INF/includes/navbar.jsp" %>

<div class="mb-8">
    <h1 class="text-2xl font-extrabold text-gray-900">
        <i class="fa-solid fa-gauge-high text-primary-600 mr-2"></i>
        My Dashboard
    </h1>
    <p class="text-gray-500 text-sm mt-1">
        Welcome back, ${trainee.firstName}! 
        Track your learning progress here.
    </p>
</div>

<!-- Alerts -->
<% if (request.getAttribute("success") != null) { %>
<div class="bg-green-50 border border-green-200 text-green-700 rounded-xl 
            p-4 mb-6 flex items-center gap-3 auto-hide">
    <i class="fa-solid fa-circle-check text-green-500"></i>
    <span class="text-sm"><%= request.getAttribute("success") %></span>
</div>
<% } %>
<% if (request.getAttribute("error") != null) { %>
<div class="bg-red-50 border border-red-200 text-red-700 rounded-xl 
            p-4 mb-6 flex items-center gap-3 auto-hide">
    <i class="fa-solid fa-circle-exclamation text-red-500"></i>
    <span class="text-sm"><%= request.getAttribute("error") %></span>
</div>
<% } %>

<!-- Stats -->
<div class="grid grid-cols-2 md:grid-cols-4 gap-5 mb-8">
    <div class="card-hover bg-white rounded-2xl p-5 shadow-sm border border-gray-100">
        <div class="bg-primary-100 w-10 h-10 rounded-xl flex 
                    items-center justify-center mb-3">
            <i class="fa-solid fa-book-open text-primary-600"></i>
        </div>
        <p class="text-3xl font-extrabold text-gray-900">${totalCourses}</p>
        <p class="text-sm text-gray-500 mt-1">Enrolled Courses</p>
    </div>

    <div class="card-hover bg-white rounded-2xl p-5 shadow-sm border border-gray-100">
        <div class="bg-green-100 w-10 h-10 rounded-xl flex 
                    items-center justify-center mb-3">
            <i class="fa-solid fa-certificate text-green-600"></i>
        </div>
        <p class="text-3xl font-extrabold text-gray-900">
            <c:forEach var="e" items="${enrollments}">
                <c:if test="${e.completionGranted}">1</c:if>
            </c:forEach>
        </p>
        <p class="text-sm text-gray-500 mt-1">Certificates</p>
    </div>

    <div class="card-hover bg-white rounded-2xl p-5 shadow-sm border border-gray-100">
        <div class="bg-orange-100 w-10 h-10 rounded-xl flex 
                    items-center justify-center mb-3">
            <i class="fa-solid fa-user-tag text-orange-600"></i>
        </div>
        <p class="text-lg font-extrabold text-gray-900">${trainee.status}</p>
        <p class="text-sm text-gray-500 mt-1">My Status</p>
    </div>

    <div class="card-hover bg-white rounded-2xl p-5 shadow-sm border border-gray-100">
        <div class="bg-purple-100 w-10 h-10 rounded-xl flex 
                    items-center justify-center mb-3">
            <i class="fa-solid fa-graduation-cap text-purple-600"></i>
        </div>
        <p class="text-sm font-extrabold text-gray-900">
            ${trainee.educationLevel}
        </p>
        <p class="text-sm text-gray-500 mt-1">Education Level</p>
    </div>
</div>

<!-- Enrolled Courses -->
<div class="bg-white rounded-2xl shadow-sm border border-gray-100 
            overflow-hidden mb-6">
    <div class="p-6 border-b border-gray-100 flex items-center justify-between">
        <h2 class="text-lg font-bold text-gray-900">
            <i class="fa-solid fa-book-open text-primary-600 mr-2"></i>
            My Courses
        </h2>
        <a href="${pageContext.request.contextPath}/trainee/courses"
           class="text-sm text-primary-600 hover:text-primary-800 
                  font-semibold transition">
            Browse More <i class="fa-solid fa-arrow-right ml-1"></i>
        </a>
    </div>

    <c:choose>
        <c:when test="${not empty enrollments}">
        <div class="divide-y divide-gray-50">
            <c:forEach var="enrollment" items="${enrollments}">
            <div class="p-5 flex items-center justify-between 
                        hover:bg-gray-50 transition">
                <div class="flex items-center gap-4">
                    <div class="bg-primary-100 w-12 h-12 rounded-xl flex 
                                items-center justify-center">
                        <i class="fa-solid fa-book text-primary-600"></i>
                    </div>
                    <div>
                        <p class="font-semibold text-gray-900">
                            ${enrollment.course.courseName}
                        </p>
                        <p class="text-xs text-gray-400 mt-0.5">
                            ${enrollment.course.courseCode} · 
                            ${enrollment.course.courseLengthHours}h
                        </p>
                    </div>
                </div>
                <div class="flex items-center gap-3">
                    <c:choose>
                        <c:when test="${enrollment.completionGranted}">
                            <span class="text-xs font-semibold px-3 py-1 
                                         rounded-full bg-blue-100 text-blue-700">
                                <i class="fa-solid fa-check mr-1"></i>Completed
                            </span>
                        </c:when>
                        <c:otherwise>
                            <span class="text-xs font-semibold px-3 py-1 
                                         rounded-full bg-green-100 text-green-700">
                                Ongoing
                            </span>
                        </c:otherwise>
                    </c:choose>
                    <a href="${pageContext.request.contextPath}/trainee/materials?courseId=${enrollment.course.courseId}"
                       class="bg-primary-50 hover:bg-primary-100 text-primary-700 
                              font-semibold px-3 py-1.5 rounded-lg text-xs transition">
                        <i class="fa-solid fa-folder-open mr-1"></i>Materials
                    </a>
                </div>
            </div>
            </c:forEach>
        </div>
        </c:when>
        <c:otherwise>
        <div class="p-12 text-center">
            <i class="fa-solid fa-book-open text-4xl text-gray-300 mb-4 block"></i>
            <p class="text-gray-400 text-sm mb-4">
                You are not enrolled in any courses yet.
            </p>
            <a href="${pageContext.request.contextPath}/trainee/courses"
               class="bg-primary-700 text-white font-bold px-6 py-2.5 
                      rounded-xl text-sm hover:bg-primary-800 transition">
                Browse Courses
            </a>
        </div>
        </c:otherwise>
    </c:choose>
</div>

<!-- Quick Actions -->
<div class="grid grid-cols-2 md:grid-cols-4 gap-4">
    <a href="${pageContext.request.contextPath}/trainee/courses"
       class="card-hover bg-white border border-gray-100 rounded-2xl p-5 
              text-center shadow-sm group">
        <i class="fa-solid fa-magnifying-glass text-2xl text-primary-600 
                  mb-3 block group-hover:scale-110 transition"></i>
        <p class="text-sm font-semibold text-gray-700">Browse Courses</p>
    </a>
    <a href="${pageContext.request.contextPath}/trainee/certificates"
       class="card-hover bg-white border border-gray-100 rounded-2xl p-5 
              text-center shadow-sm group">
        <i class="fa-solid fa-certificate text-2xl text-yellow-500 
                  mb-3 block group-hover:scale-110 transition"></i>
        <p class="text-sm font-semibold text-gray-700">My Certificates</p>
    </a>
    <a href="${pageContext.request.contextPath}/forum"
       class="card-hover bg-white border border-gray-100 rounded-2xl p-5 
              text-center shadow-sm group">
        <i class="fa-solid fa-comments text-2xl text-purple-600 
                  mb-3 block group-hover:scale-110 transition"></i>
        <p class="text-sm font-semibold text-gray-700">Forum</p>
    </a>
    <a href="${pageContext.request.contextPath}/trainee/suspension/request"
       class="card-hover bg-white border border-gray-100 rounded-2xl p-5 
              text-center shadow-sm group">
        <i class="fa-solid fa-hand text-2xl text-orange-500 
                  mb-3 block group-hover:scale-110 transition"></i>
        <p class="text-sm font-semibold text-gray-700">Request Suspension</p>
    </a>
</div>

</main>
<%@ include file="/WEB-INF/includes/footer.jsp" %>
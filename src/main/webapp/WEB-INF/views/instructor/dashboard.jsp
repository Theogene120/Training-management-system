<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<% request.setAttribute("pageTitle", "Instructor Dashboard — TMS"); %>
<%@ include file="/WEB-INF/includes/header.jsp" %>
<%@ include file="/WEB-INF/includes/navbar.jsp" %>

<div class="mb-8">
    <h1 class="text-2xl font-extrabold text-gray-900">
        <i class="fa-solid fa-chalkboard-user text-primary-600 mr-2"></i>
        Instructor Dashboard
    </h1>
    <p class="text-gray-500 text-sm mt-1">
        Welcome back, ${instructor.firstName}! 
        Here's an overview of your courses.
    </p>
</div>

<!-- Stats Cards -->
<div class="grid grid-cols-2 md:grid-cols-3 gap-5 mb-8">
    <div class="card-hover bg-white rounded-2xl p-5 shadow-sm border border-gray-100">
        <div class="flex items-center justify-between mb-3">
            <div class="bg-primary-100 w-10 h-10 rounded-xl flex 
                        items-center justify-center">
                <i class="fa-solid fa-book-open text-primary-600"></i>
            </div>
        </div>
        <p class="text-3xl font-extrabold text-gray-900">${totalCourses}</p>
        <p class="text-sm text-gray-500 mt-1">My Courses</p>
    </div>

    <div class="card-hover bg-white rounded-2xl p-5 shadow-sm border border-gray-100">
        <div class="flex items-center justify-between mb-3">
            <div class="bg-green-100 w-10 h-10 rounded-xl flex 
                        items-center justify-center">
                <i class="fa-solid fa-users text-green-600"></i>
            </div>
        </div>
        <p class="text-3xl font-extrabold text-gray-900">${totalStudents}</p>
        <p class="text-sm text-gray-500 mt-1">Total Students</p>
    </div>

    <div class="card-hover bg-white rounded-2xl p-5 shadow-sm border border-gray-100">
        <div class="flex items-center justify-between mb-3">
            <div class="bg-yellow-100 w-10 h-10 rounded-xl flex 
                        items-center justify-center">
                <i class="fa-solid fa-certificate text-yellow-600"></i>
            </div>
        </div>
        <p class="text-3xl font-extrabold text-gray-900">
            ${instructor.fieldOfInterest}
        </p>
        <p class="text-sm text-gray-500 mt-1">Field of Interest</p>
    </div>
</div>

<!-- Instructor Profile Card -->
<div class="grid md:grid-cols-3 gap-6 mb-8">
    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
        <div class="bg-gradient-to-r from-primary-700 to-primary-500 p-6 text-center">
            <c:choose>
                <c:when test="${not empty instructor.photograph}">
                    <img src="${instructor.photograph}" alt="Profile"
                         class="w-20 h-20 rounded-full object-cover 
                                border-4 border-white mx-auto mb-3"/>
                </c:when>
                <c:otherwise>
                    <div class="w-20 h-20 rounded-full bg-white bg-opacity-20 
                                flex items-center justify-center mx-auto mb-3 
                                border-4 border-white">
                        <i class="fa-solid fa-user text-white text-3xl"></i>
                    </div>
                </c:otherwise>
            </c:choose>
            <h3 class="font-bold text-white text-lg">
                ${instructor.firstName} ${instructor.lastName}
            </h3>
            <p class="text-primary-200 text-sm">${instructor.fieldOfInterest}</p>
        </div>
        <div class="p-5 space-y-3 text-sm">
            <div class="flex items-center gap-2 text-gray-600">
                <i class="fa-solid fa-envelope text-primary-400 w-4"></i>
                ${instructor.user.email}
            </div>
            <div class="flex items-center gap-2 text-gray-600">
                <i class="fa-solid fa-location-dot text-primary-400 w-4"></i>
                ${instructor.residenceCountry}
            </div>
            <c:if test="${not empty instructor.biography}">
            <div class="pt-2 border-t border-gray-100">
                <p class="text-gray-500 text-xs leading-relaxed">
                    ${instructor.biography}
                </p>
            </div>
            </c:if>
        </div>
    </div>

    <!-- My Courses List -->
    <div class="md:col-span-2 bg-white rounded-2xl shadow-sm 
                border border-gray-100 overflow-hidden">
        <div class="p-6 border-b border-gray-100 flex items-center justify-between">
            <h2 class="text-lg font-bold text-gray-900">
                <i class="fa-solid fa-book-open text-primary-600 mr-2"></i>
                My Courses
            </h2>
            <a href="${pageContext.request.contextPath}/instructor/courses"
               class="text-sm text-primary-600 hover:text-primary-800 
                      font-semibold transition">
                Manage <i class="fa-solid fa-arrow-right ml-1"></i>
            </a>
        </div>
        <div class="divide-y divide-gray-50">
            <c:forEach var="course" items="${courses}">
            <div class="p-5 flex items-center justify-between hover:bg-gray-50 transition">
                <div class="flex items-center gap-4">
                    <div class="bg-primary-100 w-10 h-10 rounded-xl flex 
                                items-center justify-center">
                        <i class="fa-solid fa-book text-primary-600 text-sm"></i>
                    </div>
                    <div>
                        <p class="font-semibold text-gray-900 text-sm">
                            ${course.courseName}
                        </p>
                        <p class="text-xs text-gray-400">
                            ${course.courseCode} · ${course.courseLengthHours}h
                        </p>
                    </div>
                </div>
                <div class="flex items-center gap-3">
                    <span class="text-xs font-semibold px-3 py-1 rounded-full
                        ${course.status == 'NOT_STARTED' ? 
                          'bg-gray-100 text-gray-600' :
                          course.status == 'ONGOING' ? 
                          'bg-green-100 text-green-700' :
                          'bg-blue-100 text-blue-700'}">
                        ${course.status}
                    </span>
                    <a href="${pageContext.request.contextPath}/instructor/courses?courseId=${course.courseId}"
                       class="text-primary-600 hover:text-primary-800 transition">
                        <i class="fa-solid fa-chevron-right text-xs"></i>
                    </a>
                </div>
            </div>
            </c:forEach>
            <c:if test="${empty courses}">
            <div class="p-12 text-center text-gray-400">
                <i class="fa-solid fa-book text-3xl mb-3 block"></i>
                <p class="text-sm">No courses assigned yet.</p>
            </div>
            </c:if>
        </div>
    </div>
</div>

<!-- Quick Actions -->
<div class="grid grid-cols-2 md:grid-cols-4 gap-4">
    <a href="${pageContext.request.contextPath}/instructor/courses"
       class="card-hover bg-white border border-gray-100 rounded-2xl p-5 
              text-center shadow-sm group">
        <i class="fa-solid fa-book-open text-2xl text-primary-600 
                  mb-3 block group-hover:scale-110 transition"></i>
        <p class="text-sm font-semibold text-gray-700">Manage Courses</p>
    </a>
    <a href="${pageContext.request.contextPath}/instructor/students"
       class="card-hover bg-white border border-gray-100 rounded-2xl p-5 
              text-center shadow-sm group">
        <i class="fa-solid fa-users text-2xl text-green-600 
                  mb-3 block group-hover:scale-110 transition"></i>
        <p class="text-sm font-semibold text-gray-700">View Students</p>
    </a>
    <a href="${pageContext.request.contextPath}/forum"
       class="card-hover bg-white border border-gray-100 rounded-2xl p-5 
              text-center shadow-sm group">
        <i class="fa-solid fa-comments text-2xl text-purple-600 
                  mb-3 block group-hover:scale-110 transition"></i>
        <p class="text-sm font-semibold text-gray-700">Forum</p>
    </a>
    <a href="${pageContext.request.contextPath}/instructor/courses"
       class="card-hover bg-white border border-gray-100 rounded-2xl p-5 
              text-center shadow-sm group">
        <i class="fa-solid fa-file-pen text-2xl text-orange-600 
                  mb-3 block group-hover:scale-110 transition"></i>
        <p class="text-sm font-semibold text-gray-700">Create Quiz</p>
    </a>
</div>

</main>
<%@ include file="/WEB-INF/includes/footer.jsp" %>
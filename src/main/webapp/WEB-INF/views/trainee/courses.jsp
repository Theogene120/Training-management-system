<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<% request.setAttribute("pageTitle", "Browse Courses — TMS"); %>
<%@ include file="/WEB-INF/includes/header.jsp" %>
<%@ include file="/WEB-INF/includes/navbar.jsp" %>

<div class="mb-8">
    <h1 class="text-2xl font-extrabold text-gray-900">
        <i class="fa-solid fa-book-open text-primary-600 mr-2"></i>
        Browse Courses
    </h1>
    <p class="text-gray-500 text-sm mt-1">
        Explore and enroll in available training courses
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

<!-- Courses Grid -->
<div class="grid md:grid-cols-3 gap-6">
    <c:forEach var="course" items="${courses}">
    <div class="card-hover bg-white rounded-2xl shadow-sm border 
                border-gray-100 overflow-hidden">
        <!-- Card Header -->
        <div class="bg-gradient-to-r from-primary-700 to-primary-500 p-6">
            <div class="bg-white bg-opacity-20 w-12 h-12 rounded-xl flex 
                        items-center justify-center mb-3">
                <i class="fa-solid fa-book text-white text-xl"></i>
            </div>
            <h3 class="font-bold text-white text-lg leading-tight">
                ${course.courseName}
            </h3>
            <p class="text-primary-200 text-xs mt-1">${course.courseCode}</p>
        </div>

        <!-- Card Body -->
        <div class="p-5">
            <p class="text-gray-500 text-xs leading-relaxed mb-4 line-clamp-3">
                ${course.summary}
            </p>

            <div class="grid grid-cols-2 gap-3 mb-4">
                <div class="bg-gray-50 rounded-xl p-3 text-center">
                    <i class="fa-solid fa-clock text-primary-400 text-sm mb-1 block"></i>
                    <p class="text-xs font-bold text-gray-700">
                        ${course.courseLengthHours}h
                    </p>
                    <p class="text-xs text-gray-400">Duration</p>
                </div>
                <div class="bg-gray-50 rounded-xl p-3 text-center">
                    <i class="fa-solid fa-dollar-sign text-green-500 text-sm mb-1 block"></i>
                    <p class="text-xs font-bold text-gray-700">$${course.fee}</p>
                    <p class="text-xs text-gray-400">Fee</p>
                </div>
            </div>

            <!-- Instructor -->
            <c:if test="${not empty course.instructor}">
            <div class="flex items-center gap-2 mb-4 text-xs text-gray-500">
                <i class="fa-solid fa-chalkboard-user text-primary-400"></i>
                ${course.instructor.firstName} ${course.instructor.lastName}
            </div>
            </c:if>

            <!-- Status Badge -->
            <div class="flex items-center justify-between mb-4">
                <span class="text-xs font-semibold px-3 py-1 rounded-full
                    ${course.status == 'NOT_STARTED' ? 
                      'bg-gray-100 text-gray-600' :
                      course.status == 'ONGOING' ? 
                      'bg-green-100 text-green-700' :
                      'bg-blue-100 text-blue-700'}">
                    ${course.status}
                </span>
            </div>

            <!-- Enroll Button -->
            <c:set var="isEnrolled" value="false"/>
            <c:forEach var="enrollment" items="${enrollments}">
                <c:if test="${enrollment.course.courseId == course.courseId}">
                    <c:set var="isEnrolled" value="true"/>
                </c:if>
            </c:forEach>

            <c:choose>
                <c:when test="${isEnrolled}">
                    <a href="${pageContext.request.contextPath}/trainee/materials?courseId=${course.courseId}"
                       class="block w-full text-center bg-green-50 hover:bg-green-100 
                              text-green-700 font-bold py-2.5 rounded-xl text-sm transition">
                        <i class="fa-solid fa-folder-open mr-2"></i>Access Materials
                    </a>
                </c:when>
                <c:otherwise>
                    <form action="${pageContext.request.contextPath}/trainee/enroll"
                          method="post">
                        <input type="hidden" name="courseId" 
                               value="${course.courseId}"/>
                        <button type="submit"
                                class="w-full bg-primary-700 hover:bg-primary-800 
                                       text-white font-bold py-2.5 rounded-xl 
                                       text-sm transition">
                            <i class="fa-solid fa-plus mr-2"></i>Enroll Now
                        </button>
                    </form>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
    </c:forEach>

    <c:if test="${empty courses}">
    <div class="col-span-3 bg-white rounded-2xl p-12 text-center 
                border border-gray-100">
        <i class="fa-solid fa-book text-4xl text-gray-300 mb-4 block"></i>
        <p class="text-gray-400 text-sm">No courses available yet.</p>
    </div>
    </c:if>
</div>

</main>
<%@ include file="/WEB-INF/includes/footer.jsp" %>
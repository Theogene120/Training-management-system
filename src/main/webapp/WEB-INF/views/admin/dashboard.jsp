<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<% request.setAttribute("pageTitle", "Admin Dashboard — TMS"); %>
<%@ include file="/WEB-INF/includes/header.jsp" %>
<%@ include file="/WEB-INF/includes/navbar.jsp" %>

<!-- Page Header -->
<div class="mb-8">
    <h1 class="text-2xl font-extrabold text-gray-900">
        <i class="fa-solid fa-gauge-high text-primary-600 mr-2"></i>
        Admin Dashboard
    </h1>
    <p class="text-gray-500 text-sm mt-1">
        Welcome back, Administrator. Here's what's happening today.
    </p>
</div>

<!-- Alert Messages -->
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

<!-- Stats Cards -->
<div class="grid grid-cols-2 md:grid-cols-4 gap-5 mb-8">

    <!-- Total Trainees -->
    <div class="card-hover bg-white rounded-2xl p-5 shadow-sm 
                border border-gray-100">
        <div class="flex items-center justify-between mb-3">
            <div class="bg-blue-100 w-10 h-10 rounded-xl flex 
                        items-center justify-center">
                <i class="fa-solid fa-users text-blue-600"></i>
            </div>
            <span class="text-xs font-semibold text-blue-600 
                         bg-blue-50 px-2 py-1 rounded-lg">Total</span>
        </div>
        <p class="text-3xl font-extrabold text-gray-900">
            ${stats.totalTrainees}
        </p>
        <p class="text-sm text-gray-500 mt-1">Trainees</p>
    </div>

    <!-- Total Courses -->
    <div class="card-hover bg-white rounded-2xl p-5 shadow-sm 
                border border-gray-100">
        <div class="flex items-center justify-between mb-3">
            <div class="bg-green-100 w-10 h-10 rounded-xl flex 
                        items-center justify-center">
                <i class="fa-solid fa-book-open text-green-600"></i>
            </div>
            <span class="text-xs font-semibold text-green-600 
                         bg-green-50 px-2 py-1 rounded-lg">Total</span>
        </div>
        <p class="text-3xl font-extrabold text-gray-900">
            ${stats.totalCourses}
        </p>
        <p class="text-sm text-gray-500 mt-1">Courses</p>
    </div>

    <!-- Total Instructors -->
    <div class="card-hover bg-white rounded-2xl p-5 shadow-sm 
                border border-gray-100">
        <div class="flex items-center justify-between mb-3">
            <div class="bg-purple-100 w-10 h-10 rounded-xl flex 
                        items-center justify-center">
                <i class="fa-solid fa-chalkboard-user text-purple-600"></i>
            </div>
            <span class="text-xs font-semibold text-purple-600 
                         bg-purple-50 px-2 py-1 rounded-lg">Total</span>
        </div>
        <p class="text-3xl font-extrabold text-gray-900">
            ${stats.totalInstructors}
        </p>
        <p class="text-sm text-gray-500 mt-1">Instructors</p>
    </div>

    <!-- Total Revenue -->
    <div class="card-hover bg-white rounded-2xl p-5 shadow-sm 
                border border-gray-100">
        <div class="flex items-center justify-between mb-3">
            <div class="bg-yellow-100 w-10 h-10 rounded-xl flex 
                        items-center justify-center">
                <i class="fa-solid fa-dollar-sign text-yellow-600"></i>
            </div>
            <span class="text-xs font-semibold text-yellow-600 
                         bg-yellow-50 px-2 py-1 rounded-lg">Revenue</span>
        </div>
        <p class="text-3xl font-extrabold text-gray-900">
            $${stats.totalRevenue}
        </p>
        <p class="text-sm text-gray-500 mt-1">Total Revenue</p>
    </div>
</div>

<!-- Second Row Stats -->
<div class="grid grid-cols-2 md:grid-cols-4 gap-5 mb-8">

    <div class="bg-green-50 border border-green-100 rounded-2xl p-5">
        <p class="text-2xl font-extrabold text-green-700">
            ${stats.ongoingTrainees}
        </p>
        <p class="text-sm text-green-600 mt-1">
            <i class="fa-solid fa-circle-play mr-1"></i> Ongoing
        </p>
    </div>

    <div class="bg-blue-50 border border-blue-100 rounded-2xl p-5">
        <p class="text-2xl font-extrabold text-blue-700">
            ${stats.completedTrainees}
        </p>
        <p class="text-sm text-blue-600 mt-1">
            <i class="fa-solid fa-circle-check mr-1"></i> Completed
        </p>
    </div>

    <div class="bg-orange-50 border border-orange-100 rounded-2xl p-5">
        <p class="text-2xl font-extrabold text-orange-700">
            ${stats.suspendedTrainees}
        </p>
        <p class="text-sm text-orange-600 mt-1">
            <i class="fa-solid fa-circle-pause mr-1"></i> Suspended
        </p>
    </div>

    <div class="bg-red-50 border border-red-100 rounded-2xl p-5">
        <p class="text-2xl font-extrabold text-red-700">
            ${stats.pendingSuspensions}
        </p>
        <p class="text-sm text-red-600 mt-1">
            <i class="fa-solid fa-clock mr-1"></i> Pending Requests
        </p>
    </div>
</div>

<!-- Trainees Table -->
<div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
    <div class="p-6 border-b border-gray-100 flex items-center 
                justify-between">
        <h2 class="text-lg font-bold text-gray-900">
            <i class="fa-solid fa-users text-primary-600 mr-2"></i>
            All Trainees
        </h2>
        <a href="${pageContext.request.contextPath}/admin/trainees"
           class="text-sm text-primary-600 hover:text-primary-800 
                  font-semibold transition">
            View All <i class="fa-solid fa-arrow-right ml-1"></i>
        </a>
    </div>
    <div class="overflow-x-auto">
        <table class="w-full text-sm">
            <thead class="bg-gray-50">
                <tr>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">#</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Name</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Email</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Mode</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Status</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Action</th>
                </tr>
            </thead>
            <tbody class="divide-y divide-gray-50">
                <c:forEach var="trainee" items="${allTrainees}" 
                           varStatus="status">
                <tr class="hover:bg-gray-50 transition">
                    <td class="px-6 py-4 text-gray-500">
                        ${status.index + 1}
                    </td>
                    <td class="px-6 py-4">
                        <div class="flex items-center gap-3">
                            <div class="w-8 h-8 rounded-full bg-primary-100 
                                        flex items-center justify-center 
                                        text-primary-700 font-bold text-xs">
                                ${trainee.firstName.charAt(0)}${trainee.lastName.charAt(0)}
                            </div>
                            <span class="font-medium text-gray-900">
                                ${trainee.firstName} ${trainee.lastName}
                            </span>
                        </div>
                    </td>
                    <td class="px-6 py-4 text-gray-500">
                        ${trainee.user.email}
                    </td>
                    <td class="px-6 py-4">
                        <span class="text-xs font-medium text-gray-600 
                                     bg-gray-100 px-2 py-1 rounded-lg">
                            ${trainee.attendanceMode}
                        </span>
                    </td>
                    <td class="px-6 py-4">
                        <span class="text-xs font-semibold px-3 py-1 rounded-full
                            ${trainee.status == 'ONGOING' ? 
                              'bg-green-100 text-green-700' :
                              trainee.status == 'COMPLETED' ? 
                              'bg-blue-100 text-blue-700' :
                              trainee.status == 'SUSPENDED' ? 
                              'bg-orange-100 text-orange-700' :
                              'bg-red-100 text-red-700'}">
                            ${trainee.status}
                        </span>
                    </td>
                    <td class="px-6 py-4">
                        <form action="${pageContext.request.contextPath}/admin/trainees"
                              method="post" class="inline">
                            <input type="hidden" name="action" 
                                   value="updateTraineeStatus"/>
                            <input type="hidden" name="traineeId" 
                                   value="${trainee.traineeId}"/>
                            <select name="status" onchange="this.form.submit()"
                                    class="text-xs border border-gray-200 
                                           rounded-lg px-2 py-1 outline-none 
                                           bg-white cursor-pointer">
                                <option value="ONGOING" 
                                    ${trainee.status == 'ONGOING' ? 
                                      'selected' : ''}>Ongoing</option>
                                <option value="COMPLETED" 
                                    ${trainee.status == 'COMPLETED' ? 
                                      'selected' : ''}>Completed</option>
                                <option value="SUSPENDED" 
                                    ${trainee.status == 'SUSPENDED' ? 
                                      'selected' : ''}>Suspended</option>
                                <option value="ABANDONED" 
                                    ${trainee.status == 'ABANDONED' ? 
                                      'selected' : ''}>Abandoned</option>
                            </select>
                        </form>
                    </td>
                </tr>
                </c:forEach>
                <c:if test="${empty allTrainees}">
                <tr>
                    <td colspan="6" class="px-6 py-12 text-center 
                                           text-gray-400 text-sm">
                        <i class="fa-solid fa-users-slash text-3xl mb-3 block"></i>
                        No trainees registered yet.
                    </td>
                </tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>

<!-- Quick Actions -->
<div class="grid grid-cols-2 md:grid-cols-4 gap-4 mt-6">
    <a href="${pageContext.request.contextPath}/admin/instructors"
       class="card-hover bg-white border border-gray-100 rounded-2xl p-5 
              text-center shadow-sm group">
        <i class="fa-solid fa-user-plus text-2xl text-primary-600 
                  mb-3 block group-hover:scale-110 transition"></i>
        <p class="text-sm font-semibold text-gray-700">Add Instructor</p>
    </a>
    <a href="${pageContext.request.contextPath}/admin/courses"
       class="card-hover bg-white border border-gray-100 rounded-2xl p-5 
              text-center shadow-sm group">
        <i class="fa-solid fa-book-medical text-2xl text-green-600 
                  mb-3 block group-hover:scale-110 transition"></i>
        <p class="text-sm font-semibold text-gray-700">Add Course</p>
    </a>
    <a href="${pageContext.request.contextPath}/admin/suspension/list"
       class="card-hover bg-white border border-gray-100 rounded-2xl p-5 
              text-center shadow-sm group">
        <i class="fa-solid fa-clipboard-list text-2xl text-orange-600 
                  mb-3 block group-hover:scale-110 transition"></i>
        <p class="text-sm font-semibold text-gray-700">Suspensions</p>
    </a>
    <a href="${pageContext.request.contextPath}/admin/trainees"
       class="card-hover bg-white border border-gray-100 rounded-2xl p-5 
              text-center shadow-sm group">
        <i class="fa-solid fa-users text-2xl text-blue-600 
                  mb-3 block group-hover:scale-110 transition"></i>
        <p class="text-sm font-semibold text-gray-700">All Trainees</p>
    </a>
</div>

</main>
<%@ include file="/WEB-INF/includes/footer.jsp" %>
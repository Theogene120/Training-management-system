<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<% request.setAttribute("pageTitle", "My Students — TMS"); %>
<%@ include file="/WEB-INF/includes/header.jsp" %>
<%@ include file="/WEB-INF/includes/navbar.jsp" %>

<div class="mb-8">
    <h1 class="text-2xl font-extrabold text-gray-900">
        <i class="fa-solid fa-users text-primary-600 mr-2"></i>
        My Students
    </h1>
    <p class="text-gray-500 text-sm mt-1">
        View students enrolled in your courses
    </p>
</div>

<!-- Course Filter -->
<div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-6 mb-6">
    <form action="${pageContext.request.contextPath}/instructor/students"
          method="get" class="flex items-end gap-4">
        <div class="flex-1">
            <label class="block text-xs font-semibold text-gray-700 mb-2">
                Select Course
            </label>
            <select name="courseId" onchange="this.form.submit()"
                    class="w-full border border-gray-200 rounded-xl px-4 py-2.5 
                           text-sm outline-none focus:border-primary-500">
                <option value="">-- Select a course --</option>
                <c:forEach var="course" items="${courses}">
                <option value="${course.courseId}"
                    ${course.courseId == param.courseId ? 'selected' : ''}>
                    ${course.courseName}
                </option>
                </c:forEach>
            </select>
        </div>
    </form>
</div>

<!-- Students Table -->
<c:if test="${not empty enrollments}">
<div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
    <div class="p-6 border-b border-gray-100 flex items-center justify-between">
        <h2 class="font-bold text-gray-900">
            Students in: ${course.courseName}
        </h2>
        <span class="text-xs font-semibold bg-primary-50 text-primary-700 
                     px-3 py-1 rounded-full">
            ${enrollments.size()} students
        </span>
    </div>
    <div class="overflow-x-auto">
        <table class="w-full text-sm">
            <thead class="bg-gray-50">
                <tr>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">#</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Student</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Email</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">
                        Enrolled On</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Payment</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">
                        Completed</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Actions</th>
                </tr>
            </thead>
            <tbody class="divide-y divide-gray-50">
                <c:forEach var="enrollment" items="${enrollments}" 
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
                                ${enrollment.trainee.firstName.charAt(0)}${enrollment.trainee.lastName.charAt(0)}
                            </div>
                            <span class="font-medium text-gray-900">
                                ${enrollment.trainee.firstName} 
                                ${enrollment.trainee.lastName}
                            </span>
                        </div>
                    </td>
                    <td class="px-6 py-4 text-gray-500">
                        ${enrollment.trainee.user.email}
                    </td>
                    <td class="px-6 py-4 text-gray-500 text-xs">
                        ${enrollment.enrolledAt}
                    </td>
                    <td class="px-6 py-4">
                        <span class="text-xs font-semibold px-2 py-1 rounded-full
                            bg-green-100 text-green-700">
                            Paid
                        </span>
                    </td>
                    <td class="px-6 py-4">
                        <c:choose>
                            <c:when test="${enrollment.completionGranted}">
                                <span class="text-xs font-semibold px-2 py-1 
                                             rounded-full bg-blue-100 text-blue-700">
                                    <i class="fa-solid fa-check mr-1"></i>Yes
                                </span>
                            </c:when>
                            <c:otherwise>
                                <span class="text-xs text-gray-400">Pending</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td class="px-6 py-4">
                        <c:if test="${!enrollment.completionGranted}">
                        <form action="${pageContext.request.contextPath}/instructor/certificate/issue"
                              method="post" class="inline">
                            <input type="hidden" name="enrollmentId" 
                                   value="${enrollment.enrollmentId}"/>
                            <button type="submit"
                                    onclick="return confirmDelete('Grant completion and issue certificate?')"
                                    class="bg-green-50 hover:bg-green-100 
                                           text-green-700 font-semibold px-3 
                                           py-1.5 rounded-lg text-xs transition">
                                <i class="fa-solid fa-certificate mr-1"></i>
                                Grant Completion
                            </button>
                        </form>
                        </c:if>
                        <c:if test="${enrollment.completionGranted}">
                        <span class="text-xs text-gray-400">
                            <i class="fa-solid fa-check-double mr-1"></i>Done
                        </span>
                        </c:if>
                    </td>
                </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>
</c:if>

<c:if test="${empty enrollments && not empty param.courseId}">
<div class="bg-white rounded-2xl p-12 text-center border border-gray-100">
    <i class="fa-solid fa-users-slash text-4xl text-gray-300 mb-4 block"></i>
    <p class="text-gray-400 text-sm">No students enrolled in this course yet.</p>
</div>
</c:if>

<c:if test="${empty param.courseId}">
<div class="bg-white rounded-2xl p-12 text-center border border-gray-100">
    <i class="fa-solid fa-hand-pointer text-4xl text-gray-300 mb-4 block"></i>
    <p class="text-gray-400 text-sm">Select a course above to view its students.</p>
</div>
</c:if>

</main>
<%@ include file="/WEB-INF/includes/footer.jsp" %>
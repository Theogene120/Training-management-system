<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<% request.setAttribute("pageTitle", "Manage Trainees — TMS"); %>
<%@ include file="/WEB-INF/includes/header.jsp" %>
<%@ include file="/WEB-INF/includes/navbar.jsp" %>

<!-- Page Header -->
<div class="mb-8 flex items-center justify-between">
    <div>
        <h1 class="text-2xl font-extrabold text-gray-900">
            <i class="fa-solid fa-users text-primary-600 mr-2"></i>
            Manage Trainees
        </h1>
        <p class="text-gray-500 text-sm mt-1">
            View and manage all registered trainees
        </p>
    </div>
</div>

<!-- Alerts -->
<% if (request.getAttribute("success") != null) { %>
<div class="bg-green-50 border border-green-200 text-green-700 rounded-xl 
            p-4 mb-6 flex items-center gap-3 auto-hide">
    <i class="fa-solid fa-circle-check text-green-500"></i>
    <span class="text-sm"><%= request.getAttribute("success") %></span>
</div>
<% } %>

<!-- Trainees Table -->
<div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
    <div class="p-6 border-b border-gray-100">
        <h2 class="text-lg font-bold text-gray-900">All Trainees</h2>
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
                               text-gray-500 uppercase tracking-wider">ID Type</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Education</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Mode</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Country</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Status</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Action</th>
                </tr>
            </thead>
            <tbody class="divide-y divide-gray-50">
                <c:forEach var="trainee" items="${trainees}" varStatus="status">
                <tr class="hover:bg-gray-50 transition">
                    <td class="px-6 py-4 text-gray-500">${status.index + 1}</td>
                    <td class="px-6 py-4">
                        <div class="flex items-center gap-3">
                            <c:choose>
                                <c:when test="${not empty trainee.photograph}">
                                    <img src="${trainee.photograph}" alt=""
                                         class="w-9 h-9 rounded-full object-cover"/>
                                </c:when>
                                <c:otherwise>
                                    <div class="w-9 h-9 rounded-full bg-primary-100 
                                                flex items-center justify-center 
                                                text-primary-700 font-bold text-xs">
                                        ${trainee.firstName.charAt(0)}${trainee.lastName.charAt(0)}
                                    </div>
                                </c:otherwise>
                            </c:choose>
                            <div>
                                <p class="font-medium text-gray-900">
                                    ${trainee.firstName} ${trainee.lastName}
                                </p>
                                <p class="text-xs text-gray-400">
                                    ${trainee.birthCountry}
                                </p>
                            </div>
                        </div>
                    </td>
                    <td class="px-6 py-4 text-gray-500">${trainee.user.email}</td>
                    <td class="px-6 py-4">
                        <span class="text-xs bg-gray-100 text-gray-600 
                                     px-2 py-1 rounded-lg">
                            ${trainee.idType}
                        </span>
                    </td>
                    <td class="px-6 py-4 text-gray-500 text-xs">
                        ${trainee.educationLevel}
                    </td>
                    <td class="px-6 py-4">
                        <span class="text-xs bg-blue-50 text-blue-600 
                                     px-2 py-1 rounded-lg">
                            ${trainee.attendanceMode}
                        </span>
                    </td>
                    <td class="px-6 py-4 text-gray-500 text-xs">
                        ${trainee.residenceCountry}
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
                <c:if test="${empty trainees}">
                <tr>
                    <td colspan="9" class="px-6 py-12 text-center 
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

</main>
<%@ include file="/WEB-INF/includes/footer.jsp" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<% request.setAttribute("pageTitle", "Suspension Requests — TMS"); %>
<%@ include file="/WEB-INF/includes/header.jsp" %>
<%@ include file="/WEB-INF/includes/navbar.jsp" %>

<div class="mb-8">
    <h1 class="text-2xl font-extrabold text-gray-900">
        <i class="fa-solid fa-pause-circle text-primary-600 mr-2"></i>
        Suspension Requests
    </h1>
    <p class="text-gray-500 text-sm mt-1">
        Review and manage trainee suspension requests
    </p>
</div>

<!-- Stats -->
<div class="grid grid-cols-3 gap-5 mb-8">
    <div class="bg-orange-50 border border-orange-100 rounded-2xl p-5">
        <p class="text-2xl font-extrabold text-orange-700">
            ${pendingRequests.size()}
        </p>
        <p class="text-sm text-orange-600 mt-1">
            <i class="fa-solid fa-clock mr-1"></i> Pending
        </p>
    </div>
    <div class="bg-green-50 border border-green-100 rounded-2xl p-5">
        <p class="text-2xl font-extrabold text-green-700">
            ${requests.size()}
        </p>
        <p class="text-sm text-green-600 mt-1">
            <i class="fa-solid fa-list mr-1"></i> Total Requests
        </p>
    </div>
    <div class="bg-blue-50 border border-blue-100 rounded-2xl p-5">
        <p class="text-2xl font-extrabold text-blue-700">
            ${requests.size() - pendingRequests.size()}
        </p>
        <p class="text-sm text-blue-600 mt-1">
            <i class="fa-solid fa-circle-check mr-1"></i> Reviewed
        </p>
    </div>
</div>

<!-- Requests Table -->
<div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
    <div class="p-6 border-b border-gray-100">
        <h2 class="text-lg font-bold text-gray-900">All Requests</h2>
    </div>
    <div class="overflow-x-auto">
        <table class="w-full text-sm">
            <thead class="bg-gray-50">
                <tr>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">#</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Trainee</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Course</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Reason</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Date</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Status</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Action</th>
                </tr>
            </thead>
            <tbody class="divide-y divide-gray-50">
                <c:forEach var="req" items="${requests}" varStatus="status">
                <tr class="hover:bg-gray-50 transition">
                    <td class="px-6 py-4 text-gray-500">${status.index + 1}</td>
                    <td class="px-6 py-4">
                        <p class="font-medium text-gray-900">
                            ${req.trainee.firstName} ${req.trainee.lastName}
                        </p>
                        <p class="text-xs text-gray-400">${req.trainee.user.email}</p>
                    </td>
                    <td class="px-6 py-4">
                        <p class="font-medium text-gray-700">
                            ${req.course.courseName}
                        </p>
                        <p class="text-xs text-gray-400">${req.course.courseCode}</p>
                    </td>
                    <td class="px-6 py-4">
                        <p class="text-gray-600 text-xs max-w-xs line-clamp-2">
                            ${req.reason}
                        </p>
                    </td>
                    <td class="px-6 py-4 text-gray-500 text-xs">
                        ${req.submittedAt}
                    </td>
                    <td class="px-6 py-4">
                        <span class="text-xs font-semibold px-3 py-1 rounded-full
                            ${req.status == 'PENDING' ? 
                              'bg-orange-100 text-orange-700' :
                              req.status == 'APPROVED' ? 
                              'bg-green-100 text-green-700' :
                              'bg-red-100 text-red-700'}">
                            ${req.status}
                        </span>
                    </td>
                    <td class="px-6 py-4">
                        <c:if test="${req.status == 'PENDING'}">
                        <a href="${pageContext.request.contextPath}/admin/suspension/review?requestId=${req.requestId}"
                           class="bg-primary-50 hover:bg-primary-100 text-primary-700 
                                  font-semibold px-3 py-1.5 rounded-lg text-xs transition">
                            <i class="fa-solid fa-eye mr-1"></i> Review
                        </a>
                        </c:if>
                        <c:if test="${req.status == 'APPROVED' && not empty req.letterPath}">
                        <span class="text-green-600 text-xs font-semibold">
                            <i class="fa-solid fa-file-pdf mr-1"></i> Letter Ready
                        </span>
                        </c:if>
                    </td>
                </tr>
                </c:forEach>
                <c:if test="${empty requests}">
                <tr>
                    <td colspan="7" class="px-6 py-12 text-center 
                                           text-gray-400 text-sm">
                        <i class="fa-solid fa-inbox text-3xl mb-3 block"></i>
                        No suspension requests found.
                    </td>
                </tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>

</main>
<%@ include file="/WEB-INF/includes/footer.jsp" %>
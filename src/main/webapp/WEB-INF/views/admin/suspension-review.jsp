<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<% request.setAttribute("pageTitle", "Review Suspension — TMS"); %>
<%@ include file="/WEB-INF/includes/header.jsp" %>
<%@ include file="/WEB-INF/includes/navbar.jsp" %>

<div class="mb-8">
    <a href="${pageContext.request.contextPath}/admin/suspension/list"
       class="text-sm text-primary-600 hover:text-primary-800 font-semibold 
              transition flex items-center gap-1 mb-4 w-fit">
        <i class="fa-solid fa-arrow-left"></i> Back to Suspension List
    </a>
    <h1 class="text-2xl font-extrabold text-gray-900">
        <i class="fa-solid fa-magnifying-glass text-primary-600 mr-2"></i>
        Review Suspension Request
    </h1>
</div>

<div class="max-w-2xl">

    <!-- Request Details Card -->
    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 
                overflow-hidden mb-6">
        <div class="bg-gradient-to-r from-orange-500 to-orange-400 p-6">
            <div class="flex items-center gap-4">
                <div class="bg-white bg-opacity-20 w-14 h-14 rounded-2xl 
                            flex items-center justify-center">
                    <i class="fa-solid fa-pause-circle text-white text-2xl"></i>
                </div>
                <div>
                    <h2 class="text-white font-bold text-xl">
                        Suspension Request #${suspensionRequest.requestId}
                    </h2>
                    <p class="text-orange-100 text-sm">
                        Submitted on ${suspensionRequest.submittedAt}
                    </p>
                </div>
            </div>
        </div>

        <div class="p-6 space-y-5">
            <!-- Trainee Info -->
            <div class="bg-gray-50 rounded-xl p-4">
                <p class="text-xs font-semibold text-gray-500 uppercase 
                           tracking-wider mb-3">Trainee Information</p>
                <div class="grid grid-cols-2 gap-4 text-sm">
                    <div>
                        <p class="text-gray-500 text-xs mb-1">Full Name</p>
                        <p class="font-semibold text-gray-900">
                            ${suspensionRequest.trainee.firstName} 
                            ${suspensionRequest.trainee.lastName}
                        </p>
                    </div>
                    <div>
                        <p class="text-gray-500 text-xs mb-1">Email</p>
                        <p class="font-semibold text-gray-900">
                            ${suspensionRequest.trainee.user.email}
                        </p>
                    </div>
                    <div>
                        <p class="text-gray-500 text-xs mb-1">Current Status</p>
                        <span class="text-xs font-semibold px-2 py-1 rounded-lg 
                                     bg-green-100 text-green-700">
                            ${suspensionRequest.trainee.status}
                        </span>
                    </div>
                    <div>
                        <p class="text-gray-500 text-xs mb-1">Country</p>
                        <p class="font-semibold text-gray-900">
                            ${suspensionRequest.trainee.residenceCountry}
                        </p>
                    </div>
                </div>
            </div>

            <!-- Course Info -->
            <div class="bg-gray-50 rounded-xl p-4">
                <p class="text-xs font-semibold text-gray-500 uppercase 
                           tracking-wider mb-3">Course Information</p>
                <div class="grid grid-cols-2 gap-4 text-sm">
                    <div>
                        <p class="text-gray-500 text-xs mb-1">Course Name</p>
                        <p class="font-semibold text-gray-900">
                            ${suspensionRequest.course.courseName}
                        </p>
                    </div>
                    <div>
                        <p class="text-gray-500 text-xs mb-1">Course Code</p>
                        <p class="font-mono font-semibold text-gray-900">
                            ${suspensionRequest.course.courseCode}
                        </p>
                    </div>
                </div>
            </div>

            <!-- Reason -->
            <div class="bg-orange-50 border border-orange-100 rounded-xl p-4">
                <p class="text-xs font-semibold text-orange-600 uppercase 
                           tracking-wider mb-2">Reason for Suspension</p>
                <p class="text-gray-700 text-sm leading-relaxed">
                    ${suspensionRequest.reason}
                </p>
            </div>
        </div>
    </div>

    <!-- Action Forms -->
    <div class="grid grid-cols-2 gap-4">

        <!-- Approve Form -->
        <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-6">
            <h3 class="font-bold text-green-700 mb-4 flex items-center gap-2">
                <i class="fa-solid fa-circle-check"></i> Approve Request
            </h3>
            <form action="${pageContext.request.contextPath}/admin/suspension/approve"
                  method="post">
                <input type="hidden" name="requestId" 
                       value="${suspensionRequest.requestId}"/>
                <div class="mb-4">
                    <label class="block text-xs font-semibold text-gray-700 mb-2">
                        Admin Note (optional)
                    </label>
                    <textarea name="adminNote" rows="3"
                              placeholder="Add a note for the trainee..."
                              class="w-full border border-gray-200 rounded-xl 
                                     px-3 py-2 text-sm outline-none resize-none 
                                     focus:border-green-400"></textarea>
                </div>
                <button type="submit"
                        class="w-full bg-green-600 hover:bg-green-700 text-white 
                               font-bold py-2.5 rounded-xl text-sm transition">
                    <i class="fa-solid fa-check mr-2"></i>Approve & Generate Letter
                </button>
            </form>
        </div>

        <!-- Reject Form -->
        <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-6">
            <h3 class="font-bold text-red-600 mb-4 flex items-center gap-2">
                <i class="fa-solid fa-circle-xmark"></i> Reject Request
            </h3>
            <form action="${pageContext.request.contextPath}/admin/suspension/reject"
                  method="post">
                <input type="hidden" name="requestId" 
                       value="${suspensionRequest.requestId}"/>
                <div class="mb-4">
                    <label class="block text-xs font-semibold text-gray-700 mb-2">
                        Reason for Rejection
                    </label>
                    <textarea name="adminNote" rows="3" required
                              placeholder="Explain why this request is rejected..."
                              class="w-full border border-gray-200 rounded-xl 
                                     px-3 py-2 text-sm outline-none resize-none 
                                     focus:border-red-400"></textarea>
                </div>
                <button type="submit"
                        class="w-full bg-red-500 hover:bg-red-600 text-white 
                               font-bold py-2.5 rounded-xl text-sm transition">
                    <i class="fa-solid fa-xmark mr-2"></i>Reject Request
                </button>
            </form>
        </div>
    </div>
</div>

</main>
<%@ include file="/WEB-INF/includes/footer.jsp" %>
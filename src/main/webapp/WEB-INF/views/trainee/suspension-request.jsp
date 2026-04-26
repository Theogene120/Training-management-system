<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<% request.setAttribute("pageTitle", "Request Suspension — TMS"); %>
<%@ include file="/WEB-INF/includes/header.jsp" %>
<%@ include file="/WEB-INF/includes/navbar.jsp" %>

<div class="mb-8">
    <a href="${pageContext.request.contextPath}/trainee/dashboard"
       class="text-sm text-primary-600 hover:text-primary-800 font-semibold
              flex items-center gap-1 mb-4 w-fit transition">
        <i class="fa-solid fa-arrow-left"></i> Back to Dashboard
    </a>
    <h1 class="text-2xl font-extrabold text-gray-900">
        <i class="fa-solid fa-hand text-orange-500 mr-2"></i>
        Request Course Suspension
    </h1>
    <p class="text-gray-500 text-sm mt-1">
        Submit a formal suspension request for review by the Administrator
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

<div class="max-w-2xl">

    <!-- Info Box -->
    <div class="bg-orange-50 border border-orange-200 rounded-2xl p-5 mb-6">
        <div class="flex items-start gap-3">
            <i class="fa-solid fa-circle-info text-orange-500 text-xl mt-0.5"></i>
            <div>
                <p class="font-bold text-orange-800 text-sm mb-1">
                    Before You Submit
                </p>
                <ul class="text-orange-700 text-xs space-y-1">
                    <li>• Your request will be reviewed by the Administrator</li>
                    <li>• You will receive a signed suspension letter if approved</li>
                    <li>• Your course access will be suspended upon approval</li>
                    <li>• Contact administration for reinstatement procedures</li>
                </ul>
            </div>
        </div>
    </div>

    <!-- Suspension Request Form -->
    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
        <div class="bg-gradient-to-r from-orange-500 to-orange-400 p-6">
            <div class="flex items-center gap-4">
                <div class="bg-white bg-opacity-20 w-14 h-14 rounded-2xl
                            flex items-center justify-center">
                    <i class="fa-solid fa-pause-circle text-white text-2xl"></i>
                </div>
                <div>
                    <h2 class="text-white font-bold text-xl">Suspension Request Form</h2>
                    <p class="text-orange-100 text-sm">
                        ${trainee.firstName} ${trainee.lastName}
                    </p>
                </div>
            </div>
        </div>

        <form action="${pageContext.request.contextPath}/trainee/suspension/request"
              method="post" class="p-6 space-y-5">

            <!-- Course Selection -->
            <div>
                <label class="block text-sm font-semibold text-gray-700 mb-2">
                    <i class="fa-solid fa-book-open text-primary-400 mr-1"></i>
                    Select Course
                </label>
                <select name="courseId" required
                        class="w-full border border-gray-200 rounded-xl px-4 py-3
                               text-sm outline-none focus:border-orange-400 bg-gray-50
                               focus:bg-white transition">
                    <option value="">-- Select the course you wish to suspend --</option>
                    <c:forEach var="course" items="${courses}">
                    <option value="${course.courseId}">
                        ${course.courseName} (${course.courseCode})
                    </option>
                    </c:forEach>
                </select>
            </div>

            <!-- Reason -->
            <div>
                <label class="block text-sm font-semibold text-gray-700 mb-2">
                    <i class="fa-solid fa-align-left text-primary-400 mr-1"></i>
                    Reason for Suspension
                    <span class="text-gray-400 font-normal">(required)</span>
                </label>
                <textarea name="reason" rows="5" required
                          placeholder="Please provide a detailed explanation for your suspension request. Include any relevant circumstances, dates, or supporting information..."
                          class="w-full border border-gray-200 rounded-xl px-4 py-3
                                 text-sm outline-none focus:border-orange-400 bg-gray-50
                                 focus:bg-white transition resize-none"></textarea>
                <p class="text-xs text-gray-400 mt-1">
                    Minimum 50 characters. Be specific and honest in your request.
                </p>
            </div>

            <!-- Declaration -->
            <div class="bg-gray-50 rounded-xl p-4">
                <label class="flex items-start gap-3 cursor-pointer">
                    <input type="checkbox" required
                           class="mt-0.5 text-orange-500 rounded"/>
                    <span class="text-sm text-gray-600 leading-relaxed">
                        I hereby declare that the information provided above is
                        accurate and true. I understand that submitting a false
                        suspension request may result in disciplinary action.
                    </span>
                </label>
            </div>

            <!-- Buttons -->
            <div class="flex gap-3 pt-2">
                <a href="${pageContext.request.contextPath}/trainee/dashboard"
                   class="flex-1 text-center border border-gray-200 text-gray-600
                          font-semibold py-3 rounded-xl text-sm hover:bg-gray-50 transition">
                    Cancel
                </a>
                <button type="submit"
                        onclick="return confirm('Submit your suspension request? The Administrator will review and respond.')"
                        class="flex-1 bg-orange-500 hover:bg-orange-600 text-white
                               font-bold py-3 rounded-xl text-sm transition shadow-md">
                    <i class="fa-solid fa-paper-plane mr-2"></i>Submit Request
                </button>
            </div>
        </form>
    </div>

    <!-- Trainee Info Card -->
    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-5 mt-4">
        <p class="text-xs font-semibold text-gray-500 uppercase tracking-wider mb-3">
            Your Information
        </p>
        <div class="grid grid-cols-2 gap-4 text-sm">
            <div>
                <p class="text-gray-400 text-xs">Full Name</p>
                <p class="font-semibold text-gray-900">
                    ${trainee.firstName} ${trainee.lastName}
                </p>
            </div>
            <div>
                <p class="text-gray-400 text-xs">Current Status</p>
                <span class="inline-block text-xs font-semibold px-2 py-1 rounded-lg
                    bg-green-100 text-green-700">
                    ${trainee.status}
                </span>
            </div>
            <div>
                <p class="text-gray-400 text-xs">Attendance Mode</p>
                <p class="font-semibold text-gray-900">${trainee.attendanceMode}</p>
            </div>
            <div>
                <p class="text-gray-400 text-xs">Country</p>
                <p class="font-semibold text-gray-900">${trainee.residenceCountry}</p>
            </div>
        </div>
    </div>
</div>

</main>
<%@ include file="/WEB-INF/includes/footer.jsp" %>

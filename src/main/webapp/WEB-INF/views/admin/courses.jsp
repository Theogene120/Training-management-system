<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<% request.setAttribute("pageTitle", "Manage Courses — TMS"); %>
<%@ include file="/WEB-INF/includes/header.jsp" %>
<%@ include file="/WEB-INF/includes/navbar.jsp" %>

<div class="mb-8 flex items-center justify-between">
    <div>
        <h1 class="text-2xl font-extrabold text-gray-900">
            <i class="fa-solid fa-book-open text-primary-600 mr-2"></i>
            Manage Courses
        </h1>
        <p class="text-gray-500 text-sm mt-1">Create and manage training courses</p>
    </div>
    <button onclick="document.getElementById('addCourseModal').classList.remove('hidden')"
            class="bg-primary-700 hover:bg-primary-800 text-white font-semibold 
                   px-5 py-2.5 rounded-xl text-sm transition shadow-md flex 
                   items-center gap-2">
        <i class="fa-solid fa-plus"></i> Add Course
    </button>
</div>

<!-- Alerts -->
<% if (request.getAttribute("success") != null) { %>
<div class="bg-green-50 border border-green-200 text-green-700 rounded-xl 
            p-4 mb-6 flex items-center gap-3 auto-hide">
    <i class="fa-solid fa-circle-check text-green-500"></i>
    <span class="text-sm"><%= request.getAttribute("success") %></span>
</div>
<% } %>

<!-- Courses Table -->
<div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
    <div class="overflow-x-auto">
        <table class="w-full text-sm">
            <thead class="bg-gray-50">
                <tr>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Code</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Course Name</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Hours</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Fee</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Instructor</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Status</th>
                    <th class="text-left px-6 py-3 text-xs font-semibold 
                               text-gray-500 uppercase tracking-wider">Actions</th>
                </tr>
            </thead>
            <tbody class="divide-y divide-gray-50">
                <c:forEach var="course" items="${courses}">
                <tr class="hover:bg-gray-50 transition">
                    <td class="px-6 py-4">
                        <span class="font-mono text-xs bg-gray-100 text-gray-700 
                                     px-2 py-1 rounded-lg">
                            ${course.courseCode}
                        </span>
                    </td>
                    <td class="px-6 py-4">
                        <p class="font-medium text-gray-900">${course.courseName}</p>
                        <p class="text-xs text-gray-400 mt-0.5 line-clamp-1">
                            ${course.summary}
                        </p>
                    </td>
                    <td class="px-6 py-4 text-gray-600">
                        ${course.courseLengthHours}h
                    </td>
                    <td class="px-6 py-4 font-semibold text-gray-900">
                        $${course.fee}
                    </td>
                    <td class="px-6 py-4 text-gray-500">
                        <c:choose>
                            <c:when test="${not empty course.instructor}">
                                ${course.instructor.firstName} 
                                ${course.instructor.lastName}
                            </c:when>
                            <c:otherwise>
                                <span class="text-orange-500 text-xs">
                                    Not assigned
                                </span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td class="px-6 py-4">
                        <span class="text-xs font-semibold px-3 py-1 rounded-full
                            ${course.status == 'NOT_STARTED' ? 
                              'bg-gray-100 text-gray-600' :
                              course.status == 'ONGOING' ? 
                              'bg-green-100 text-green-700' :
                              'bg-blue-100 text-blue-700'}">
                            ${course.status}
                        </span>
                    </td>
                    <td class="px-6 py-4">
                        <form action="${pageContext.request.contextPath}/admin/courses/delete"
                              method="post" class="inline">
                            <input type="hidden" name="courseId" 
                                   value="${course.courseId}"/>
                            <button type="submit"
                                    onclick="return confirmDelete('Delete this course?')"
                                    class="text-red-500 hover:text-red-700 
                                           transition text-xs font-semibold">
                                <i class="fa-solid fa-trash mr-1"></i>Delete
                            </button>
                        </form>
                    </td>
                </tr>
                </c:forEach>
                <c:if test="${empty courses}">
                <tr>
                    <td colspan="7" class="px-6 py-12 text-center 
                                           text-gray-400 text-sm">
                        <i class="fa-solid fa-book text-3xl mb-3 block"></i>
                        No courses created yet.
                    </td>
                </tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>

<!-- Add Course Modal -->
<div id="addCourseModal" 
     class="hidden fixed inset-0 bg-black bg-opacity-50 z-50 
            flex items-center justify-center p-4">
    <div class="bg-white rounded-3xl shadow-2xl w-full max-w-lg 
                max-h-screen overflow-y-auto">
        <div class="p-6 border-b border-gray-100 flex items-center justify-between">
            <h3 class="text-lg font-bold text-gray-900">
                <i class="fa-solid fa-book-medical text-primary-600 mr-2"></i>
                Add New Course
            </h3>
            <button onclick="document.getElementById('addCourseModal').classList.add('hidden')"
                    class="text-gray-400 hover:text-gray-600 transition">
                <i class="fa-solid fa-xmark text-xl"></i>
            </button>
        </div>
        <form action="${pageContext.request.contextPath}/admin/courses/add"
              method="post" class="p-6 space-y-4">
            <div class="grid grid-cols-2 gap-4">
                <div>
                    <label class="block text-xs font-semibold text-gray-700 mb-1">
                        Course Code
                    </label>
                    <input type="text" name="courseCode" required
                           placeholder="e.g. WD101"
                           class="w-full border border-gray-200 rounded-xl 
                                  px-4 py-2.5 text-sm outline-none focus:border-primary-500"/>
                </div>
                <div>
                    <label class="block text-xs font-semibold text-gray-700 mb-1">
                        Length (Hours)
                    </label>
                    <input type="number" name="courseLengthHours" required
                           min="1" placeholder="e.g. 40"
                           class="w-full border border-gray-200 rounded-xl 
                                  px-4 py-2.5 text-sm outline-none focus:border-primary-500"/>
                </div>
            </div>
            <div>
                <label class="block text-xs font-semibold text-gray-700 mb-1">
                    Course Name
                </label>
                <input type="text" name="courseName" required
                       placeholder="Full course name"
                       class="w-full border border-gray-200 rounded-xl 
                              px-4 py-2.5 text-sm outline-none focus:border-primary-500"/>
            </div>
            <div>
                <label class="block text-xs font-semibold text-gray-700 mb-1">
                    Fee ($)
                </label>
                <input type="number" name="fee" required min="0" step="0.01"
                       placeholder="e.g. 299.99"
                       class="w-full border border-gray-200 rounded-xl 
                              px-4 py-2.5 text-sm outline-none focus:border-primary-500"/>
            </div>
            <div>
                <label class="block text-xs font-semibold text-gray-700 mb-1">
                    Assign Instructor
                </label>
                <select name="instructorId"
                        class="w-full border border-gray-200 rounded-xl 
                               px-4 py-2.5 text-sm outline-none focus:border-primary-500">
                    <option value="">Select instructor (optional)</option>
                    <c:forEach var="instructor" items="${instructors}">
                    <option value="${instructor.instructorId}">
                        ${instructor.firstName} ${instructor.lastName}
                    </option>
                    </c:forEach>
                </select>
            </div>
            <div>
                <label class="block text-xs font-semibold text-gray-700 mb-1">
                    Course Summary
                </label>
                <textarea name="summary" rows="3"
                          placeholder="Brief description of the course..."
                          class="w-full border border-gray-200 rounded-xl 
                                 px-4 py-2.5 text-sm outline-none 
                                 focus:border-primary-500 resize-none"></textarea>
            </div>
            <div class="flex gap-3 pt-2">
                <button type="button"
                        onclick="document.getElementById('addCourseModal').classList.add('hidden')"
                        class="flex-1 border border-gray-200 text-gray-600 
                               font-semibold py-2.5 rounded-xl text-sm 
                               hover:bg-gray-50 transition">
                    Cancel
                </button>
                <button type="submit"
                        class="flex-1 bg-primary-700 hover:bg-primary-800 
                               text-white font-bold py-2.5 rounded-xl text-sm transition">
                    Create Course
                </button>
            </div>
        </form>
    </div>
</div>

</main>
<%@ include file="/WEB-INF/includes/footer.jsp" %>
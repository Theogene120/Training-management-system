<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<% request.setAttribute("pageTitle", "My Courses — TMS"); %>
<%@ include file="/WEB-INF/includes/header.jsp" %>
<%@ include file="/WEB-INF/includes/navbar.jsp" %>

<div class="mb-8">
    <h1 class="text-2xl font-extrabold text-gray-900">
        <i class="fa-solid fa-book-open text-primary-600 mr-2"></i>
        My Courses
    </h1>
    <p class="text-gray-500 text-sm mt-1">
        Manage your course content, units and materials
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

<div class="grid md:grid-cols-4 gap-6">

    <!-- Courses Sidebar -->
    <div class="md:col-span-1">
        <div class="bg-white rounded-2xl shadow-sm border border-gray-100  
                    overflow-hidden">
            <div class="p-4 border-b border-gray-100">
                <h2 class="font-bold text-gray-900 text-sm">
                    <i class="fa-solid fa-list text-primary-600 mr-1"></i>
                    Courses
                </h2>
            </div>
            <div class="divide-y divide-gray-50">
                <c:forEach var="course" items="${courses}">
                <a href="${pageContext.request.contextPath}/instructor/courses?courseId=${course.courseId}"
                   class="block p-4 hover:bg-gray-50 transition 
                          ${selectedCourse.courseId == course.courseId ? 
                            'bg-primary-50 border-r-2 border-primary-500' : ''}">
                    <p class="font-semibold text-sm text-gray-900 line-clamp-1">
                        ${course.courseName}
                    </p>
                    <p class="text-xs text-gray-400 mt-0.5">${course.courseCode}</p>
                </a>
                </c:forEach>
                <c:if test="${empty courses}">
                <div class="p-6 text-center text-gray-400 text-sm">
                    No courses assigned.
                </div>
                </c:if>
            </div>
        </div>
    </div>

    <!-- Course Content -->
    <div class="md:col-span-3">
        <c:choose>
            <c:when test="${not empty selectedCourse}">

                <!-- Course Header -->
                <div class="bg-gradient-to-r from-primary-700 to-primary-500 
                            rounded-2xl p-6 text-white mb-6">
                    <h2 class="text-xl font-bold">${selectedCourse.courseName}</h2>
                    <p class="text-primary-200 text-sm mt-1">
                        ${selectedCourse.courseCode} · 
                        ${selectedCourse.courseLengthHours} hours · 
                        $${selectedCourse.fee}
                    </p>
                    <p class="text-primary-100 text-sm mt-2 line-clamp-2">
                        ${selectedCourse.summary}
                    </p>
                </div>

                <!-- Add Unit Form -->
                <div class="bg-white rounded-2xl shadow-sm border border-gray-100 
                            p-6 mb-6">
                    <h3 class="font-bold text-gray-900 mb-4">
                        <i class="fa-solid fa-plus-circle text-primary-600 mr-2"></i>
                        Add New Unit
                    </h3>
                    <form action="${pageContext.request.contextPath}/instructor/courses/unit/add"
                          method="post" class="grid md:grid-cols-3 gap-4">
                        <input type="hidden" name="courseId" 
                               value="${selectedCourse.courseId}"/>
                        <div>
                            <label class="block text-xs font-semibold 
                                         text-gray-700 mb-1">Unit Number</label>
                            <input type="number" name="unitNumber" required min="1"
                                   class="w-full border border-gray-200 rounded-xl 
                                          px-4 py-2.5 text-sm outline-none 
                                          focus:border-primary-500"/>
                        </div>
                        <div>
                            <label class="block text-xs font-semibold 
                                         text-gray-700 mb-1">Unit Title</label>
                            <input type="text" name="unitTitle" required
                                   placeholder="e.g. Introduction to HTML"
                                   class="w-full border border-gray-200 rounded-xl 
                                          px-4 py-2.5 text-sm outline-none 
                                          focus:border-primary-500"/>
                        </div>
                        <div class="flex items-end">
                            <button type="submit"
                                    class="w-full bg-primary-700 hover:bg-primary-800 
                                           text-white font-bold py-2.5 rounded-xl 
                                           text-sm transition">
                                <i class="fa-solid fa-plus mr-1"></i> Add Unit
                            </button>
                        </div>
                        <div class="md:col-span-3">
                            <label class="block text-xs font-semibold 
                                         text-gray-700 mb-1">Description</label>
                            <textarea name="unitDescription" rows="2"
                                      placeholder="Unit description..."
                                      class="w-full border border-gray-200 rounded-xl 
                                             px-4 py-2.5 text-sm outline-none 
                                             focus:border-primary-500 resize-none">
                            </textarea>
                        </div>
                    </form>
                </div>

                <!-- Units List -->
                <div class="space-y-4">
                    <c:forEach var="unit" items="${units}">
                    <div class="bg-white rounded-2xl shadow-sm border 
                                border-gray-100 overflow-hidden">
                        <div class="p-5 border-b border-gray-50 flex items-center 
                                    justify-between">
                            <div>
                                <h4 class="font-bold text-gray-900">
                                    Unit ${unit.unitNumber}: ${unit.unitTitle}
                                </h4>
                                <p class="text-xs text-gray-400 mt-0.5">
                                    ${unit.unitDescription}
                                </p>
                            </div>
                        </div>

                        <!-- Upload Material -->
                        <div class="p-5">
                            <form action="${pageContext.request.contextPath}/instructor/courses/material/upload"
                                  method="post" enctype="multipart/form-data"
                                  class="flex items-end gap-3">
                                <input type="hidden" name="unitId" 
                                       value="${unit.unitId}"/>
                                <input type="hidden" name="courseId" 
                                       value="${selectedCourse.courseId}"/>
                                <div class="flex-1">
                                    <label class="block text-xs font-semibold 
                                                 text-gray-700 mb-1">
                                        Material Title
                                    </label>
                                    <input type="text" name="title" required
                                           placeholder="e.g. Lecture Slides Week 1"
                                           class="w-full border border-gray-200 
                                                  rounded-xl px-3 py-2 text-sm 
                                                  outline-none focus:border-primary-500"/>
                                </div>
                                <div class="flex-1">
                                    <label class="block text-xs font-semibold 
                                                 text-gray-700 mb-1">File</label>
                                    <input type="file" name="materialFile" required
                                           class="text-xs text-gray-500 
                                                  file:mr-2 file:py-2 file:px-3 
                                                  file:rounded-lg file:border-0 
                                                  file:text-xs file:bg-primary-50 
                                                  file:text-primary-700"/>
                                </div>
                                <button type="submit"
                                        class="bg-green-600 hover:bg-green-700 
                                               text-white font-semibold px-4 py-2 
                                               rounded-xl text-xs transition">
                                    <i class="fa-solid fa-upload mr-1"></i>Upload
                                </button>
                            </form>
                        </div>
                    </div>
                    </c:forEach>

                    <c:if test="${empty units}">
                    <div class="bg-white rounded-2xl p-12 text-center 
                                border border-gray-100">
                        <i class="fa-solid fa-layer-group text-3xl 
                                  text-gray-300 mb-3 block"></i>
                        <p class="text-gray-400 text-sm">
                            No units added yet. Add your first unit above.
                        </p>
                    </div>
                    </c:if>
                </div>
            </c:when>
            <c:otherwise>
                <div class="bg-white rounded-2xl p-16 text-center 
                            border border-gray-100 shadow-sm">
                    <i class="fa-solid fa-hand-pointer text-5xl 
                              text-gray-300 mb-4 block"></i>
                    <h3 class="text-lg font-bold text-gray-500 mb-2">
                        Select a Course
                    </h3>
                    <p class="text-gray-400 text-sm">
                        Click on a course from the left panel to manage its content.
                    </p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

</main>
<%@ include file="/WEB-INF/includes/footer.jsp" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<% request.setAttribute("pageTitle", "Course Materials — TMS"); %>
<%@ include file="/WEB-INF/includes/header.jsp" %>
<%@ include file="/WEB-INF/includes/navbar.jsp" %>

<div class="mb-8">
    <a href="${pageContext.request.contextPath}/trainee/dashboard"
       class="text-sm text-primary-600 hover:text-primary-800 font-semibold 
              flex items-center gap-1 mb-4 w-fit transition">
        <i class="fa-solid fa-arrow-left"></i> Back to Dashboard
    </a>
    <h1 class="text-2xl font-extrabold text-gray-900">
        <i class="fa-solid fa-folder-open text-primary-600 mr-2"></i>
        Course Materials
    </h1>
    <c:if test="${not empty course}">
    <p class="text-gray-500 text-sm mt-1">
        ${course.courseName} — ${course.courseCode}
    </p>
    </c:if>
</div>

<!-- Alerts -->
<% if (request.getAttribute("error") != null) { %>
<div class="bg-red-50 border border-red-200 text-red-700 rounded-xl 
            p-4 mb-6 flex items-center gap-3">
    <i class="fa-solid fa-circle-exclamation text-red-500"></i>
    <span class="text-sm"><%= request.getAttribute("error") %></span>
</div>
<% } %>

<c:if test="${not empty units}">
<div class="space-y-6">
    <c:forEach var="unit" items="${units}">
    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 
                overflow-hidden">
        <!-- Unit Header -->
        <div class="bg-gradient-to-r from-primary-700 to-primary-600 p-5">
            <h2 class="font-bold text-white">
                Unit ${unit.unitNumber}: ${unit.unitTitle}
            </h2>
            <p class="text-primary-200 text-xs mt-1">${unit.unitDescription}</p>
        </div>

        <!-- Materials List -->
        <div class="p-5">
            <c:choose>
                <c:when test="${not empty unit.materials}">
                <div class="space-y-3">
                    <c:forEach var="material" items="${unit.materials}">
                    <div class="flex items-center justify-between p-3 
                                bg-gray-50 rounded-xl hover:bg-gray-100 transition">
                        <div class="flex items-center gap-3">
                            <div class="bg-primary-100 w-9 h-9 rounded-lg flex 
                                        items-center justify-center">
                                <i class="fa-solid fa-file text-primary-600 text-sm"></i>
                            </div>
                            <div>
                                <p class="font-semibold text-gray-900 text-sm">
                                    ${material.title}
                                </p>
                                <p class="text-xs text-gray-400">
                                    ${material.fileType} · 
                                    Uploaded ${material.uploadedAt}
                                </p>
                            </div>
                        </div>
                        <a href="${material.filePath}" target="_blank"
                           class="bg-primary-50 hover:bg-primary-100 
                                  text-primary-700 font-semibold px-4 py-2 
                                  rounded-lg text-xs transition flex items-center gap-1">
                            <i class="fa-solid fa-download"></i> Download
                        </a>
                    </div>
                    </c:forEach>
                </div>
                </c:when>
                <c:otherwise>
                <div class="text-center py-8 text-gray-400">
                    <i class="fa-solid fa-folder-open text-2xl mb-2 block"></i>
                    <p class="text-sm">No materials uploaded for this unit yet.</p>
                </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
    </c:forEach>
</div>
</c:if>

<c:if test="${empty units}">
<div class="bg-white rounded-2xl p-12 text-center border border-gray-100">
    <i class="fa-solid fa-folder text-4xl text-gray-300 mb-4 block"></i>
    <p class="text-gray-400 text-sm">No course content available yet.</p>
</div>
</c:if>

</main>
<%@ include file="/WEB-INF/includes/footer.jsp" %>
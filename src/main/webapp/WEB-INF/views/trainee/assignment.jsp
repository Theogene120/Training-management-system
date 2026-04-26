<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<% request.setAttribute("pageTitle", "Assignment — TMS"); %>
<%@ include file="/WEB-INF/includes/header.jsp" %>
<%@ include file="/WEB-INF/includes/navbar.jsp" %>

<div class="mb-8">
    <a href="${pageContext.request.contextPath}/trainee/dashboard"
       class="text-sm text-primary-600 hover:text-primary-800 font-semibold 
              flex items-center gap-1 mb-4 w-fit transition">
        <i class="fa-solid fa-arrow-left"></i> Back to Dashboard
    </a>
    <h1 class="text-2xl font-extrabold text-gray-900">
        <i class="fa-solid fa-file-lines text-primary-600 mr-2"></i>
        ${assignment.title}
    </h1>
    <p class="text-gray-500 text-sm mt-1">
        Due: ${assignment.dueDate}
    </p>
</div>

<div class="max-w-2xl">

    <!-- Assignment Details -->
    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 
                overflow-hidden mb-6">
        <div class="bg-gradient-to-r from-primary-700 to-primary-500 p-6">
            <h2 class="font-bold text-white text-xl">${assignment.title}</h2>
            <p class="text-primary-200 text-sm mt-1">
                Due Date: ${assignment.dueDate}
            </p>
        </div>
        <div class="p-6 space-y-5">
            <div>
                <h3 class="font-bold text-gray-900 mb-2 text-sm">
                    <i class="fa-solid fa-align-left text-primary-400 mr-1"></i>
                    Description
                </h3>
                <p class="text-gray-600 text-sm leading-relaxed">
                    ${assignment.description}
                </p>
            </div>
            <div class="border-t border-gray-100 pt-5">
                <h3 class="font-bold text-gray-900 mb-2 text-sm">
                    <i class="fa-solid fa-list-check text-primary-400 mr-1"></i>
                    Instructions
                </h3>
                <p class="text-gray-600 text-sm leading-relaxed">
                    ${assignment.instructions}
                </p>
            </div>

            <!-- Download Instructions File -->
            <c:if test="${not empty assignment.instructionFile}">
            <div class="border-t border-gray-100 pt-5">
                <a href="${assignment.instructionFile}" target="_blank"
                   class="inline-flex items-center gap-2 bg-primary-50 
                          hover:bg-primary-100 text-primary-700 font-semibold 
                          px-4 py-2.5 rounded-xl text-sm transition">
                    <i class="fa-solid fa-download"></i>
                    Download Assignment Brief
                </a>
            </div>
            </c:if>
        </div>
    </div>

    <!-- Submission Form -->
    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-6">
        <h3 class="font-bold text-gray-900 mb-5">
            <i class="fa-solid fa-upload text-primary-600 mr-2"></i>
            Submit Your Work
        </h3>
        <form action="${pageContext.request.contextPath}/trainee/assignment"
              method="post" enctype="multipart/form-data">
            <input type="hidden" name="assignmentId" 
                   value="${assignment.assignmentId}"/>
            <div class="mb-5">
                <label class="block text-sm font-semibold text-gray-700 mb-2">
                    Upload File
                    <span class="text-gray-400 font-normal">(Max 5MB)</span>
                </label>
                <div class="border-2 border-dashed border-gray-200 rounded-xl 
                            p-8 text-center hover:border-primary-300 transition">
                    <i class="fa-solid fa-cloud-arrow-up text-3xl 
                              text-gray-300 mb-3 block"></i>
                    <input type="file" name="submissionFile" required
                           class="text-sm text-gray-500 file:mr-3 file:py-2 
                                  file:px-4 file:rounded-lg file:border-0 
                                  file:text-sm file:font-semibold file:bg-primary-50 
                                  file:text-primary-700 hover:file:bg-primary-100"/>
                    <p class="text-xs text-gray-400 mt-2">
                        Supported: PDF, DOC, DOCX, PPT
                    </p>
                </div>
            </div>
            <button type="submit"
                    onclick="return confirm('Submit your assignment? Make sure your work is complete.')"
                    class="w-full bg-primary-700 hover:bg-primary-800 text-white 
                           font-bold py-3.5 rounded-xl transition shadow-md text-sm">
                <i class="fa-solid fa-paper-plane mr-2"></i>Submit Assignment
            </button>
        </form>
    </div>
</div>

</main>
<%@ include file="/WEB-INF/includes/footer.jsp" %>
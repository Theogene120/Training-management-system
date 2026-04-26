<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<% request.setAttribute("pageTitle", "My Certificates — TMS"); %>
<%@ include file="/WEB-INF/includes/header.jsp" %>
<%@ include file="/WEB-INF/includes/navbar.jsp" %>

<div class="mb-8">
    <h1 class="text-2xl font-extrabold text-gray-900">
        <i class="fa-solid fa-certificate text-primary-600 mr-2"></i>
        My Certificates
    </h1>
    <p class="text-gray-500 text-sm mt-1">
        Download your earned course completion certificates
    </p>
</div>

<c:choose>
    <c:when test="${not empty certificates}">
    <div class="grid md:grid-cols-3 gap-6">
        <c:forEach var="cert" items="${certificates}">
        <div class="card-hover bg-white rounded-2xl shadow-sm border 
                    border-gray-100 overflow-hidden">
            <!-- Certificate Visual -->
            <div class="bg-gradient-to-br from-yellow-400 to-yellow-600 
                        p-8 text-center">
                <i class="fa-solid fa-certificate text-white text-5xl mb-3 block"></i>
                <p class="text-yellow-100 text-xs font-semibold uppercase 
                           tracking-widest">Certificate of Completion</p>
            </div>

            <div class="p-6">
                <h3 class="font-bold text-gray-900 text-lg mb-1">
                    ${cert.enrollment.course.courseName}
                </h3>
                <p class="text-gray-500 text-xs mb-1">
                    ${cert.enrollment.course.courseCode}
                </p>
                <p class="text-gray-400 text-xs mb-4">
                    <i class="fa-solid fa-calendar mr-1"></i>
                    Issued: ${cert.issueDate}
                </p>

                <c:choose>
                    <c:when test="${not empty cert.filePath}">
                    <a href="${pageContext.request.contextPath}/trainee/certificate/download?certificateId=${cert.certificateId}"
                       class="block w-full text-center bg-yellow-500 
                              hover:bg-yellow-600 text-white font-bold py-2.5 
                              rounded-xl text-sm transition">
                        <i class="fa-solid fa-download mr-2"></i>Download PDF
                    </a>
                    </c:when>
                    <c:otherwise>
                    <button disabled
                            class="block w-full text-center bg-gray-100 
                                   text-gray-400 font-bold py-2.5 rounded-xl 
                                   text-sm cursor-not-allowed">
                        <i class="fa-solid fa-hourglass mr-2"></i>Generating...
                    </button>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
        </c:forEach>
    </div>
    </c:when>
    <c:otherwise>
    <div class="bg-white rounded-2xl p-16 text-center border border-gray-100 
                shadow-sm">
        <i class="fa-solid fa-certificate text-6xl text-gray-200 mb-6 block"></i>
        <h3 class="text-xl font-bold text-gray-400 mb-2">
            No Certificates Yet
        </h3>
        <p class="text-gray-400 text-sm max-w-sm mx-auto mb-6">
            Complete a course to earn your certificate. 
            Keep learning and you'll get there!
        </p>
        <a href="${pageContext.request.contextPath}/trainee/courses"
           class="bg-primary-700 text-white font-bold px-8 py-3 rounded-xl 
                  text-sm hover:bg-primary-800 transition">
            Browse Courses
        </a>
    </div>
    </c:otherwise>
</c:choose>

</main>
<%@ include file="/WEB-INF/includes/footer.jsp" %>
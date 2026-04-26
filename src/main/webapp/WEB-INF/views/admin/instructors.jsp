<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<% request.setAttribute("pageTitle", "Manage Instructors — TMS"); %>
<%@ include file="/WEB-INF/includes/header.jsp" %>
<%@ include file="/WEB-INF/includes/navbar.jsp" %>

<div class="mb-8 flex items-center justify-between">
    <div>
        <h1 class="text-2xl font-extrabold text-gray-900">
            <i class="fa-solid fa-chalkboard-user text-primary-600 mr-2"></i>
            Manage Instructors
        </h1>
        <p class="text-gray-500 text-sm mt-1">
            Register and manage system instructors
        </p>
    </div>
    <button onclick="document.getElementById('addModal').classList.remove('hidden')"
            class="bg-primary-700 hover:bg-primary-800 text-white font-semibold 
                   px-5 py-2.5 rounded-xl text-sm transition shadow-md flex 
                   items-center gap-2">
        <i class="fa-solid fa-plus"></i> Add Instructor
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
<% if (request.getAttribute("error") != null) { %>
<div class="bg-red-50 border border-red-200 text-red-700 rounded-xl 
            p-4 mb-6 flex items-center gap-3 auto-hide">
    <i class="fa-solid fa-circle-exclamation text-red-500"></i>
    <span class="text-sm"><%= request.getAttribute("error") %></span>
</div>
<% } %>

<!-- Instructors Grid -->
<div class="grid md:grid-cols-3 gap-6 mb-8">
    <c:forEach var="instructor" items="${instructors}">
    <div class="card-hover bg-white rounded-2xl shadow-sm border 
                border-gray-100 overflow-hidden">
        <!-- Card Header -->
        <div class="bg-gradient-to-r from-primary-700 to-primary-500 
                    p-6 text-center">
            <c:choose>
                <c:when test="${not empty instructor.photograph}">
                    <img src="${instructor.photograph}" alt=""
                         class="w-20 h-20 rounded-full object-cover 
                                border-4 border-white mx-auto mb-3"/>
                </c:when>
                <c:otherwise>
                    <div class="w-20 h-20 rounded-full bg-white bg-opacity-20 
                                flex items-center justify-center mx-auto mb-3 
                                border-4 border-white">
                        <i class="fa-solid fa-user text-white text-3xl"></i>
                    </div>
                </c:otherwise>
            </c:choose>
            <h3 class="font-bold text-white text-lg">
                ${instructor.firstName} ${instructor.lastName}
            </h3>
            <p class="text-primary-200 text-sm">${instructor.fieldOfInterest}</p>
        </div>
        <!-- Card Body -->
        <div class="p-5">
            <div class="space-y-2 text-sm mb-4">
                <div class="flex items-center gap-2 text-gray-600">
                    <i class="fa-solid fa-envelope text-primary-400 w-4"></i>
                    ${instructor.user.email}
                </div>
                <div class="flex items-center gap-2 text-gray-600">
                    <i class="fa-solid fa-location-dot text-primary-400 w-4"></i>
                    ${instructor.residenceCountry}
                </div>
                <c:if test="${not empty instructor.biography}">
                <div class="flex items-start gap-2 text-gray-500 text-xs">
                    <i class="fa-solid fa-quote-left text-primary-300 w-4 mt-0.5"></i>
                    <span class="line-clamp-2">${instructor.biography}</span>
                </div>
                </c:if>
            </div>
            <!-- Actions -->
            <div class="flex gap-2">
                <form action="${pageContext.request.contextPath}/admin/instructors"
                      method="post" class="flex-1">
                    <input type="hidden" name="action" value="deleteInstructor"/>
                    <input type="hidden" name="instructorId" 
                           value="${instructor.instructorId}"/>
                    <button type="submit"
                            onclick="return confirmDelete('Delete this instructor?')"
                            class="w-full bg-red-50 hover:bg-red-100 text-red-600 
                                   font-semibold py-2 rounded-xl text-xs transition">
                        <i class="fa-solid fa-trash mr-1"></i> Delete
                    </button>
                </form>
            </div>
        </div>
    </div>
    </c:forEach>

    <c:if test="${empty instructors}">
    <div class="col-span-3 bg-white rounded-2xl p-12 text-center 
                border border-gray-100">
        <i class="fa-solid fa-chalkboard-user text-4xl text-gray-300 mb-4 block"></i>
        <p class="text-gray-400 text-sm">No instructors registered yet.</p>
        <button onclick="document.getElementById('addModal').classList.remove('hidden')"
                class="mt-4 bg-primary-700 text-white px-6 py-2.5 rounded-xl 
                       text-sm font-semibold hover:bg-primary-800 transition">
            Add First Instructor
        </button>
    </div>
    </c:if>
</div>

<!-- Add Instructor Modal -->
<div id="addModal" class="hidden fixed inset-0 bg-black bg-opacity-50 
                           z-50 flex items-center justify-center p-4">
    <div class="bg-white rounded-3xl shadow-2xl w-full max-w-lg 
                max-h-screen overflow-y-auto">
        <div class="p-6 border-b border-gray-100 flex items-center justify-between">
            <h3 class="text-lg font-bold text-gray-900">
                <i class="fa-solid fa-user-plus text-primary-600 mr-2"></i>
                Add New Instructor
            </h3>
            <button onclick="document.getElementById('addModal').classList.add('hidden')"
                    class="text-gray-400 hover:text-gray-600 transition">
                <i class="fa-solid fa-xmark text-xl"></i>
            </button>
        </div>
        <form action="${pageContext.request.contextPath}/admin/instructors"
              method="post" enctype="multipart/form-data" class="p-6 space-y-4">
            <input type="hidden" name="action" value="addInstructor"/>
            <div class="grid grid-cols-2 gap-4">
                <div>
                    <label class="block text-xs font-semibold text-gray-700 mb-1">
                        First Name
                    </label>
                    <input type="text" name="firstName" required
                           class="w-full border border-gray-200 rounded-xl 
                                  px-4 py-2.5 text-sm outline-none focus:border-primary-500"/>
                </div>
                <div>
                    <label class="block text-xs font-semibold text-gray-700 mb-1">
                        Last Name
                    </label>
                    <input type="text" name="lastName" required
                           class="w-full border border-gray-200 rounded-xl 
                                  px-4 py-2.5 text-sm outline-none focus:border-primary-500"/>
                </div>
            </div>
            <div>
                <label class="block text-xs font-semibold text-gray-700 mb-1">
                    Email Address
                </label>
                <input type="email" name="email" required
                       class="w-full border border-gray-200 rounded-xl 
                              px-4 py-2.5 text-sm outline-none focus:border-primary-500"/>
            </div>
            <div>
                <label class="block text-xs font-semibold text-gray-700 mb-1">
                    Password
                </label>
                <input type="password" name="password" required
                       class="w-full border border-gray-200 rounded-xl 
                              px-4 py-2.5 text-sm outline-none focus:border-primary-500"/>
            </div>
            <div>
                <label class="block text-xs font-semibold text-gray-700 mb-1">
                    Field of Interest
                </label>
                <input type="text" name="fieldOfInterest" required
                       placeholder="e.g. Web Development, Data Science"
                       class="w-full border border-gray-200 rounded-xl 
                              px-4 py-2.5 text-sm outline-none focus:border-primary-500"/>
            </div>
            <div>
                <label class="block text-xs font-semibold text-gray-700 mb-1">
                    Country of Residence
                </label>
                <input type="text" name="residenceCountry" required
                       class="w-full border border-gray-200 rounded-xl 
                              px-4 py-2.5 text-sm outline-none focus:border-primary-500"/>
            </div>
            <div>
                <label class="block text-xs font-semibold text-gray-700 mb-1">
                    Biography
                </label>
                <textarea name="biography" rows="3"
                          placeholder="Short biography..."
                          class="w-full border border-gray-200 rounded-xl 
                                 px-4 py-2.5 text-sm outline-none 
                                 focus:border-primary-500 resize-none"></textarea>
            </div>
            <div>
                <label class="block text-xs font-semibold text-gray-700 mb-1">
                    Photograph
                </label>
                <input type="file" name="photograph" accept="image/*"
                       class="text-sm text-gray-500 file:mr-3 file:py-2 
                              file:px-4 file:rounded-lg file:border-0 
                              file:text-xs file:font-semibold file:bg-primary-50 
                              file:text-primary-700"/>
            </div>
            <div class="flex gap-3 pt-2">
                <button type="button"
                        onclick="document.getElementById('addModal').classList.add('hidden')"
                        class="flex-1 border border-gray-200 text-gray-600 
                               font-semibold py-2.5 rounded-xl text-sm 
                               hover:bg-gray-50 transition">
                    Cancel
                </button>
                <button type="submit"
                        class="flex-1 bg-primary-700 hover:bg-primary-800 
                               text-white font-bold py-2.5 rounded-xl 
                               text-sm transition">
                    Add Instructor
                </button>
            </div>
        </form>
    </div>
</div>

</main>
<%@ include file="/WEB-INF/includes/footer.jsp" %>
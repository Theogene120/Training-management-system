<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<% request.setAttribute("pageTitle", "Discussion Forum — TMS"); %>
<%@ include file="/WEB-INF/includes/header.jsp" %>
<%@ include file="/WEB-INF/includes/navbar.jsp" %>

<div class="mb-8 flex items-center justify-between">
    <div>
        <h1 class="text-2xl font-extrabold text-gray-900">
            <i class="fa-solid fa-comments text-primary-600 mr-2"></i>
            Discussion Forum
        </h1>
        <p class="text-gray-500 text-sm mt-1">
            <c:if test="${not empty course}">
                ${course.courseName} — Ask questions and share ideas
            </c:if>
        </p>
    </div>
    <c:if test="${not empty course}">
    <button onclick="document.getElementById('newPostModal')
                     .classList.remove('hidden')"
            class="bg-primary-700 hover:bg-primary-800 text-white font-semibold 
                   px-5 py-2.5 rounded-xl text-sm transition shadow-md 
                   flex items-center gap-2">
        <i class="fa-solid fa-plus"></i> New Post
    </button>
    </c:if>
</div>

<!-- Course Selector -->
<c:if test="${empty course}">
<div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-6 mb-6">
    <p class="text-sm text-gray-500 mb-3">Select a course to view its forum:</p>
    <div class="flex gap-3 flex-wrap">
        <%-- Course links would be dynamically generated --%>
        <p class="text-gray-400 text-sm">
            Please access the forum from your course page.
        </p>
    </div>
</div>
</c:if>

<c:if test="${not empty course}">
<div class="grid md:grid-cols-3 gap-6">

    <!-- Posts List -->
    <div class="md:col-span-2 space-y-4">
        <c:choose>
            <c:when test="${not empty posts}">
                <c:forEach var="post" items="${posts}">
                <div class="bg-white rounded-2xl shadow-sm border 
                            border-gray-100 overflow-hidden">

                    <!-- Post Header -->
                    <div class="p-5 border-b border-gray-50">
                        <div class="flex items-start justify-between gap-3">
                            <div class="flex items-start gap-3">
                                <div class="w-10 h-10 rounded-full bg-primary-100 
                                            flex items-center justify-center 
                                            text-primary-700 font-bold text-sm 
                                            flex-shrink-0">
                                    ${post.user.email.charAt(0).toUpperCase()}
                                </div>
                                <div>
                                    <h3 class="font-bold text-gray-900 text-sm">
                                        ${post.title}
                                    </h3>
                                    <p class="text-xs text-gray-400 mt-0.5">
                                        ${post.user.email} · ${post.postedAt}
                                    </p>
                                </div>
                            </div>

                            <!-- Moderation (Instructor/Admin only) -->
                            <% if ("INSTRUCTOR".equals(session.getAttribute("userRole")) || 
       							"ADMIN".equals(session.getAttribute("userRole"))) { %>
                            <div class="flex gap-2">
                                <form action="${pageContext.request.contextPath}/forum/moderate"
                                      method="post" class="inline">
                                    <input type="hidden" name="postId" 
                                           value="${post.postId}"/>
                                    <input type="hidden" name="moderated" 
                                           value="${!post.moderated}"/>
                                    <input type="hidden" name="courseId" 
                                           value="${course.courseId}"/>
                                    <button type="submit"
                                            class="text-xs px-3 py-1.5 rounded-lg 
                                                   font-semibold transition
                                                   ${post.moderated ? 
                                                     'bg-orange-50 text-orange-600 hover:bg-orange-100' : 
                                                     'bg-green-50 text-green-600 hover:bg-green-100'}">
                                        <i class="fa-solid ${post.moderated ? 
                                                   'fa-eye-slash' : 'fa-eye'} mr-1"></i>
                                        ${post.moderated ? 'Hide' : 'Approve'}
                                    </button>
                                </form>
                                <form action="${pageContext.request.contextPath}/forum/delete"
                                      method="post" class="inline">
                                    <input type="hidden" name="postId" 
                                           value="${post.postId}"/>
                                    <input type="hidden" name="courseId" 
                                           value="${course.courseId}"/>
                                    <button type="submit"
                                            onclick="return confirmDelete('Delete this post?')"
                                            class="text-xs px-3 py-1.5 rounded-lg 
                                                   font-semibold bg-red-50 
                                                   text-red-600 hover:bg-red-100 
                                                   transition">
                                        <i class="fa-solid fa-trash mr-1"></i>Delete
                                    </button>
                                </form>
                            </div>
                            <% } %>
                        </div>
                    </div>

                    <!-- Post Content -->
                    <div class="p-5">
                        <p class="text-gray-600 text-sm leading-relaxed mb-4">
                            ${post.content}
                        </p>

                        <!-- Reply Button -->
                        <button onclick="toggleReply('reply-${post.postId}')"
                                class="text-xs text-primary-600 hover:text-primary-800 
                                       font-semibold transition flex items-center gap-1">
                            <i class="fa-solid fa-reply"></i> Reply
                        </button>

                        <!-- Reply Form -->
                        <div id="reply-${post.postId}" class="hidden mt-4">
                            <form action="${pageContext.request.contextPath}/forum/reply"
                                  method="post">
                                <input type="hidden" name="courseId" 
                                       value="${course.courseId}"/>
                                <input type="hidden" name="parentPostId" 
                                       value="${post.postId}"/>
                                <textarea name="content" rows="3" required
                                          placeholder="Write your reply..."
                                          class="w-full border border-gray-200 
                                                 rounded-xl px-4 py-3 text-sm 
                                                 outline-none focus:border-primary-500 
                                                 resize-none"></textarea>
                                <div class="flex justify-end mt-2">
                                    <button type="submit"
                                            class="bg-primary-700 hover:bg-primary-800 
                                                   text-white font-semibold px-5 py-2 
                                                   rounded-xl text-xs transition">
                                        <i class="fa-solid fa-paper-plane mr-1"></i>
                                        Post Reply
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
            <div class="bg-white rounded-2xl p-12 text-center 
                        border border-gray-100">
                <i class="fa-solid fa-comments text-4xl text-gray-300 mb-4 block"></i>
                <p class="text-gray-400 text-sm mb-4">
                    No posts yet. Be the first to start a discussion!
                </p>
                <button onclick="document.getElementById('newPostModal')
                                 .classList.remove('hidden')"
                        class="bg-primary-700 text-white font-bold px-6 py-2.5 
                               rounded-xl text-sm hover:bg-primary-800 transition">
                    Start Discussion
                </button>
            </div>
            </c:otherwise>
        </c:choose>
    </div>

    <!-- Sidebar -->
    <div class="space-y-4">

        <!-- Forum Stats -->
        <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-5">
            <h3 class="font-bold text-gray-900 mb-4 text-sm">
                <i class="fa-solid fa-chart-bar text-primary-600 mr-2"></i>
                Forum Stats
            </h3>
            <div class="space-y-3">
                <div class="flex items-center justify-between">
                    <span class="text-sm text-gray-500">Total Posts</span>
                    <span class="font-bold text-gray-900">${posts.size()}</span>
                </div>
                <div class="flex items-center justify-between">
                    <span class="text-sm text-gray-500">Course</span>
                    <span class="font-bold text-gray-900 text-xs">
                        ${course.courseCode}
                    </span>
                </div>
            </div>
        </div>

        <!-- Forum Guidelines -->
        <div class="bg-blue-50 border border-blue-100 rounded-2xl p-5">
            <h3 class="font-bold text-blue-800 mb-3 text-sm">
                <i class="fa-solid fa-circle-info mr-2"></i>
                Forum Guidelines
            </h3>
            <ul class="space-y-2 text-xs text-blue-700">
                <li class="flex items-start gap-2">
                    <i class="fa-solid fa-check text-blue-500 mt-0.5"></i>
                    Be respectful to all members
                </li>
                <li class="flex items-start gap-2">
                    <i class="fa-solid fa-check text-blue-500 mt-0.5"></i>
                    Stay on topic for this course
                </li>
                <li class="flex items-start gap-2">
                    <i class="fa-solid fa-check text-blue-500 mt-0.5"></i>
                    No spam or promotional content
                </li>
                <li class="flex items-start gap-2">
                    <i class="fa-solid fa-check text-blue-500 mt-0.5"></i>
                    Help each other learn
                </li>
            </ul>
        </div>

        <!-- New Post Button -->
        <button onclick="document.getElementById('newPostModal')
                         .classList.remove('hidden')"
                class="w-full bg-primary-700 hover:bg-primary-800 text-white 
                       font-bold py-3 rounded-xl text-sm transition shadow-md">
            <i class="fa-solid fa-plus mr-2"></i>Start New Discussion
        </button>
    </div>
</div>
</c:if>

<!-- New Post Modal -->
<div id="newPostModal" 
     class="hidden fixed inset-0 bg-black bg-opacity-50 z-50 
            flex items-center justify-center p-4">
    <div class="bg-white rounded-3xl shadow-2xl w-full max-w-lg">
        <div class="p-6 border-b border-gray-100 flex items-center justify-between">
            <h3 class="text-lg font-bold text-gray-900">
                <i class="fa-solid fa-pen text-primary-600 mr-2"></i>
                New Discussion Post
            </h3>
            <button onclick="document.getElementById('newPostModal')
                             .classList.add('hidden')"
                    class="text-gray-400 hover:text-gray-600 transition">
                <i class="fa-solid fa-xmark text-xl"></i>
            </button>
        </div>
        <form action="${pageContext.request.contextPath}/forum/post" 
              method="post" class="p-6 space-y-4">
            <input type="hidden" name="courseId" value="${course.courseId}"/>
            <div>
                <label class="block text-xs font-semibold text-gray-700 mb-2">
                    Post Title
                </label>
                <input type="text" name="title" required
                       placeholder="What's your question or topic?"
                       class="w-full border border-gray-200 rounded-xl px-4 
                              py-3 text-sm outline-none focus:border-primary-500"/>
            </div>
            <div>
                <label class="block text-xs font-semibold text-gray-700 mb-2">
                    Content
                </label>
                <textarea name="content" rows="5" required
                          placeholder="Share your thoughts, questions or ideas..."
                          class="w-full border border-gray-200 rounded-xl px-4 
                                 py-3 text-sm outline-none focus:border-primary-500 
                                 resize-none"></textarea>
            </div>
            <div class="flex gap-3 pt-2">
                <button type="button"
                        onclick="document.getElementById('newPostModal')
                                 .classList.add('hidden')"
                        class="flex-1 border border-gray-200 text-gray-600 
                               font-semibold py-2.5 rounded-xl text-sm 
                               hover:bg-gray-50 transition">
                    Cancel
                </button>
                <button type="submit"
                        class="flex-1 bg-primary-700 hover:bg-primary-800 
                               text-white font-bold py-2.5 rounded-xl 
                               text-sm transition">
                    <i class="fa-solid fa-paper-plane mr-2"></i>Post
                </button>
            </div>
        </form>
    </div>
</div>

<script>
    function toggleReply(id) {
        const el = document.getElementById(id);
        el.classList.toggle('hidden');
    }
</script>

</main>
<%@ include file="/WEB-INF/includes/footer.jsp" %>
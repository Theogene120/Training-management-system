<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<% request.setAttribute("pageTitle", "Assessments — TMS"); %>
<%@ include file="/WEB-INF/includes/header.jsp" %>
<%@ include file="/WEB-INF/includes/navbar.jsp" %>

<div class="mb-8">
    <h1 class="text-2xl font-extrabold text-gray-900">
        <i class="fa-solid fa-clipboard-check text-primary-600 mr-2"></i>
        Assessments & Question Bank
    </h1>
    <p class="text-gray-500 text-sm mt-1">
        Create quizzes, exams, assignments and manage your question bank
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

<div class="grid md:grid-cols-4 gap-6">

    <!-- Course Selector Sidebar -->
    <div class="md:col-span-1">
        <div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
            <div class="p-4 border-b border-gray-100">
                <h2 class="font-bold text-gray-900 text-sm">
                    <i class="fa-solid fa-list text-primary-600 mr-1"></i>
                    My Courses
                </h2>
            </div>
            <div class="divide-y divide-gray-50">
                <c:forEach var="course" items="${courses}">
                <a href="${pageContext.request.contextPath}/instructor/assessments?courseId=${course.courseId}"
                   class="block p-4 hover:bg-gray-50 transition text-sm
                          ${selectedCourse != null && selectedCourse.courseId == course.courseId ?
                            'bg-primary-50 border-r-2 border-primary-500' : ''}">
                    <p class="font-semibold text-gray-900 line-clamp-1">${course.courseName}</p>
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

    <!-- Main Content Area -->
    <div class="md:col-span-3">
        <c:choose>
            <c:when test="${not empty selectedCourse}">

                <!-- Course Header -->
                <div class="bg-gradient-to-r from-primary-700 to-primary-500
                            rounded-2xl p-6 text-white mb-6">
                    <h2 class="text-xl font-bold">${selectedCourse.courseName}</h2>
                    <p class="text-primary-200 text-sm mt-1">
                        ${selectedCourse.courseCode} · ${selectedCourse.courseLengthHours} hours
                    </p>
                </div>

                <!-- Tab Navigation -->
                <div class="flex gap-2 mb-6 flex-wrap">
                    <button onclick="showTab('questions')" id="tab-questions"
                            class="tab-btn active px-5 py-2.5 rounded-xl text-sm font-semibold
                                   bg-primary-700 text-white transition">
                        <i class="fa-solid fa-database mr-1"></i> Question Bank
                    </button>
                    <button onclick="showTab('quiz')" id="tab-quiz"
                            class="tab-btn px-5 py-2.5 rounded-xl text-sm font-semibold
                                   bg-white text-gray-600 border border-gray-200 hover:bg-gray-50 transition">
                        <i class="fa-solid fa-circle-question mr-1"></i> Quizzes
                    </button>
                    <button onclick="showTab('exam')" id="tab-exam"
                            class="tab-btn px-5 py-2.5 rounded-xl text-sm font-semibold
                                   bg-white text-gray-600 border border-gray-200 hover:bg-gray-50 transition">
                        <i class="fa-solid fa-file-pen mr-1"></i> Exams
                    </button>
                    <button onclick="showTab('assignment')" id="tab-assignment"
                            class="tab-btn px-5 py-2.5 rounded-xl text-sm font-semibold
                                   bg-white text-gray-600 border border-gray-200 hover:bg-gray-50 transition">
                        <i class="fa-solid fa-file-lines mr-1"></i> Assignments
                    </button>
                </div>

                <!-- ===== TAB: Question Bank ===== -->
                <div id="pane-questions" class="tab-pane">

                    <!-- Add Question Form -->
                    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-6 mb-6">
                        <h3 class="font-bold text-gray-900 mb-5">
                            <i class="fa-solid fa-plus-circle text-primary-600 mr-2"></i>
                            Add Question to Bank
                        </h3>
                        <form action="${pageContext.request.contextPath}/instructor/question/add"
                              method="post" id="questionForm" class="space-y-4">
                            <input type="hidden" name="courseId" value="${selectedCourse.courseId}"/>

                            <div class="grid grid-cols-2 gap-4">
                                <div>
                                    <label class="block text-xs font-semibold text-gray-700 mb-1">
                                        Course Unit
                                    </label>
                                    <select name="unitId" required
                                            class="w-full border border-gray-200 rounded-xl
                                                   px-4 py-2.5 text-sm outline-none focus:border-primary-500">
                                        <option value="">Select unit...</option>
                                        <c:forEach var="unit" items="${units}">
                                        <option value="${unit.unitId}">
                                            Unit ${unit.unitNumber}: ${unit.unitTitle}
                                        </option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div>
                                    <label class="block text-xs font-semibold text-gray-700 mb-1">
                                        Question Type
                                    </label>
                                    <select name="questionType" required id="qType"
                                            onchange="handleQTypeChange(this.value)"
                                            class="w-full border border-gray-200 rounded-xl
                                                   px-4 py-2.5 text-sm outline-none focus:border-primary-500">
                                        <option value="MULTIPLE_CHOICE">Multiple Choice</option>
                                        <option value="TRUE_FALSE">True / False</option>
                                    </select>
                                </div>
                            </div>

                            <div>
                                <label class="block text-xs font-semibold text-gray-700 mb-1">
                                    Question Text
                                </label>
                                <textarea name="questionText" rows="3" required
                                          placeholder="Write your question here..."
                                          class="w-full border border-gray-200 rounded-xl
                                                 px-4 py-2.5 text-sm outline-none
                                                 focus:border-primary-500 resize-none"></textarea>
                            </div>

                            <div>
                                <label class="block text-xs font-semibold text-gray-700 mb-1">
                                    Marks
                                </label>
                                <input type="number" name="marks" value="1" min="1" max="10" required
                                       class="w-32 border border-gray-200 rounded-xl px-4 py-2.5
                                              text-sm outline-none focus:border-primary-500"/>
                            </div>

                            <!-- Answer Options - Multiple Choice -->
                            <div id="mcOptions">
                                <label class="block text-xs font-semibold text-gray-700 mb-2">
                                    Answer Options
                                    <span class="text-gray-400 font-normal">
                                        (select the correct answer)
                                    </span>
                                </label>
                                <div class="space-y-2">
                                    <c:forEach begin="0" end="3" var="i">
                                    <div class="flex items-center gap-3">
                                        <input type="radio" name="correctOption"
                                               value="${i}" required
                                               class="text-primary-600 flex-shrink-0"/>
                                        <input type="text" name="optionText"
                                               placeholder="Option ${i + 1}"
                                               class="flex-1 border border-gray-200 rounded-xl
                                                      px-4 py-2.5 text-sm outline-none
                                                      focus:border-primary-500"/>
                                    </div>
                                    </c:forEach>
                                </div>
                            </div>

                            <!-- Answer Options - True/False -->
                            <div id="tfOptions" class="hidden">
                                <label class="block text-xs font-semibold text-gray-700 mb-2">
                                    Correct Answer
                                </label>
                                <div class="flex gap-4">
                                    <label class="flex items-center gap-2 cursor-pointer">
                                        <input type="radio" name="correctOption"
                                               value="0" class="text-primary-600"/>
                                        <span class="text-sm font-semibold text-green-600">
                                            True
                                        </span>
                                    </label>
                                    <label class="flex items-center gap-2 cursor-pointer">
                                        <input type="radio" name="correctOption"
                                               value="1" class="text-primary-600"/>
                                        <span class="text-sm font-semibold text-red-500">
                                            False
                                        </span>
                                    </label>
                                </div>
                                <!-- Hidden True/False option values -->
                                <input type="hidden" name="optionText" value="True"/>
                                <input type="hidden" name="optionText" value="False"/>
                            </div>

                            <button type="submit"
                                    class="bg-primary-700 hover:bg-primary-800 text-white
                                           font-bold px-8 py-2.5 rounded-xl text-sm transition">
                                <i class="fa-solid fa-plus mr-2"></i>Add Question
                            </button>
                        </form>
                    </div>
                </div>

                <!-- ===== TAB: Quizzes ===== -->
                <div id="pane-quiz" class="tab-pane hidden">
                    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-6 mb-6">
                        <h3 class="font-bold text-gray-900 mb-5">
                            <i class="fa-solid fa-circle-question text-primary-600 mr-2"></i>
                            Create New Quiz
                        </h3>
                        <form action="${pageContext.request.contextPath}/instructor/quiz/create"
                              method="post" class="space-y-4">
                            <div class="grid grid-cols-2 gap-4">
                                <div>
                                    <label class="block text-xs font-semibold text-gray-700 mb-1">
                                        Unit
                                    </label>
                                    <select name="unitId" required
                                            class="w-full border border-gray-200 rounded-xl
                                                   px-4 py-2.5 text-sm outline-none focus:border-primary-500">
                                        <option value="">Select unit...</option>
                                        <c:forEach var="unit" items="${units}">
                                        <option value="${unit.unitId}">
                                            Unit ${unit.unitNumber}: ${unit.unitTitle}
                                        </option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div>
                                    <label class="block text-xs font-semibold text-gray-700 mb-1">
                                        Total Marks
                                    </label>
                                    <input type="number" name="totalMarks" min="1" value="10" required
                                           class="w-full border border-gray-200 rounded-xl
                                                  px-4 py-2.5 text-sm outline-none focus:border-primary-500"/>
                                </div>
                            </div>
                            <div>
                                <label class="block text-xs font-semibold text-gray-700 mb-1">
                                    Quiz Title
                                </label>
                                <input type="text" name="title" required
                                       placeholder="e.g. Unit 1 Quiz"
                                       class="w-full border border-gray-200 rounded-xl
                                              px-4 py-2.5 text-sm outline-none focus:border-primary-500"/>
                            </div>
                            <button type="submit"
                                    class="bg-primary-700 hover:bg-primary-800 text-white
                                           font-bold px-8 py-2.5 rounded-xl text-sm transition">
                                <i class="fa-solid fa-plus mr-2"></i>Create Quiz
                            </button>
                        </form>
                    </div>

                    <!-- Existing Quizzes -->
                    <c:if test="${not empty quizzes}">
                    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
                        <div class="p-5 border-b border-gray-100">
                            <h3 class="font-bold text-gray-900 text-sm">Existing Quizzes</h3>
                        </div>
                        <div class="divide-y divide-gray-50">
                            <c:forEach var="quiz" items="${quizzes}">
                            <div class="p-5 flex items-center justify-between">
                                <div>
                                    <p class="font-semibold text-gray-900 text-sm">${quiz.title}</p>
                                    <p class="text-xs text-gray-400 mt-0.5">
                                        Unit ${quiz.unit.unitNumber} ·
                                        ${quiz.totalMarks} marks ·
                                        ${quiz.questions.size()} questions
                                    </p>
                                </div>
                                <span class="text-xs bg-primary-50 text-primary-700
                                             font-semibold px-3 py-1 rounded-full">
                                    Active
                                </span>
                            </div>
                            </c:forEach>
                        </div>
                    </div>
                    </c:if>
                </div>

                <!-- ===== TAB: Exams ===== -->
                <div id="pane-exam" class="tab-pane hidden">
                    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-6 mb-6">
                        <h3 class="font-bold text-gray-900 mb-5">
                            <i class="fa-solid fa-file-pen text-primary-600 mr-2"></i>
                            Create New Exam
                        </h3>
                        <form action="${pageContext.request.contextPath}/instructor/exam/create"
                              method="post" class="space-y-4">
                            <input type="hidden" name="courseId" value="${selectedCourse.courseId}"/>
                            <div class="grid grid-cols-2 gap-4">
                                <div>
                                    <label class="block text-xs font-semibold text-gray-700 mb-1">
                                        Exam Type
                                    </label>
                                    <select name="examType" required
                                            class="w-full border border-gray-200 rounded-xl
                                                   px-4 py-2.5 text-sm outline-none focus:border-primary-500">
                                        <option value="CAT">CAT (Continuous Assessment)</option>
                                        <option value="FINAL">Final Exam</option>
                                    </select>
                                </div>
                                <div>
                                    <label class="block text-xs font-semibold text-gray-700 mb-1">
                                        Duration (minutes)
                                    </label>
                                    <input type="number" name="durationMinutes" value="60" min="10" required
                                           class="w-full border border-gray-200 rounded-xl
                                                  px-4 py-2.5 text-sm outline-none focus:border-primary-500"/>
                                </div>
                            </div>
                            <div>
                                <label class="block text-xs font-semibold text-gray-700 mb-1">
                                    Exam Title
                                </label>
                                <input type="text" name="title" required
                                       placeholder="e.g. Midterm CAT / Final Examination"
                                       class="w-full border border-gray-200 rounded-xl
                                              px-4 py-2.5 text-sm outline-none focus:border-primary-500"/>
                            </div>
                            <div>
                                <label class="block text-xs font-semibold text-gray-700 mb-1">
                                    Number of Questions to Select
                                    <span class="text-gray-400 font-normal">
                                        (randomly drawn from question bank)
                                    </span>
                                </label>
                                <input type="number" name="questionCount" value="10" min="1" required
                                       class="w-32 border border-gray-200 rounded-xl
                                              px-4 py-2.5 text-sm outline-none focus:border-primary-500"/>
                            </div>
                            <div class="bg-blue-50 border border-blue-100 rounded-xl p-3">
                                <p class="text-xs text-blue-700">
                                    <i class="fa-solid fa-info-circle mr-1"></i>
                                    Questions will be randomly selected from all units in this course.
                                    Total marks will be automatically calculated.
                                </p>
                            </div>
                            <button type="submit"
                                    class="bg-primary-700 hover:bg-primary-800 text-white
                                           font-bold px-8 py-2.5 rounded-xl text-sm transition">
                                <i class="fa-solid fa-plus mr-2"></i>Create Exam
                            </button>
                        </form>
                    </div>

                    <!-- Existing Exams -->
                    <c:if test="${not empty exams}">
                    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
                        <div class="p-5 border-b border-gray-100">
                            <h3 class="font-bold text-gray-900 text-sm">Existing Exams</h3>
                        </div>
                        <div class="divide-y divide-gray-50">
                            <c:forEach var="exam" items="${exams}">
                            <div class="p-5 flex items-center justify-between">
                                <div>
                                    <p class="font-semibold text-gray-900 text-sm">${exam.title}</p>
                                    <p class="text-xs text-gray-400 mt-0.5">
                                        ${exam.examType} ·
                                        ${exam.durationMinutes} min ·
                                        ${exam.totalMarks} marks ·
                                        ${exam.questions.size()} questions
                                    </p>
                                </div>
                                <span class="text-xs font-semibold px-3 py-1 rounded-full
                                    ${exam.examType == 'CAT' ?
                                      'bg-orange-100 text-orange-700' :
                                      'bg-red-100 text-red-700'}">
                                    ${exam.examType}
                                </span>
                            </div>
                            </c:forEach>
                        </div>
                    </div>
                    </c:if>
                </div>

                <!-- ===== TAB: Assignments ===== -->
                <div id="pane-assignment" class="tab-pane hidden">
                    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-6 mb-6">
                        <h3 class="font-bold text-gray-900 mb-5">
                            <i class="fa-solid fa-file-lines text-primary-600 mr-2"></i>
                            Create New Assignment
                        </h3>
                        <form action="${pageContext.request.contextPath}/instructor/assignment/create"
                              method="post" enctype="multipart/form-data" class="space-y-4">
                            <div class="grid grid-cols-2 gap-4">
                                <div>
                                    <label class="block text-xs font-semibold text-gray-700 mb-1">
                                        Unit
                                    </label>
                                    <select name="unitId" required
                                            class="w-full border border-gray-200 rounded-xl
                                                   px-4 py-2.5 text-sm outline-none focus:border-primary-500">
                                        <option value="">Select unit...</option>
                                        <c:forEach var="unit" items="${units}">
                                        <option value="${unit.unitId}">
                                            Unit ${unit.unitNumber}: ${unit.unitTitle}
                                        </option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div>
                                    <label class="block text-xs font-semibold text-gray-700 mb-1">
                                        Due Date
                                    </label>
                                    <input type="date" name="dueDate" required
                                           class="w-full border border-gray-200 rounded-xl
                                                  px-4 py-2.5 text-sm outline-none focus:border-primary-500"/>
                                </div>
                            </div>
                            <div>
                                <label class="block text-xs font-semibold text-gray-700 mb-1">
                                    Assignment Title
                                </label>
                                <input type="text" name="title" required
                                       placeholder="e.g. Assignment 1: Database Design"
                                       class="w-full border border-gray-200 rounded-xl
                                              px-4 py-2.5 text-sm outline-none focus:border-primary-500"/>
                            </div>
                            <div>
                                <label class="block text-xs font-semibold text-gray-700 mb-1">
                                    Description
                                </label>
                                <textarea name="description" rows="3" required
                                          placeholder="Brief description of the assignment..."
                                          class="w-full border border-gray-200 rounded-xl
                                                 px-4 py-2.5 text-sm outline-none
                                                 focus:border-primary-500 resize-none"></textarea>
                            </div>
                            <div>
                                <label class="block text-xs font-semibold text-gray-700 mb-1">
                                    Instructions
                                </label>
                                <textarea name="instructions" rows="4" required
                                          placeholder="Detailed instructions for the trainees..."
                                          class="w-full border border-gray-200 rounded-xl
                                                 px-4 py-2.5 text-sm outline-none
                                                 focus:border-primary-500 resize-none"></textarea>
                            </div>
                            <div>
                                <label class="block text-xs font-semibold text-gray-700 mb-1">
                                    Instruction File
                                    <span class="text-gray-400 font-normal">(optional, PDF/DOC)</span>
                                </label>
                                <input type="file" name="instructionFile"
                                       accept=".pdf,.doc,.docx"
                                       class="text-sm text-gray-500 file:mr-3 file:py-2 file:px-4
                                              file:rounded-lg file:border-0 file:text-xs
                                              file:font-semibold file:bg-primary-50 file:text-primary-700
                                              hover:file:bg-primary-100"/>
                            </div>
                            <button type="submit"
                                    class="bg-primary-700 hover:bg-primary-800 text-white
                                           font-bold px-8 py-2.5 rounded-xl text-sm transition">
                                <i class="fa-solid fa-plus mr-2"></i>Create Assignment
                            </button>
                        </form>
                    </div>

                    <!-- Existing Assignments + Grade Submissions -->
                    <c:if test="${not empty assignments}">
                    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
                        <div class="p-5 border-b border-gray-100">
                            <h3 class="font-bold text-gray-900 text-sm">Existing Assignments</h3>
                        </div>
                        <div class="divide-y divide-gray-50">
                            <c:forEach var="assignment" items="${assignments}">
                            <div class="p-5">
                                <div class="flex items-center justify-between mb-2">
                                    <div>
                                        <p class="font-semibold text-gray-900 text-sm">
                                            ${assignment.title}
                                        </p>
                                        <p class="text-xs text-gray-400 mt-0.5">
                                            Due: ${assignment.dueDate} ·
                                            Unit ${assignment.unit.unitNumber}
                                        </p>
                                    </div>
                                    <span class="text-xs bg-green-100 text-green-700
                                                 font-semibold px-3 py-1 rounded-full">
                                        Active
                                    </span>
                                </div>
                            </div>
                            </c:forEach>
                        </div>
                    </div>
                    </c:if>
                </div>

            </c:when>
            <c:otherwise>
                <div class="bg-white rounded-2xl p-16 text-center
                            border border-gray-100 shadow-sm">
                    <i class="fa-solid fa-hand-pointer text-5xl text-gray-300 mb-4 block"></i>
                    <h3 class="text-lg font-bold text-gray-500 mb-2">Select a Course</h3>
                    <p class="text-gray-400 text-sm">
                        Click on a course from the left panel to manage its assessments.
                    </p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<script>
    function showTab(name) {
        // Hide all panes
        document.querySelectorAll('.tab-pane').forEach(p => p.classList.add('hidden'));
        // Reset all button styles
        document.querySelectorAll('.tab-btn').forEach(b => {
            b.classList.remove('bg-primary-700', 'text-white');
            b.classList.add('bg-white', 'text-gray-600', 'border', 'border-gray-200');
        });
        // Show selected pane
        document.getElementById('pane-' + name).classList.remove('hidden');
        // Highlight active button
        const activeBtn = document.getElementById('tab-' + name);
        activeBtn.classList.remove('bg-white', 'text-gray-600', 'border', 'border-gray-200');
        activeBtn.classList.add('bg-primary-700', 'text-white');
    }

    function handleQTypeChange(value) {
        if (value === 'TRUE_FALSE') {
            document.getElementById('mcOptions').classList.add('hidden');
            document.getElementById('tfOptions').classList.remove('hidden');
        } else {
            document.getElementById('mcOptions').classList.remove('hidden');
            document.getElementById('tfOptions').classList.add('hidden');
        }
    }
</script>

</main>
<%@ include file="/WEB-INF/includes/footer.jsp" %>

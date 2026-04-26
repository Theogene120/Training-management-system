<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<% request.setAttribute("pageTitle", "Exam — TMS"); %>
<%@ include file="/WEB-INF/includes/header.jsp" %>
<%@ include file="/WEB-INF/includes/navbar.jsp" %>

<div class="mb-8">
    <h1 class="text-2xl font-extrabold text-gray-900">
        <i class="fa-solid fa-file-pen text-primary-600 mr-2"></i>
        ${exam.title}
    </h1>
    <p class="text-gray-500 text-sm mt-1">
        Type: ${exam.examType} · 
        Total Marks: ${exam.totalMarks} · 
        Duration: ${exam.durationMinutes} minutes
    </p>
</div>

<!-- Warning Banner -->
<div class="bg-red-50 border border-red-200 rounded-2xl p-4 mb-6">
    <div class="flex items-center gap-3 text-red-700">
        <i class="fa-solid fa-triangle-exclamation text-xl"></i>
        <div>
            <p class="font-bold text-sm">Important Notice</p>
            <p class="text-xs mt-0.5">
                This is a formal examination. Once submitted, 
                your answers cannot be changed. 
                Ensure you have answered all questions before submitting.
            </p>
        </div>
    </div>
</div>

<!-- Timer -->
<div class="bg-orange-50 border border-orange-100 rounded-2xl p-4 mb-6 
            flex items-center justify-between sticky top-16 z-30">
    <div class="flex items-center gap-2 text-orange-700">
        <i class="fa-solid fa-clock"></i>
        <span class="font-semibold text-sm">Time Remaining</span>
    </div>
    <span id="timer" class="font-mono font-bold text-orange-700 text-xl">
        ${exam.durationMinutes}:00
    </span>
</div>

<form action="${pageContext.request.contextPath}/trainee/exam" 
      method="post" id="examForm">
    <input type="hidden" name="examId" value="${exam.examId}"/>

    <div class="space-y-6">
        <c:forEach var="question" items="${exam.questions}" varStatus="status">
        <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-6">
            <div class="flex items-start gap-3 mb-4">
                <span class="bg-red-100 text-red-700 font-bold text-sm 
                             w-8 h-8 rounded-full flex items-center 
                             justify-center flex-shrink-0">
                    ${status.index + 1}
                </span>
                <div class="flex-1">
                    <p class="font-semibold text-gray-900 text-sm leading-relaxed">
                        ${question.questionText}
                    </p>
                    <p class="text-xs text-gray-400 mt-1">
                        ${question.marks} mark(s) · ${question.questionType}
                    </p>
                </div>
            </div>

            <div class="space-y-3 ml-11">
                <c:forEach var="option" items="${question.answerOptions}">
                <label class="flex items-center gap-3 p-3 border border-gray-200 
                              rounded-xl cursor-pointer hover:bg-red-50 
                              hover:border-red-300 transition">
                    <input type="radio" name="answers" 
                           value="${option.optionId}" required
                           class="text-red-600"/>
                    <span class="text-sm text-gray-700">${option.optionText}</span>
                </label>
                </c:forEach>
            </div>
        </div>
        </c:forEach>
    </div>

    <div class="mt-8 flex justify-between items-center">
        <p class="text-sm text-gray-500">
            <i class="fa-solid fa-info-circle text-primary-400 mr-1"></i>
            Make sure all questions are answered before submitting.
        </p>
        <button type="submit"
                onclick="return confirm('Submit exam? This action cannot be undone.')"
                class="bg-red-600 hover:bg-red-700 text-white font-bold 
                       px-10 py-3.5 rounded-xl transition shadow-lg text-sm">
            <i class="fa-solid fa-paper-plane mr-2"></i>Submit Exam
        </button>
    </div>
</form>

<script>
    let timeLeft = ${exam.durationMinutes} * 60;
    const timerEl = document.getElementById('timer');

    const countdown = setInterval(function() {
        timeLeft--;
        const minutes = Math.floor(timeLeft / 60);
        const seconds = timeLeft % 60;
        timerEl.textContent =
            String(minutes).padStart(2, '0') + ':' +
            String(seconds).padStart(2, '0');

        if (timeLeft <= 300) {
            timerEl.classList.add('text-red-600');
            timerEl.classList.remove('text-orange-700');
        }
        if (timeLeft <= 0) {
            clearInterval(countdown);
            document.getElementById('examForm').submit();
        }
    }, 1000);
</script>

</main>
<%@ include file="/WEB-INF/includes/footer.jsp" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Training Management System</title>

    <!-- Tailwind CSS CDN -->
    <script src="https://cdn.tailwindcss.com"></script>

    <!-- Font Awesome CDN -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet"/>

    <script>
        tailwind.config = {
            theme: {
                extend: {
                    fontFamily: { sans: ['Inter', 'sans-serif'] },
                    colors: {
                        primary: {
                            50: '#eff6ff', 100: '#dbeafe', 200: '#bfdbfe',
                            300: '#93c5fd', 400: '#60a5fa', 500: '#3b82f6',
                            600: '#2563eb', 700: '#1d4ed8', 800: '#1e40af',
                            900: '#1e3a8a',
                        }
                    }
                }
            }
        }
    </script>

    <style>
        body { font-family: 'Inter', sans-serif; }
        .hero-gradient {
            background: linear-gradient(135deg, #1e3a8a 0%, #1d4ed8 50%, #2563eb 100%);
        }
        .card-hover {
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .card-hover:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.12);
        }
        .fade-in {
            animation: fadeIn 0.8s ease-in;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to   { opacity: 1; transform: translateY(0); }
        }
        .floating {
            animation: floating 3s ease-in-out infinite;
        }
        @keyframes floating {
            0%   { transform: translateY(0px); }
            50%  { transform: translateY(-10px); }
            100% { transform: translateY(0px); }
        }
    </style>
</head>
<body class="bg-gray-50">

<!-- Navigation -->
<nav class="bg-white shadow-sm fixed top-0 left-0 right-0 z-50">
    <div class="max-w-7xl mx-auto px-6 py-4 flex items-center justify-between">

        <!-- Logo -->
        <div class="flex items-center gap-3">
            <div class="bg-primary-700 rounded-xl p-2">
                <i class="fa-solid fa-graduation-cap text-white text-xl"></i>
            </div>
            <div>
                <span class="font-bold text-xl text-primary-800">TMS</span>
                <p class="text-xs text-gray-500 leading-none">Training Management System</p>
            </div>
        </div>

        <!-- Nav Links -->
        <div class="hidden md:flex items-center gap-8">
            <a href="#features" class="text-gray-600 hover:text-primary-700 
               font-medium transition text-sm">Features</a>
            <a href="#roles" class="text-gray-600 hover:text-primary-700 
               font-medium transition text-sm">Roles</a>
            <a href="#about" class="text-gray-600 hover:text-primary-700 
               font-medium transition text-sm">About</a>
        </div>

        <!-- Auth Buttons -->
        <div class="flex items-center gap-3">
            <a href="${pageContext.request.contextPath}/login"
               class="text-primary-700 font-semibold text-sm hover:text-primary-900 transition">
                Sign In
            </a>
            <a href="${pageContext.request.contextPath}/register"
               class="bg-primary-700 hover:bg-primary-800 text-white font-semibold 
                      text-sm px-5 py-2.5 rounded-xl transition shadow-md">
                Get Started
            </a>
        </div>
    </div>
</nav>

<!-- Hero Section -->
<section class="hero-gradient min-h-screen flex items-center justify-center 
                text-white pt-20">
    <div class="max-w-7xl mx-auto px-6 grid md:grid-cols-2 gap-12 
                items-center py-20">

        <!-- Left: Text -->
        <div class="fade-in">
            <span class="inline-block bg-white bg-opacity-20 text-white text-xs 
                         font-semibold px-4 py-2 rounded-full mb-6 tracking-widest uppercase">
                Welcome to TMS
            </span>
            <h1 class="text-5xl md:text-6xl font-extrabold leading-tight mb-6">
                Transform Your
                <span class="text-primary-200"> Learning </span>
                Experience
            </h1>
            <p class="text-primary-100 text-lg leading-relaxed mb-8 max-w-lg">
                A comprehensive platform for managing training activities, 
                courses, assessments, and certifications — all in one place.
            </p>
            <div class="flex flex-wrap gap-4">
                <a href="${pageContext.request.contextPath}/register"
                   class="bg-white text-primary-800 font-bold px-8 py-4 
                          rounded-xl hover:bg-primary-50 transition shadow-lg text-sm">
                    <i class="fa-solid fa-rocket mr-2"></i> Start Learning
                </a>
                <a href="${pageContext.request.contextPath}/login"
                   class="border-2 border-white text-white font-bold px-8 py-4 
                          rounded-xl hover:bg-white hover:text-primary-800 
                          transition text-sm">
                    <i class="fa-solid fa-right-to-bracket mr-2"></i> Sign In
                </a>
            </div>

            <!-- Stats -->
            <div class="grid grid-cols-3 gap-6 mt-12 pt-8 
                        border-t border-white border-opacity-20">
                <div>
                    <p class="text-3xl font-extrabold">3</p>
                    <p class="text-primary-200 text-sm">User Roles</p>
                </div>
                <div>
                    <p class="text-3xl font-extrabold">100%</p>
                    <p class="text-primary-200 text-sm">Online Ready</p>
                </div>
                <div>
                    <p class="text-3xl font-extrabold">24/7</p>
                    <p class="text-primary-200 text-sm">Access</p>
                </div>
            </div>
        </div>

        <!-- Right: Floating Card -->
        <div class="hidden md:flex justify-center">
            <div class="floating">
                <div class="bg-white bg-opacity-10 backdrop-blur-sm 
                            border border-white border-opacity-20 
                            rounded-3xl p-8 w-80 shadow-2xl">
                    <div class="flex items-center gap-3 mb-6">
                        <div class="bg-white bg-opacity-20 rounded-xl p-3">
                            <i class="fa-solid fa-chart-line text-white text-2xl"></i>
                        </div>
                        <div>
                            <p class="font-bold text-white">Progress Tracking</p>
                            <p class="text-primary-200 text-xs">Real-time updates</p>
                        </div>
                    </div>
                    <!-- Progress Bars -->
                    <div class="space-y-4">
                        <div>
                            <div class="flex justify-between text-xs mb-1">
                                <span class="text-primary-100">Web Development</span>
                                <span class="text-white font-semibold">85%</span>
                            </div>
                            <div class="bg-white bg-opacity-20 rounded-full h-2">
                                <div class="bg-white rounded-full h-2 w-4/5"></div>
                            </div>
                        </div>
                        <div>
                            <div class="flex justify-between text-xs mb-1">
                                <span class="text-primary-100">Data Science</span>
                                <span class="text-white font-semibold">62%</span>
                            </div>
                            <div class="bg-white bg-opacity-20 rounded-full h-2">
                                <div class="bg-white rounded-full h-2 w-3/5"></div>
                            </div>
                        </div>
                        <div>
                            <div class="flex justify-between text-xs mb-1">
                                <span class="text-primary-100">Cybersecurity</span>
                                <span class="text-white font-semibold">40%</span>
                            </div>
                            <div class="bg-white bg-opacity-20 rounded-full h-2">
                                <div class="bg-white rounded-full h-2 w-2/5"></div>
                            </div>
                        </div>
                    </div>
                    <!-- Certificate Badge -->
                    <div class="mt-6 bg-white bg-opacity-20 rounded-xl p-3 
                                flex items-center gap-3">
                        <i class="fa-solid fa-certificate text-yellow-300 text-2xl"></i>
                        <div>
                            <p class="text-white text-xs font-semibold">
                                Certificate Earned!
                            </p>
                            <p class="text-primary-200 text-xs">
                                Web Development Course
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Features Section -->
<section id="features" class="py-20 bg-white">
    <div class="max-w-7xl mx-auto px-6">
        <div class="text-center mb-16">
            <span class="text-primary-600 font-semibold text-sm uppercase 
                         tracking-widest">Features</span>
            <h2 class="text-4xl font-extrabold text-gray-900 mt-2">
                Everything You Need
            </h2>
            <p class="text-gray-500 mt-3 max-w-xl mx-auto">
                A fully integrated platform designed to make training 
                management effortless and effective.
            </p>
        </div>

        <div class="grid md:grid-cols-3 gap-8">

            <!-- Feature 1 -->
            <div class="card-hover bg-gray-50 rounded-2xl p-8 border 
                        border-gray-100">
                <div class="bg-primary-100 w-14 h-14 rounded-2xl flex 
                            items-center justify-center mb-5">
                    <i class="fa-solid fa-book-open text-primary-700 text-2xl"></i>
                </div>
                <h3 class="text-xl font-bold text-gray-900 mb-3">
                    Course Management
                </h3>
                <p class="text-gray-500 text-sm leading-relaxed">
                    Create and organize courses into units, upload learning 
                    materials, and track progress from start to completion.
                </p>
            </div>

            <!-- Feature 2 -->
            <div class="card-hover bg-gray-50 rounded-2xl p-8 border 
                        border-gray-100">
                <div class="bg-green-100 w-14 h-14 rounded-2xl flex 
                            items-center justify-center mb-5">
                    <i class="fa-solid fa-clipboard-check text-green-700 text-2xl"></i>
                </div>
                <h3 class="text-xl font-bold text-gray-900 mb-3">
                    Smart Assessments
                </h3>
                <p class="text-gray-500 text-sm leading-relaxed">
                    Dynamic quizzes, assignments, CATs, and final exams with 
                    randomly selected questions for fairness and integrity.
                </p>
            </div>

            <!-- Feature 3 -->
            <div class="card-hover bg-gray-50 rounded-2xl p-8 border 
                        border-gray-100">
                <div class="bg-yellow-100 w-14 h-14 rounded-2xl flex 
                            items-center justify-center mb-5">
                    <i class="fa-solid fa-certificate text-yellow-600 text-2xl"></i>
                </div>
                <h3 class="text-xl font-bold text-gray-900 mb-3">
                    Digital Certificates
                </h3>
                <p class="text-gray-500 text-sm leading-relaxed">
                    Automatically generate and issue professional certificates 
                    upon course completion with instructor signature and stamp.
                </p>
            </div>

            <!-- Feature 4 -->
            <div class="card-hover bg-gray-50 rounded-2xl p-8 border 
                        border-gray-100">
                <div class="bg-purple-100 w-14 h-14 rounded-2xl flex 
                            items-center justify-center mb-5">
                    <i class="fa-solid fa-comments text-purple-700 text-2xl"></i>
                </div>
                <h3 class="text-xl font-bold text-gray-900 mb-3">
                    Discussion Forum
                </h3>
                <p class="text-gray-500 text-sm leading-relaxed">
                    Interactive forum for trainees to post ideas, ask questions, 
                    and receive guidance from instructors.
                </p>
            </div>

            <!-- Feature 5 -->
            <div class="card-hover bg-gray-50 rounded-2xl p-8 border 
                        border-gray-100">
                <div class="bg-red-100 w-14 h-14 rounded-2xl flex 
                            items-center justify-center mb-5">
                    <i class="fa-solid fa-shield-halved text-red-600 text-2xl"></i>
                </div>
                <h3 class="text-xl font-bold text-gray-900 mb-3">
                    Role-Based Access
                </h3>
                <p class="text-gray-500 text-sm leading-relaxed">
                    Secure access control with three distinct roles — Admin, 
                    Instructor, and Trainee — each with specific permissions.
                </p>
            </div>

            <!-- Feature 6 -->
            <div class="card-hover bg-gray-50 rounded-2xl p-8 border 
                        border-gray-100">
                <div class="bg-blue-100 w-14 h-14 rounded-2xl flex 
                            items-center justify-center mb-5">
                    <i class="fa-solid fa-chart-bar text-blue-700 text-2xl"></i>
                </div>
                <h3 class="text-xl font-bold text-gray-900 mb-3">
                    Admin Dashboard
                </h3>
                <p class="text-gray-500 text-sm leading-relaxed">
                    Comprehensive dashboard with real-time statistics on 
                    trainees, courses, payments, and suspension requests.
                </p>
            </div>
        </div>
    </div>
</section>

<!-- Roles Section -->
<section id="roles" class="py-20 bg-gray-50">
    <div class="max-w-7xl mx-auto px-6">
        <div class="text-center mb-16">
            <span class="text-primary-600 font-semibold text-sm uppercase 
                         tracking-widest">User Roles</span>
            <h2 class="text-4xl font-extrabold text-gray-900 mt-2">
                Built for Everyone
            </h2>
        </div>

        <div class="grid md:grid-cols-3 gap-8">

            <!-- Admin -->
            <div class="card-hover bg-white rounded-2xl p-8 shadow-sm 
                        border border-gray-100 text-center">
                <div class="bg-red-500 w-20 h-20 rounded-full flex 
                            items-center justify-center mx-auto mb-5 shadow-lg">
                    <i class="fa-solid fa-user-shield text-white text-3xl"></i>
                </div>
                <h3 class="text-xl font-bold text-gray-900 mb-3">Administrator</h3>
                <p class="text-gray-500 text-sm mb-5 leading-relaxed">
                    Full system control — manage trainees, instructors, 
                    courses, and handle suspension requests.
                </p>
                <ul class="text-left space-y-2 text-sm text-gray-600">
                    <li class="flex items-center gap-2">
                        <i class="fa-solid fa-check text-green-500 text-xs"></i>
                        Manage all users
                    </li>
                    <li class="flex items-center gap-2">
                        <i class="fa-solid fa-check text-green-500 text-xs"></i>
                        Create & manage courses
                    </li>
                    <li class="flex items-center gap-2">
                        <i class="fa-solid fa-check text-green-500 text-xs"></i>
                        Review suspension requests
                    </li>
                    <li class="flex items-center gap-2">
                        <i class="fa-solid fa-check text-green-500 text-xs"></i>
                        View system analytics
                    </li>
                </ul>
            </div>

            <!-- Instructor -->
            <div class="card-hover bg-white rounded-2xl p-8 shadow-sm 
                        border-2 border-primary-500 text-center relative">
                <div class="absolute -top-3 left-1/2 -translate-x-1/2">
                    <span class="bg-primary-600 text-white text-xs font-bold 
                                 px-4 py-1 rounded-full">Most Active</span>
                </div>
                <div class="bg-primary-600 w-20 h-20 rounded-full flex 
                            items-center justify-center mx-auto mb-5 shadow-lg">
                    <i class="fa-solid fa-chalkboard-user text-white text-3xl"></i>
                </div>
                <h3 class="text-xl font-bold text-gray-900 mb-3">Instructor</h3>
                <p class="text-gray-500 text-sm mb-5 leading-relaxed">
                    Course delivery and assessment management — create content, 
                    grade work, and guide students.
                </p>
                <ul class="text-left space-y-2 text-sm text-gray-600">
                    <li class="flex items-center gap-2">
                        <i class="fa-solid fa-check text-green-500 text-xs"></i>
                        Create course units
                    </li>
                    <li class="flex items-center gap-2">
                        <i class="fa-solid fa-check text-green-500 text-xs"></i>
                        Build quizzes & exams
                    </li>
                    <li class="flex items-center gap-2">
                        <i class="fa-solid fa-check text-green-500 text-xs"></i>
                        Grade submissions
                    </li>
                    <li class="flex items-center gap-2">
                        <i class="fa-solid fa-check text-green-500 text-xs"></i>
                        Moderate forum
                    </li>
                </ul>
            </div>

            <!-- Trainee -->
            <div class="card-hover bg-white rounded-2xl p-8 shadow-sm 
                        border border-gray-100 text-center">
                <div class="bg-green-500 w-20 h-20 rounded-full flex 
                            items-center justify-center mx-auto mb-5 shadow-lg">
                    <i class="fa-solid fa-user-graduate text-white text-3xl"></i>
                </div>
                <h3 class="text-xl font-bold text-gray-900 mb-3">Trainee</h3>
                <p class="text-gray-500 text-sm mb-5 leading-relaxed">
                    Learn, participate, and grow — access materials, complete 
                    assessments, and earn certificates.
                </p>
                <ul class="text-left space-y-2 text-sm text-gray-600">
                    <li class="flex items-center gap-2">
                        <i class="fa-solid fa-check text-green-500 text-xs"></i>
                        Enroll in courses
                    </li>
                    <li class="flex items-center gap-2">
                        <i class="fa-solid fa-check text-green-500 text-xs"></i>
                        Take assessments
                    </li>
                    <li class="flex items-center gap-2">
                        <i class="fa-solid fa-check text-green-500 text-xs"></i>
                        Download certificates
                    </li>
                    <li class="flex items-center gap-2">
                        <i class="fa-solid fa-check text-green-500 text-xs"></i>
                        Request suspension
                    </li>
                </ul>
            </div>
        </div>
    </div>
</section>

<!-- About Section -->
<section id="about" class="py-20 bg-primary-800 text-white">
    <div class="max-w-7xl mx-auto px-6 text-center">
        <h2 class="text-4xl font-extrabold mb-6">
            Ready to Get Started?
        </h2>
        <p class="text-primary-200 text-lg max-w-2xl mx-auto mb-10">
            Join our training platform today and take your skills to the 
            next level with structured courses and professional certifications.
        </p>
        <div class="flex justify-center gap-4 flex-wrap">
            <a href="${pageContext.request.contextPath}/register"
               class="bg-white text-primary-800 font-bold px-10 py-4 
                      rounded-xl hover:bg-primary-50 transition shadow-lg">
                <i class="fa-solid fa-user-plus mr-2"></i> Register Now
            </a>
            <a href="${pageContext.request.contextPath}/login"
               class="border-2 border-white text-white font-bold px-10 py-4 
                      rounded-xl hover:bg-white hover:text-primary-800 transition">
                <i class="fa-solid fa-right-to-bracket mr-2"></i> Sign In
            </a>
        </div>
    </div>
</section>

<!-- Footer -->
<footer class="bg-secondary-900 text-gray-400 py-8 text-center text-sm">
    <div class="max-w-7xl mx-auto px-6">
        <div class="flex items-center justify-center gap-2 mb-3">
            <div class="bg-primary-700 rounded-lg p-1.5">
                <i class="fa-solid fa-graduation-cap text-white"></i>
            </div>
            <span class="font-bold text-white">TMS</span>
        </div>
        <p>&copy; 2024 Training Management System. All rights reserved.</p>
        <p class="mt-1 text-xs">Built with Java Servlets, JSP, Hibernate & Tailwind CSS</p>
    </div>
</footer>

</body>
</html>
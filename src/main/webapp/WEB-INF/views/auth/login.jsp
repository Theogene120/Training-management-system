<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login — TMS</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet"/>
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
        .login-gradient {
            background: linear-gradient(135deg, #1e3a8a 0%, #1d4ed8 50%, #2563eb 100%);
        }
        .input-field {
            transition: border-color 0.2s ease, box-shadow 0.2s ease;
        }
        .input-field:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }
        .fade-in {
            animation: fadeIn 0.5s ease-in;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to   { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body class="min-h-screen login-gradient flex items-center justify-center p-4">

<div class="w-full max-w-md fade-in">

    <!-- Card -->
    <div class="bg-white rounded-3xl shadow-2xl overflow-hidden">

        <!-- Header -->
        <div class="login-gradient p-8 text-center">
            <div class="bg-white bg-opacity-20 w-16 h-16 rounded-2xl 
                        flex items-center justify-center mx-auto mb-4">
                <i class="fa-solid fa-graduation-cap text-white text-3xl"></i>
            </div>
            <h1 class="text-2xl font-bold text-white">Welcome Back</h1>
            <p class="text-blue-200 text-sm mt-1">Sign in to your TMS account</p>
        </div>

        <!-- Form -->
        <div class="p-8">

            <!-- Success Message -->
            <% if (request.getAttribute("success") != null) { %>
            <div class="bg-green-50 border border-green-200 text-green-700 
                        rounded-xl p-4 mb-6 flex items-center gap-3 auto-hide">
                <i class="fa-solid fa-circle-check text-green-500"></i>
                <span class="text-sm"><%= request.getAttribute("success") %></span>
            </div>
            <% } %>

            <!-- Error Message -->
            <% if (request.getAttribute("error") != null) { %>
            <div class="bg-red-50 border border-red-200 text-red-700 
                        rounded-xl p-4 mb-6 flex items-center gap-3 auto-hide">
                <i class="fa-solid fa-circle-exclamation text-red-500"></i>
                <span class="text-sm"><%= request.getAttribute("error") %></span>
            </div>
            <% } %>

            <form action="${pageContext.request.contextPath}/login" 
                  method="post" class="space-y-5">

                <!-- Email -->
                <div>
                    <label class="block text-sm font-semibold text-gray-700 mb-2">
                        <i class="fa-solid fa-envelope text-primary-600 mr-1"></i>
                        Email Address
                    </label>
                    <input type="email" name="email" required
                           placeholder="Enter your email"
                           class="input-field w-full border border-gray-200 
                                  rounded-xl px-4 py-3 text-sm outline-none
                                  bg-gray-50 focus:bg-white"/>
                </div>

                <!-- Password -->
                <div>
                    <label class="block text-sm font-semibold text-gray-700 mb-2">
                        <i class="fa-solid fa-lock text-primary-600 mr-1"></i>
                        Password
                    </label>
                    <div class="relative">
                        <input type="password" name="password" id="password" 
                               required placeholder="Enter your password"
                               class="input-field w-full border border-gray-200 
                                      rounded-xl px-4 py-3 text-sm outline-none
                                      bg-gray-50 focus:bg-white pr-12"/>
                        <button type="button" onclick="togglePassword()"
                                class="absolute right-3 top-1/2 -translate-y-1/2 
                                       text-gray-400 hover:text-gray-600">
                            <i class="fa-solid fa-eye" id="eyeIcon"></i>
                        </button>
                    </div>
                </div>

                <!-- Submit -->
                <button type="submit"
                        class="w-full bg-primary-700 hover:bg-primary-800 
                               text-white font-bold py-3.5 rounded-xl 
                               transition shadow-lg text-sm mt-2">
                    <i class="fa-solid fa-right-to-bracket mr-2"></i>
                    Sign In
                </button>

            </form>

            <!-- Register Link -->
            <p class="text-center text-sm text-gray-500 mt-6">
                Don't have an account?
                <a href="${pageContext.request.contextPath}/register"
                   class="text-primary-700 font-semibold hover:underline ml-1">
                    Register here
                </a>
            </p>

            <!-- Back to Home -->
            <p class="text-center mt-3">
                <a href="${pageContext.request.contextPath}/"
                   class="text-xs text-gray-400 hover:text-gray-600 transition">
                    <i class="fa-solid fa-arrow-left mr-1"></i> Back to Homepage
                </a>
            </p>

        </div>
    </div>

    <!-- Demo Credentials -->
    <div class="mt-6 bg-white bg-opacity-10 rounded-2xl p-5 text-white">
        <p class="text-xs font-semibold uppercase tracking-widest 
                  text-blue-200 mb-3">Demo Credentials</p>
        <div class="space-y-2 text-sm">
            <div class="flex items-center justify-between">
                <span class="text-blue-200">Admin:</span>
                <span class="font-mono text-white text-xs">
                    admin@tms.com / admin123
                </span>
            </div>
        </div>
    </div>

</div>

<script>
    function togglePassword() {
        const pwd = document.getElementById('password');
        const icon = document.getElementById('eyeIcon');
        if (pwd.type === 'password') {
            pwd.type = 'text';
            icon.classList.replace('fa-eye', 'fa-eye-slash');
        } else {
            pwd.type = 'password';
            icon.classList.replace('fa-eye-slash', 'fa-eye');
        }
    }

    // Auto hide alerts
    setTimeout(function() {
        document.querySelectorAll('.auto-hide').forEach(function(el) {
            el.style.transition = 'opacity 0.5s';
            el.style.opacity = '0';
            setTimeout(() => el.remove(), 500);
        });
    }, 4000);
</script>

</body>
</html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register — TMS</title>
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
        .register-gradient {
            background: linear-gradient(135deg, #1e3a8a 0%, #1d4ed8 100%);
        }
        .input-field {
            transition: border-color 0.2s ease, box-shadow 0.2s ease;
        }
        .input-field:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }
        .step { display: none; }
        .step.active { display: block; }
        .step-indicator.active {
            background-color: #1d4ed8;
            color: white;
        }
        .step-indicator.completed {
            background-color: #16a34a;
            color: white;
        }
    </style>
</head>
<body class="min-h-screen bg-gray-50 py-8 px-4">

<div class="max-w-2xl mx-auto">

    <!-- Header -->
    <div class="text-center mb-8">
        <a href="${pageContext.request.contextPath}/" 
           class="inline-flex items-center gap-2 mb-4">
            <div class="bg-primary-700 rounded-xl p-2">
                <i class="fa-solid fa-graduation-cap text-white text-xl"></i>
            </div>
            <span class="font-bold text-xl text-primary-800">TMS</span>
        </a>
        <h1 class="text-3xl font-extrabold text-gray-900">Create Your Account</h1>
        <p class="text-gray-500 text-sm mt-2">
            Fill in your details to register as a trainee
        </p>
    </div>

    <!-- Error Message -->
    <% if (request.getAttribute("error") != null) { %>
    <div class="bg-red-50 border border-red-200 text-red-700 rounded-xl 
                p-4 mb-6 flex items-center gap-3">
        <i class="fa-solid fa-circle-exclamation text-red-500"></i>
        <span class="text-sm"><%= request.getAttribute("error") %></span>
    </div>
    <% } %>

    <!-- Step Indicators -->
    <div class="flex items-center justify-center gap-2 mb-8">
        <div class="flex items-center gap-2">
            <div id="step-ind-1" 
                 class="step-indicator active w-9 h-9 rounded-full flex 
                        items-center justify-center text-sm font-bold 
                        bg-primary-700 text-white transition">1</div>
            <span class="text-xs font-medium text-gray-600 
                         hidden sm:block">Account</span>
        </div>
        <div class="h-px w-8 bg-gray-300"></div>
        <div class="flex items-center gap-2">
            <div id="step-ind-2" 
                 class="step-indicator w-9 h-9 rounded-full flex 
                        items-center justify-center text-sm font-bold 
                        bg-gray-200 text-gray-500 transition">2</div>
            <span class="text-xs font-medium text-gray-600 
                         hidden sm:block">Personal</span>
        </div>
        <div class="h-px w-8 bg-gray-300"></div>
        <div class="flex items-center gap-2">
            <div id="step-ind-3" 
                 class="step-indicator w-9 h-9 rounded-full flex 
                        items-center justify-center text-sm font-bold 
                        bg-gray-200 text-gray-500 transition">3</div>
            <span class="text-xs font-medium text-gray-600 
                         hidden sm:block">Academic</span>
        </div>
        <div class="h-px w-8 bg-gray-300"></div>
        <div class="flex items-center gap-2">
            <div id="step-ind-4" 
                 class="step-indicator w-9 h-9 rounded-full flex 
                        items-center justify-center text-sm font-bold 
                        bg-gray-200 text-gray-500 transition">4</div>
            <span class="text-xs font-medium text-gray-600 
                         hidden sm:block">Location</span>
        </div>
    </div>

    <!-- Form Card -->
    <div class="bg-white rounded-3xl shadow-lg p-8">
        <form action="${pageContext.request.contextPath}/register" 
              method="post" enctype="multipart/form-data" id="registerForm">

            <!-- Step 1: Account Info -->
            <div class="step active" id="step-1">
                <h2 class="text-xl font-bold text-gray-900 mb-1">
                    <i class="fa-solid fa-user-circle text-primary-600 mr-2"></i>
                    Account Information
                </h2>
                <p class="text-gray-500 text-sm mb-6">
                    Create your login credentials
                </p>
                <div class="space-y-5">
                    <div>
                        <label class="block text-sm font-semibold 
                                     text-gray-700 mb-2">Email Address</label>
                        <input type="email" name="email" required
                               placeholder="your@email.com"
                               class="input-field w-full border border-gray-200 
                                      rounded-xl px-4 py-3 text-sm outline-none 
                                      bg-gray-50 focus:bg-white"/>
                    </div>
                    <div>
                        <label class="block text-sm font-semibold 
                                     text-gray-700 mb-2">Password</label>
                        <input type="password" name="password" 
                               id="reg-password" required
                               placeholder="Minimum 8 characters"
                               class="input-field w-full border border-gray-200 
                                      rounded-xl px-4 py-3 text-sm outline-none 
                                      bg-gray-50 focus:bg-white"/>
                    </div>
                    <div>
                        <label class="block text-sm font-semibold 
                                     text-gray-700 mb-2">Confirm Password</label>
                        <input type="password" id="confirm-password" required
                               placeholder="Repeat your password"
                               class="input-field w-full border border-gray-200 
                                      rounded-xl px-4 py-3 text-sm outline-none 
                                      bg-gray-50 focus:bg-white"/>
                        <p id="pwd-error" 
                           class="text-red-500 text-xs mt-1 hidden">
                            Passwords do not match
                        </p>
                    </div>
                    <!-- Photo Upload -->
                    <div>
                        <label class="block text-sm font-semibold 
                                     text-gray-700 mb-2">
                            Profile Photo
                        </label>
                        <div class="flex items-center gap-4">
                            <img id="photo-preview" src="" alt=""
                                 class="hidden w-16 h-16 rounded-full 
                                        object-cover border-2 border-primary-200"/>
                            <input type="file" name="photograph" 
                                   accept="image/*"
                                   onchange="previewImage(this, 'photo-preview')"
                                   class="text-sm text-gray-500 file:mr-4 
                                          file:py-2 file:px-4 file:rounded-lg 
                                          file:border-0 file:text-sm 
                                          file:font-semibold file:bg-primary-50 
                                          file:text-primary-700 
                                          hover:file:bg-primary-100"/>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Step 2: Personal Info -->
            <div class="step" id="step-2">
                <h2 class="text-xl font-bold text-gray-900 mb-1">
                    <i class="fa-solid fa-id-card text-primary-600 mr-2"></i>
                    Personal Information
                </h2>
                <p class="text-gray-500 text-sm mb-6">
                    Your personal and identification details
                </p>
                <div class="space-y-5">
                    <div class="grid grid-cols-2 gap-4">
                        <div>
                            <label class="block text-sm font-semibold 
                                         text-gray-700 mb-2">First Name</label>
                            <input type="text" name="firstName" required
                                   placeholder="John"
                                   class="input-field w-full border border-gray-200 
                                          rounded-xl px-4 py-3 text-sm outline-none 
                                          bg-gray-50 focus:bg-white"/>
                        </div>
                        <div>
                            <label class="block text-sm font-semibold 
                                         text-gray-700 mb-2">Last Name</label>
                            <input type="text" name="lastName" required
                                   placeholder="Doe"
                                   class="input-field w-full border border-gray-200 
                                          rounded-xl px-4 py-3 text-sm outline-none 
                                          bg-gray-50 focus:bg-white"/>
                        </div>
                    </div>
                    <div>
                        <label class="block text-sm font-semibold 
                                     text-gray-700 mb-2">Date of Birth</label>
                        <input type="date" name="birthDate" required
                               class="input-field w-full border border-gray-200 
                                      rounded-xl px-4 py-3 text-sm outline-none 
                                      bg-gray-50 focus:bg-white"/>
                    </div>
                    <div>
                        <label class="block text-sm font-semibold 
                                     text-gray-700 mb-2">Place of Birth</label>
                        <input type="text" name="birthLocation" required
                               placeholder="City, Country"
                               class="input-field w-full border border-gray-200 
                                      rounded-xl px-4 py-3 text-sm outline-none 
                                      bg-gray-50 focus:bg-white"/>
                    </div>
                    <div>
                        <label class="block text-sm font-semibold 
                                     text-gray-700 mb-2">ID Type</label>
                        <select name="idType" required
                                class="input-field w-full border border-gray-200 
                                       rounded-xl px-4 py-3 text-sm outline-none 
                                       bg-gray-50 focus:bg-white">
                            <option value="">Select ID type</option>
                            <option value="PASSPORT">Passport</option>
                            <option value="NATIONAL_ID">National ID</option>
                        </select>
                    </div>
                    <div>
                        <label class="block text-sm font-semibold 
                                     text-gray-700 mb-2">
                            Passport / National ID Number
                        </label>
                        <input type="text" name="passportOrId" required
                               placeholder="ID number"
                               class="input-field w-full border border-gray-200 
                                      rounded-xl px-4 py-3 text-sm outline-none 
                                      bg-gray-50 focus:bg-white"/>
                    </div>
                </div>
            </div>

            <!-- Step 3: Academic Info -->
            <div class="step" id="step-3">
                <h2 class="text-xl font-bold text-gray-900 mb-1">
                    <i class="fa-solid fa-graduation-cap text-primary-600 mr-2"></i>
                    Academic Information
                </h2>
                <p class="text-gray-500 text-sm mb-6">
                    Your education and attendance preferences
                </p>
                <div class="space-y-5">
                    <div>
                        <label class="block text-sm font-semibold 
                                     text-gray-700 mb-2">
                            Level of Education
                        </label>
                        <select name="educationLevel" required
                                class="input-field w-full border border-gray-200 
                                       rounded-xl px-4 py-3 text-sm outline-none 
                                       bg-gray-50 focus:bg-white">
                            <option value="">Select education level</option>
                            <option value="HIGH_SCHOOL">High School</option>
                            <option value="ASSOCIATE">Associate Degree</option>
                            <option value="BACHELOR">Bachelor's Degree</option>
                            <option value="MASTER">Master's Degree</option>
                            <option value="DOCTORATE">Doctorate</option>
                            <option value="OTHER">Other</option>
                        </select>
                    </div>
                    <div>
                        <label class="block text-sm font-semibold 
                                     text-gray-700 mb-2">
                            Preferred Attendance Mode
                        </label>
                        <div class="grid grid-cols-3 gap-3">
                            <label class="cursor-pointer">
                                <input type="radio" name="attendanceMode" 
                                       value="ONLINE" class="peer hidden"/>
                                <div class="border-2 border-gray-200 rounded-xl 
                                            p-4 text-center peer-checked:border-primary-500 
                                            peer-checked:bg-primary-50 transition">
                                    <i class="fa-solid fa-wifi text-primary-600 
                                              text-xl mb-2 block"></i>
                                    <span class="text-xs font-semibold 
                                                 text-gray-700">Online</span>
                                </div>
                            </label>
                            <label class="cursor-pointer">
                                <input type="radio" name="attendanceMode" 
                                       value="FACE_TO_FACE" class="peer hidden"/>
                                <div class="border-2 border-gray-200 rounded-xl 
                                            p-4 text-center peer-checked:border-primary-500 
                                            peer-checked:bg-primary-50 transition">
                                    <i class="fa-solid fa-people-group text-primary-600 
                                              text-xl mb-2 block"></i>
                                    <span class="text-xs font-semibold 
                                                 text-gray-700">Face to Face</span>
                                </div>
                            </label>
                            <label class="cursor-pointer">
                                <input type="radio" name="attendanceMode" 
                                       value="BLENDED" class="peer hidden"/>
                                <div class="border-2 border-gray-200 rounded-xl 
                                            p-4 text-center peer-checked:border-primary-500 
                                            peer-checked:bg-primary-50 transition">
                                    <i class="fa-solid fa-blender text-primary-600 
                                              text-xl mb-2 block"></i>
                                    <span class="text-xs font-semibold 
                                                 text-gray-700">Blended</span>
                                </div>
                            </label>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Step 4: Location -->
            <div class="step" id="step-4">
                <h2 class="text-xl font-bold text-gray-900 mb-1">
                    <i class="fa-solid fa-map-location-dot text-primary-600 mr-2"></i>
                    Location Details
                </h2>
                <p class="text-gray-500 text-sm mb-6">
                    Your birth location and current residence
                </p>
                <div class="space-y-5">
                    <div class="bg-gray-50 rounded-2xl p-5">
                        <p class="text-sm font-bold text-gray-700 mb-4">
                            <i class="fa-solid fa-baby text-primary-500 mr-1"></i>
                            Birth Location
                        </p>
                        <div class="grid grid-cols-2 gap-4">
                            <div>
                                <label class="block text-xs font-semibold 
                                             text-gray-600 mb-2">Country</label>
                                <input type="text" name="birthCountry" required
                                       placeholder="e.g. Rwanda"
                                       class="input-field w-full border border-gray-200 
                                              rounded-xl px-4 py-3 text-sm outline-none 
                                              bg-white"/>
                            </div>
                            <div>
                                <label class="block text-xs font-semibold 
                                             text-gray-600 mb-2">City</label>
                                <input type="text" name="birthCity" required
                                       placeholder="e.g. Kigali"
                                       class="input-field w-full border border-gray-200 
                                              rounded-xl px-4 py-3 text-sm outline-none 
                                              bg-white"/>
                            </div>
                        </div>
                    </div>
                    <div class="bg-gray-50 rounded-2xl p-5">
                        <p class="text-sm font-bold text-gray-700 mb-4">
                            <i class="fa-solid fa-house text-primary-500 mr-1"></i>
                            Current Residence
                        </p>
                        <div class="grid grid-cols-2 gap-4">
                            <div>
                                <label class="block text-xs font-semibold 
                                             text-gray-600 mb-2">Country</label>
                                <input type="text" name="residenceCountry" required
                                       placeholder="e.g. Rwanda"
                                       class="input-field w-full border border-gray-200 
                                              rounded-xl px-4 py-3 text-sm outline-none 
                                              bg-white"/>
                            </div>
                            <div>
                                <label class="block text-xs font-semibold 
                                             text-gray-600 mb-2">City</label>
                                <input type="text" name="residenceCity" required
                                       placeholder="e.g. Kigali"
                                       class="input-field w-full border border-gray-200 
                                              rounded-xl px-4 py-3 text-sm outline-none 
                                              bg-white"/>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Navigation Buttons -->
            <div class="flex justify-between mt-8 pt-6 border-t border-gray-100">
                <button type="button" id="prevBtn" onclick="changeStep(-1)"
                        class="hidden flex items-center gap-2 px-6 py-3 
                               border border-gray-200 text-gray-600 font-semibold 
                               rounded-xl hover:bg-gray-50 transition text-sm">
                    <i class="fa-solid fa-arrow-left"></i> Previous
                </button>
                <div></div>
                <button type="button" id="nextBtn" onclick="changeStep(1)"
                        class="flex items-center gap-2 bg-primary-700 
                               hover:bg-primary-800 text-white font-bold 
                               px-8 py-3 rounded-xl transition text-sm">
                    Next <i class="fa-solid fa-arrow-right"></i>
                </button>
                <button type="submit" id="submitBtn"
                        class="hidden flex items-center gap-2 bg-green-600 
                               hover:bg-green-700 text-white font-bold 
                               px-8 py-3 rounded-xl transition text-sm">
                    <i class="fa-solid fa-user-check"></i> Complete Registration
                </button>
            </div>

        </form>

        <!-- Login Link -->
        <p class="text-center text-sm text-gray-500 mt-6">
            Already have an account?
            <a href="${pageContext.request.contextPath}/login"
               class="text-primary-700 font-semibold hover:underline ml-1">
                Sign in here
            </a>
        </p>
    </div>
</div>

<script>
    let currentStep = 1;
    const totalSteps = 4;

    function changeStep(direction) {
        if (direction === 1 && !validateStep(currentStep)) return;

        document.getElementById('step-' + currentStep).classList.remove('active');
        document.getElementById('step-ind-' + currentStep)
            .classList.remove('active');
        document.getElementById('step-ind-' + currentStep)
            .classList.add('completed');

        currentStep += direction;

        document.getElementById('step-' + currentStep).classList.add('active');
        document.getElementById('step-ind-' + currentStep)
            .classList.add('active');
        document.getElementById('step-ind-' + currentStep)
            .classList.remove('completed');

        document.getElementById('prevBtn')
            .classList.toggle('hidden', currentStep === 1);
        document.getElementById('nextBtn')
            .classList.toggle('hidden', currentStep === totalSteps);
        document.getElementById('submitBtn')
            .classList.toggle('hidden', currentStep !== totalSteps);
    }

    function validateStep(step) {
        if (step === 1) {
            const pwd = document.getElementById('reg-password').value;
            const confirm = document.getElementById('confirm-password').value;
            if (pwd !== confirm) {
                document.getElementById('pwd-error').classList.remove('hidden');
                return false;
            }
            document.getElementById('pwd-error').classList.add('hidden');
        }
        return true;
    }

    function previewImage(input, previewId) {
        if (input.files && input.files[0]) {
            const reader = new FileReader();
            reader.onload = function(e) {
                const preview = document.getElementById(previewId);
                preview.src = e.target.result;
                preview.classList.remove('hidden');
            };
            reader.readAsDataURL(input.files[0]);
        }
    }
</script>

</body>
</html>
<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Sahayak - Connecting Workers & Consumers</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        body { margin: 0; font-family: 'Segoe UI', sans-serif; }
        .hero {
            background: linear-gradient(135deg, #f97316, #ea580c);
            min-height: 100vh;
            display: flex;
            align-items: center;
            color: white;
        }
        .hero h1 { font-size: 3.5rem; font-weight: 900; }
        .hero p { font-size: 1.2rem; opacity: 0.9; }
        .btn-white { background: white; color: #f97316; font-weight: 700; border: none; padding: 12px 30px; border-radius: 8px; font-size: 1rem; }
        .btn-white:hover { background: #fff7ed; color: #ea580c; }
        .btn-outline-white { border: 2px solid white; color: white; font-weight: 700; padding: 12px 30px; border-radius: 8px; font-size: 1rem; background: transparent; }
        .btn-outline-white:hover { background: white; color: #f97316; }
        .features { padding: 80px 0; background: #f8f9fa; }
        .feature-card { background: white; border-radius: 16px; padding: 30px; text-align: center; box-shadow: 0 2px 15px rgba(0,0,0,0.08); height: 100%; }
        .feature-icon { font-size: 2.5rem; color: #f97316; margin-bottom: 15px; }
        .categories { padding: 80px 0; }
        .category-card { background: white; border-radius: 16px; padding: 25px; text-align: center; box-shadow: 0 2px 15px rgba(0,0,0,0.08); transition: transform 0.2s; }
        .category-card:hover { transform: translateY(-5px); }
        .category-icon { font-size: 2rem; color: #f97316; }
        .how-it-works { padding: 80px 0; background: #f8f9fa; }
        .step-number { width: 50px; height: 50px; background: #f97316; color: white; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 1.3rem; font-weight: 700; margin: 0 auto 15px; }
        .footer { background: #1e293b; color: white; padding: 30px 0; text-align: center; }
        .navbar-custom { background: rgba(0,0,0,0.1); padding: 15px 0; }
        .hero-icon { font-size: 10rem; color: rgba(255,255,255,0.3); }
    </style>
</head>
<body>

    <!-- Navbar -->
    <nav class="navbar navbar-dark navbar-custom position-absolute w-100" style="z-index:10;">
        <div class="container">
            <a class="navbar-brand fw-bold fs-4" href="#">
                <i class="fas fa-handshake me-2"></i>Sahayak
            </a>
            <div class="ms-auto d-flex gap-2">
                <a href="login" class="btn btn-outline-white btn-sm">
                    <i class="fas fa-sign-in-alt me-1"></i>Login
                </a>
                <a href="register" class="btn btn-white btn-sm">
                    <i class="fas fa-user-plus me-1"></i>Register
                </a>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-7">
                    <h1>Apna Kaam,<br>Apni Dignity</h1>
                    <p class="mt-3 mb-4">Sahayak connects daily wage workers with consumers at fair, fixed prices. No bargaining. No exploitation. Just honest work.</p>
                    <div class="d-flex gap-3 flex-wrap">
                        <a href="register" class="btn btn-white btn-lg">
                            <i class="fas fa-rocket me-2"></i>Get Started
                        </a>
                        <a href="login" class="btn btn-outline-white btn-lg">
                            <i class="fas fa-sign-in-alt me-2"></i>Login
                        </a>
                    </div>
                </div>
                <div class="col-md-5 text-center mt-4 mt-md-0">
                    <i class="fas fa-handshake hero-icon"></i>
                </div>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="features">
        <div class="container">
            <h2 class="text-center fw-bold mb-2">Why Sahayak?</h2>
            <p class="text-center text-muted mb-5">We solve the real problems of daily wage workers</p>
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="feature-icon"><i class="fas fa-indian-rupee-sign"></i></div>
                        <h5 class="fw-bold">Fixed Fair Rates</h5>
                        <p class="text-muted">No more bargaining. Workers set their own rates and consumers pay fairly.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="feature-icon"><i class="fas fa-shield-halved"></i></div>
                        <h5 class="fw-bold">Verified Workers</h5>
                        <p class="text-muted">All workers are verified and approved by our admin team before listing.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="feature-icon"><i class="fas fa-calendar-check"></i></div>
                        <h5 class="fw-bold">Easy Booking</h5>
                        <p class="text-muted">Book a worker in minutes. Track your booking status in real time.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Categories Section -->
    <section class="categories">
        <div class="container">
            <h2 class="text-center fw-bold mb-2">Our Services</h2>
            <p class="text-center text-muted mb-5">Find the right worker for your needs</p>
            <div class="row g-4 justify-content-center">
                <div class="col-6 col-md-2">
                    <div class="category-card">
                        <div class="category-icon"><i class="fas fa-broom"></i></div>
                        <p class="fw-bold mt-2 mb-0">Maid</p>
                    </div>
                </div>
                <div class="col-6 col-md-2">
                    <div class="category-card">
                        <div class="category-icon"><i class="fas fa-wrench"></i></div>
                        <p class="fw-bold mt-2 mb-0">Plumber</p>
                    </div>
                </div>
                <div class="col-6 col-md-2">
                    <div class="category-card">
                        <div class="category-icon"><i class="fas fa-bolt"></i></div>
                        <p class="fw-bold mt-2 mb-0">Electrician</p>
                    </div>
                </div>
                <div class="col-6 col-md-2">
                    <div class="category-card">
                        <div class="category-icon"><i class="fas fa-hammer"></i></div>
                        <p class="fw-bold mt-2 mb-0">Carpenter</p>
                    </div>
                </div>
                <div class="col-6 col-md-2">
                    <div class="category-card">
                        <div class="category-icon"><i class="fas fa-hard-hat"></i></div>
                        <p class="fw-bold mt-2 mb-0">Daily Worker</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- How It Works -->
    <section class="how-it-works">
        <div class="container">
            <h2 class="text-center fw-bold mb-2">How It Works</h2>
            <p class="text-center text-muted mb-5">Simple 3 step process</p>
            <div class="row g-4 text-center">
                <div class="col-md-4">
                    <div class="step-number">1</div>
                    <h5 class="fw-bold">Register</h5>
                    <p class="text-muted">Create your account as a consumer or worker in minutes.</p>
                </div>
                <div class="col-md-4">
                    <div class="step-number">2</div>
                    <h5 class="fw-bold">Find & Book</h5>
                    <p class="text-muted">Browse workers by category and book at their fixed rate.</p>
                </div>
                <div class="col-md-4">
                    <div class="step-number">3</div>
                    <h5 class="fw-bold">Get Work Done</h5>
                    <p class="text-muted">Worker accepts the booking and gets the job done!</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <p class="mb-1 fw-bold fs-5">
                <i class="fas fa-handshake me-2"></i>Sahayak
            </p>
            <p class="text-muted small">Connecting workers & consumers with dignity and fairness.</p>
            <p class="text-muted small mb-0">© 2026 Sahayak. All rights reserved.</p>
        </div>
    </footer>

</body>
</html>
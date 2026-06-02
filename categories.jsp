<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>MediCare - Categories</title>

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            background-image: url("images/cbg.jpeg");
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
        }

        /* Overlay */
        .overlay{
            min-height:100vh;
            display:flex;
            flex-direction:column;
            background: rgba(0,0,0,0.15);
        }

        /* Top Banner */
        .top-banner {
            width: 100%;
            height: 90px;
            background: rgba(14, 60, 120, 0.75);
            backdrop-filter: blur(8px);
            -webkit-backdrop-filter: blur(8px);
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0 40px;
        }

        .logo {
            font-size: 28px;
            font-weight: bold;
            color: white;
            letter-spacing: 1px;
        }

        

        .home-btn {
            text-decoration: none;
            background: rgba(255,255,255,0.18);
            color: white;
            padding: 10px 20px;
            border-radius: 10px;
            font-weight: bold;
            border: 1px solid rgba(255,255,255,0.25);
            transition: 0.3s;
        }

        .home-btn:hover {
            background: rgba(255,255,255,0.28);
            transform: translateY(-2px);
        }

        /* Main Container */
        .container {
            flex: 1;
            width: 90%;
            max-width: 1200px;
            margin: 40px auto;
            text-align: center;
        }

        .container h2 {
            color: #ffffff;
            font-size: 34px;
            margin-bottom: 12px;
            text-shadow: 0 0 6px rgba(0,0,0,0.4);
        }

        .container p {
            color: #eef3ff;
            font-size: 16px;
            margin-bottom: 35px;
            text-shadow: 0 0 4px rgba(0,0,0,0.3);
        }

        /* Categories Grid */
        .categories {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 25px;
            justify-items: center;
        }

        /* Category Card */
        .card {
            width: 220px;
            height: 200px;
            background: rgba(255,255,255,0.92);
            border-radius: 18px;
            box-shadow: 0 8px 18px rgba(0,0,0,0.18);
            text-decoration: none;
            color: #d94f70;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            transition: transform 0.3s, box-shadow 0.3s, background 0.3s;
        }

        .card:hover {
            transform: translateY(-8px) scale(1.03);
            box-shadow: 0 14px 24px rgba(0,0,0,0.28);
            background: #dff7fb;
        }

        .card i {
            font-size: 52px;
            margin-bottom: 14px;
            color: #0e5c94;
        }

        .card .name {
            font-size: 19px;
            font-weight: bold;
        }

        /* Back Button below grid */
        .back-wrapper {
            margin-top: 35px;
        }

        .back-btn {
            display: inline-block;
            text-decoration: none;
            background: linear-gradient(45deg, #123f8d, #c76c90);
            color: white;
            padding: 12px 26px;
            border-radius: 10px;
            font-weight: bold;
            font-size: 16px;
            transition: 0.3s;
            box-shadow: 0 6px 15px rgba(0,0,0,0.2);
        }

        .back-btn:hover {
            transform: scale(1.05);
            box-shadow: 0 0 15px #e7e9eb, 0 0 30px #2caaaa;
        }

        /* Footer */
        .footer {
            background: rgba(8, 60, 148, 0.95);
            color: white;
            text-align: center;
            padding: 22px;
            margin-top: auto;
        }

        .footer-links {
            margin-bottom: 10px;
        }

        .footer-links a {
            color: white;
            text-decoration: none;
            margin: 0 10px;
            font-weight: bold;
        }

        .footer-links a:hover {
            text-decoration: underline;
        }

        /* Responsive */
        @media (max-width: 900px) {
            .categories {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 768px) {
            .top-banner {
                flex-direction: column;
                justify-content: center;
                gap: 10px;
                height: auto;
                padding: 15px 20px;
                text-align: center;
            }

            .logo {
                font-size: 24px;
            }

            .card {
                width: 170px;
                height: 160px;
            }

            .card i {
                font-size: 42px;
            }

            .card .name {
                font-size: 16px;
            }

            .container h2 {
                font-size: 28px;
            }
        }

        @media (max-width: 500px) {
            .categories {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>

<div class="overlay">

    <!-- Top Banner -->
    <header class="top-banner">
        <div class="logo">💊 MediCare</div>
       
    </header>

    <!-- Main Content -->
    <div class="container">
        <h2>Select Medicine Category</h2>
        <p>Choose a category to explore medicines and healthcare products.</p>

        <div class="categories">
            <a href="category.jsp?cat=1" class="card">
                <i class="fas fa-pills"></i>
                <div class="name">Pain & Relief</div>
            </a>

            <a href="category.jsp?cat=2" class="card">
                <i class="fas fa-first-aid"></i>
                <div class="name">First Aid</div>
            </a>

            <a href="category.jsp?cat=3" class="card">
                <i class="fas fa-syringe"></i>
                <div class="name">Cold & Cough</div>
            </a>

            <a href="category.jsp?cat=4" class="card">
                <i class="fas fa-hand-holding-droplet"></i>
                <div class="name">Skin Care</div>
            </a>

            <a href="category.jsp?cat=5" class="card">
                <i class="fas fa-heartbeat"></i>
                <div class="name">Diabetes Care</div>
            </a>

            <a href="category.jsp?cat=6" class="card">
                <i class="fas fa-eye"></i>
                <div class="name">Eye Care</div>
            </a>
        </div>

        <div class="back-wrapper">
            <a href="home.jsp" class="back-btn">⬅ Back to Home Page</a>
        </div>
    </div>

    <!-- Footer -->
    <div class="footer">
        <div class="footer-links">
            <a href="home.jsp">Home</a> |
            <a href="category.jsp">Products</a> |
            <a href="contact.jsp">Contact</a>
        </div>
        © 2026 MediCare Online Pharmacy | Stay Healthy 💙
    </div>

</div>

</body>
</html>
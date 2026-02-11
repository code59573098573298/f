<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SleepSync Instagram Post</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            background: #1a1a1a;
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
        }
        
        .post-container {
            width: 1080px;
            height: 1080px;
            position: relative;
            overflow: hidden;
            background: linear-gradient(135deg, #065f46 0%, #10b981 50%, #ffffff 100%);
        }
        
        .bamboo-side {
            position: absolute;
            left: 0;
            top: 0;
            width: 50%;
            height: 100%;
            background: linear-gradient(180deg, rgba(6, 95, 70, 0.9) 0%, rgba(16, 185, 129, 0.8) 100%);
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 60px;
        }
        
        .bamboo-illustration {
            width: 300px;
            height: 400px;
            position: relative;
        }
        
        .bamboo-stalk {
            position: absolute;
            bottom: 0;
            width: 40px;
            background: linear-gradient(90deg, #d4f5d4 0%, #86efac 50%, #22c55e 100%);
            border-radius: 20px;
            box-shadow: inset -5px 0 10px rgba(0,0,0,0.1);
        }
        
        .bamboo-stalk:nth-child(1) { left: 50px; height: 350px; }
        .bamboo-stalk:nth-child(2) { left: 110px; height: 280px; }
        .bamboo-stalk:nth-child(3) { left: 170px; height: 320px; }
        .bamboo-stalk:nth-child(4) { left: 230px; height: 250px; }
        
        .bamboo-joint {
            position: absolute;
            width: 44px;
            height: 8px;
            background: #15803d;
            border-radius: 4px;
            left: -2px;
        }
        
        .leaf {
            position: absolute;
            width: 60px;
            height: 20px;
            background: linear-gradient(90deg, #22c55e, #86efac);
            border-radius: 0 50% 0 50%;
            transform-origin: left center;
        }
        
        .mist {
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            height: 150px;
            background: linear-gradient(to top, rgba(255,255,255,0.4), transparent);
            filter: blur(20px);
        }
        
        .mattress-side {
            position: absolute;
            right: 0;
            top: 0;
            width: 50%;
            height: 100%;
            background: #f8fafc;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 60px;
        }
        
        .mattress-cutaway {
            width: 350px;
            height: 250px;
            position: relative;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 25px 50px -12px rgba(0,0,0,0.25);
        }
        
        .layer {
            position: absolute;
            left: 0;
            right: 0;
            display: flex;
            align-items: center;
            padding: 0 20px;
        }
        
        .layer-bamboo {
            top: 0;
            height: 35%;
            background: linear-gradient(90deg, #dcfce7 0%, #86efac 100%);
            border-bottom: 3px solid #22c55e;
        }
        
        .layer-foam {
            top: 35%;
            height: 40%;
            background: linear-gradient(90deg, #f1f5f9 0%, #e2e8f0 50%, #cbd5e1 100%);
        }
        
        .layer-base {
            bottom: 0;
            height: 25%;
            background: linear-gradient(90deg, #475569 0%, #334155 100%);
        }
        
        .coil {
            position: absolute;
            width: 30px;
            height: 60px;
            background: linear-gradient(180deg, #f97316 0%, #ea580c 100%);
            border-radius: 15px;
            box-shadow: 0 0 20px rgba(249, 115, 22, 0.6);
            animation: pulse 2s ease-in-out infinite;
        }
        
        @keyframes pulse {
            0%, 100% { opacity: 0.6; transform: scale(1); }
            50% { opacity: 1; transform: scale(1.05); }
        }
        
        .coil:nth-child(4) { left: 40px; top: 50%; }
        .coil:nth-child(5) { left: 100px; top: 45%; }
        .coil:nth-child(6) { left: 160px; top: 55%; }
        .coil:nth-child(7) { left: 220px; top: 48%; }
        .coil:nth-child(8) { left: 280px; top: 52%; }
        
        .diagonal-text {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%) rotate(-45deg);
            font-size: 120px;
            font-weight: 900;
            color: rgba(255,255,255,0.95);
            text-shadow: 0 10px 30px rgba(0,0,0,0.3);
            letter-spacing: -5px;
            white-space: nowrap;
            z-index: 10;
        }
        
        .top-text {
            position: absolute;
            top: 80px;
            left: 0;
            right: 0;
            text-align: center;
            font-size: 48px;
            font-weight: 800;
            color: #ffffff;
            text-shadow: 0 4px 10px rgba(0,0,0,0.3);
            letter-spacing: 8px;
            z-index: 20;
        }
        
        .bottom-text {
            position: absolute;
            bottom: 100px;
            left: 0;
            right: 0;
            text-align: center;
            font-size: 36px;
            font-weight: 700;
            color: #065f46;
            z-index: 20;
        }
        
        .arrow {
            display: inline-block;
            margin-left: 10px;
            animation: bounce 1s infinite;
        }
        
        @keyframes bounce {
            0%, 100% { transform: translateX(0); }
            50% { transform: translateX(10px); }
        }
        
        .logo {
            position: absolute;
            bottom: 40px;
            right: 40px;
            font-size: 24px;
            font-weight: 700;
            color: rgba(6, 95, 70, 0.3);
            letter-spacing: 2px;
        }
    </style>
</head>
<body>
    <div class="post-container">
        <div class="top-text">THE $15B SECRET</div>
        
        <div class="bamboo-side">
            <div class="bamboo-illustration">
                <div class="bamboo-stalk">
                    <div class="bamboo-joint" style="top: 30%;"></div>
                    <div class="bamboo-joint" style="top: 60%;"></div>
                    <div class="leaf" style="top: 25%; left: 30px; transform: rotate(-30deg);"></div>
                    <div class="leaf" style="top: 55%; left: 30px; transform: rotate(-20deg);"></div>
                </div>
                <div class="bamboo-stalk">
                    <div class="bamboo-joint" style="top: 35%;"></div>
                    <div class="bamboo-joint" style="top: 65%;"></div>
                    <div class="leaf" style="top: 30%; left: 35px; transform: rotate(25deg);"></div>
                </div>
                <div class="bamboo-stalk">
                    <div class="bamboo-joint" style="top: 25%;"></div>
                    <div class="bamboo-joint" style="top: 55%;"></div>
                    <div class="leaf" style="top: 20%; left: 30px; transform: rotate(-35deg);"></div>
                    <div class="leaf" style="top: 50%; left: 35px; transform: rotate(30deg);"></div>
                </div>
                <div class="bamboo-stalk">
                    <div class="bamboo-joint" style="top: 40%;"></div>
                    <div class="leaf" style="top: 35%; left: 30px; transform: rotate(-25deg);"></div>
                </div>
                <div class="mist"></div>
            </div>
        </div>
        
        <div class="mattress-side">
            <div class="mattress-cutaway">
                <div class="layer layer-bamboo">
                    <span style="color: #166534; font-weight: 700; font-size: 14px;">ORGANIC BAMBOO COVER</span>
                </div>
                <div class="layer layer-foam">
                    <span style="color: #64748b; font-weight: 600; font-size: 14px;">PRESSURE-RELIEF CORE</span>
                    <div class="coil"></div>
                    <div class="coil"></div>
                    <div class="coil"></div>
                    <div class="coil"></div>
                    <div class="coil"></div>
                </div>
                <div class="layer layer-base">
                    <span style="color: #94a3b8; font-weight: 600; font-size: 14px;">SUPPORT BASE</span>
                </div>
            </div>
        </div>
        
        <div class="diagonal-text">GROWN NOT MADE</div>
        
        <div class="bottom-text">World Record Attempt <span class="arrow">→</span></div>
        
        <div class="logo">SLEEPSYNC</div>
    </div>
</body>
</html>

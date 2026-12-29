<%@page import="java.util.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>AI Recommendations - Smart Donation</title>
    <link rel="stylesheet" href="https://unpkg.com/aos@next/dist/aos.css" />
    <style>
        body { font-family: 'Poppins', sans-serif; background: #f4f7f6; margin: 0; }
        .header { background: #34495e; color: white; padding: 20px; text-align: center; }
        .container { max-width: 800px; margin: 20px auto; padding: 10px; }
        .ngo-card { 
            background: white; margin-bottom: 20px; padding: 20px; 
            border-radius: 12px; box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            position: relative; border-left: 5px solid #bdc3c7;
        }
        /* AI Recommended Style */
        .best-match { border-left: 8px solid #f1c40f; background: #fffdf2; }
        .badge { 
            background: #f1c40f; color: black; padding: 5px 12px; 
            border-radius: 20px; font-size: 12px; font-weight: bold;
            position: absolute; top: 15px; right: 15px;
        }
        .urgency-high { color: #e74c3c; font-weight: bold; }
        .btn-donate { 
            background: #27ae60; color: white; border: none; 
            padding: 10px 20px; border-radius: 5px; cursor: pointer;
        }
    </style>
</head>
<body>

<div class="header">
    <h1>AI Smart Matching Results</h1>
    <p>Recommended NGOs for: <strong><%= request.getAttribute("searchedItem") %></strong></p>
</div>

<div class="container">
    <% 
        List<Map<String, String>> ngos = (List<Map<String, String>>) request.getAttribute("recommendedNGOs");
        if (ngos != null && !ngos.isEmpty()) {
            for (int i = 0; i < ngos.size(); i++) {
                Map<String, String> ngo = ngos.get(i);
                // Pehla result sabse urgent hai (AI Recommendation)
                String extraClass = (i == 0) ? "best-match" : "";
    %>
        <div class="ngo-card <%= extraClass %>" data-aos="fade-up" data-aos-delay="<%= i * 100 %>">
            <% if (i == 0) { %>
                <span class="badge">⭐ AI BEST MATCH</span>
            <% } %>
            
            <h3><%= ngo.get("name") %></h3>
            <p><strong>Location:</strong> <%= ngo.get("city") %></p>
            <p><strong>Urgency Level:</strong> <span class="urgency-high"><%= ngo.get("urgency") %>/5</span></p>
            
            <button class="btn-donate" onclick="alert('Proceeding to donate to <%= ngo.get("name") %>')">Donate Now</button>
        </div>
    <% 
            }
        } else {
    %>
        <div class="ngo-card" style="text-align: center;">
            <h3>No NGOs found for this item yet.</h3>
            <a href="donor_dashboard.jsp">Try another category</a>
        </div>
    <% } %>
</div>

<script src="https://unpkg.com/aos@next/dist/aos.js"></script>
<script>AOS.init();</script>
</body>
</html>
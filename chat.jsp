<%@ page contentType="text/html;charset=UTF-8" %>

<%
String msg = request.getParameter("msg");

if(msg == null || msg.trim().equals("")){
    out.print("🤖 Ask me about medicines or services.");
    return;
}

msg = msg.toLowerCase();

String reply = "🤖 Sorry, I didn't understand. Try medicine name or help.";

/* ================= GREETING ================= */
if(msg.contains("hi") || msg.contains("hello") || msg.contains("hey")){
    reply = "👋 Hello! Welcome to MediCare Pharmacy.";
}

/* ================= PAYMENT ================= */
else if(msg.contains("payment") || msg.contains("pay")){
    reply = "💳 Payment Methods Available:<br>"
          + "✔ UPI<br>"
          + "✔ GPay<br>"
          + "✔ Net Banking<br>"
          + "✔ Card<br>"
          + "✔ PayPal";
}

/* ================= ORDER ================= */
else if(msg.contains("order")){
    reply = "🛒 To order medicines:<br>1. Select category<br>2. Choose medicine<br>3. Click Buy";
}

/* ================= DELIVERY ================= */
else if(msg.contains("delivery")){
    reply = "🚚 Delivery within 2-3 working days.";
}

/* ================= LOGIN ================= */
else if(msg.contains("login")){
    reply = "🔐 Click Login button at top right.";
}

/* ================= CONTACT ================= */
else if(msg.contains("contact")){
    reply = "📞 Contact Support: +91-9876543210";
}

/* ================= CART ================= */
else if(msg.contains("cart")){
    reply = "🧺 Cart stores selected medicines before checkout.";
}

/* ================= PAIN MEDICINES ================= */
else if(msg.contains("paracetamol")){
    reply = "💊 Paracetamol: Used for fever and body pain relief.";
}
else if(msg.contains("aspirin")){
    reply = "💊 Aspirin: Pain relief and blood thinner.";
}
else if(msg.contains("volini")){
    reply = "💊 Volini Spray: Muscle and joint pain relief.";
}
else if(msg.contains("combiflam")){
    reply = "💊 Combiflam: Reduces inflammation and pain.";
}
else if(msg.contains("diclofenac")){
    reply = "💊 Diclofenac Gel: Topical joint pain relief.";
}
else if(msg.contains("ibuprofen")){
    reply = "💊 Ibuprofen: Anti-inflammatory pain medicine.";
}
else if(msg.contains("tramadol")){
    reply = "💊 Tramadol: Strong painkiller (Prescription required).";
}

/* ================= FIRST AID ================= */
else if(msg.contains("band aid")){
    reply = "🩹 Band-Aid: Covers minor cuts and wounds.";
}
else if(msg.contains("dettol")){
    reply = "🧪 Dettol: Antiseptic liquid for wound cleaning.";
}
else if(msg.contains("burn cream")){
    reply = "🔥 Burn Cream: Used for minor burns.";
}

/* ================= COLD ================= */
else if(msg.contains("cough syrup")){
    reply = "🍯 Cough Syrup: Relieves dry cough.";
}
else if(msg.contains("sinarest")){
    reply = "💊 Sinarest: Cold and congestion relief.";
}
else if(msg.contains("cetirizine")){
    reply = "💊 Cetirizine: Allergy medicine.";
}

/* ================= SKIN ================= */
else if(msg.contains("aloe")){
    reply = "🌿 Aloe Vera Gel: Cooling skin moisturizer.";
}
else if(msg.contains("sunscreen")){
    reply = "🌞 Sunscreen: Protects skin from UV rays.";
}
else if(msg.contains("calamine")){
    reply = "🧴 Calamine: Relieves itching and rashes.";
}

/* ================= DIABETES ================= */
else if(msg.contains("metformin")){
    reply = "💊 Metformin: Controls blood sugar levels.";
}
else if(msg.contains("glucometer")){
    reply = "🩸 Glucometer: Measures blood sugar.";
}
else if(msg.contains("insulin")){
    reply = "💉 Insulin Syringe: Used for insulin injection.";
}

/* ================= EYE ================= */
else if(msg.contains("eye drops")){
    reply = "👁 Eye Drops: Lubricates dry eyes.";
}
else if(msg.contains("eye gel")){
    reply = "❄ Cooling Eye Gel: Reduces eye strain.";
}

/* ================= IMMUNITY ================= */
else if(msg.contains("vitamin")){
    reply = "🍊 Vitamin tablets Boosts immunity.";
}
else if(msg.contains("bye")){
    reply = "Thank you for visiting MediCare,Bye👋🏻";
}
out.print(reply);
%>
<%@ Page Title="" Language="C#" MasterPageFile="~/Master.Master" AutoEventWireup="true" CodeBehind="BookASession.aspx.cs" Inherits="YanivZur.BookASession" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
   <title>יניב צור | הזמן</title>
  <link rel="stylesheet" href="./css/Order.css">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
  <main runat="server">
    <section class="order-form">
      <h1>הזמן מפגש</h1>
      <form id="orderForm" action="#" method="post" novalidate>
        <div class="form-group">
          <label for="name">שם מלא:</label>
          <input type="text" id="name" name="name" required minlength="2" pattern="^[\u0590-\u05FF\s]{2,}$">
          <span class="error-message"></span>
        </div>

        <div class="form-group">
          <label for="email">אימייל:</label>
          <input type="email" id="email" name="email" required>
          <span class="error-message"></span>
        </div>

        <div class="form-group">
          <label for="date">תאריך רצוי למפגש:</label>
          <input type="text" id="date" name="date" placeholder="DD.MM.YY" maxlength="5" required>
          <span class="error-message"></span>
        </div>

        <div class="form-group">
          <label for="time">שעה רצויה למפגש:</label>
          <input type="text" id="time" name="time" placeholder="HH:MM" maxlength="5" required>
          <span class="error-message"></span>
        </div>

        <div class="form-group">
          <label for="notes">הערות נוספות:</label>
          <textarea id="notes" name="notes" maxlength="500"></textarea>
          <span class="char-counter">0 / 500</span>
        </div>

        <button type="submit">שלח הזמנה</button>
      </form>
    </section>
  </main>
  <script src="./js/Order.js"></script>
</asp:Content>

<%@ Page Title="" Language="C#" MasterPageFile="~/Master.Master" AutoEventWireup="true" CodeBehind="ContactPage.aspx.cs" Inherits="YanivZur.ContactPage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
  <link rel="stylesheet" href="css/ContactPage.css">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
  <main>
      <section class="contactPage">
    <div class="contactCard">
      <h1>אשמח לשמוע ממך</h1>
      <p>
        אם משהו באתר דיבר אליך, או שיש נושא שהיית רוצה לקדם —
        אפשר לפנות אליי באחד מהערוצים הבאים.
        השיחה הראשונה היא הזדמנות להכיר ולבדוק יחד אם זה מדויק.
      </p>

      <div class="contactMethods">
        <a class="contactMethod" href="tel:0523290213">
          טלפון
          <span>0523290213</span>
        </a>

        <a class="contactMethod" href="mailto:zur4809@gmail.com">
          אימייל
          <span>zur4809@gmail.com</span>
        </a>
      </div>

      <div class="contactFooter">
        אין צורך להכין כלום מראש — מספיק רצון לשיחה פתוחה וכנה.
      </div>
    </div>
  </section>
  </main>
</asp:Content>

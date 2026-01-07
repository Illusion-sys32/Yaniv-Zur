<%@ Page Title="" Language="C#" MasterPageFile="~/Master.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="YanivZur.Home" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
      <link rel="stylesheet" href="./css/Home.css">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
 <main class="page">
    <!-- HERO -->
    <header class="hero" id="top">
      <div class="container hero__inner">
        <div class="hero__content">
          <p class="badge">אימון אישי • העצמה • דיוק מטרות</p>

          <h1>יניב צור — מאמן להעצמה ודיוק אישי</h1>
          <p class="subtitle">ההזדמנות שלך לפיתוח “האני המיטבי” להשגת המטרה שלך</p>

          <p class="lead">
            אם יש משהו שחשוב לך לקדם — אבל משהו עוצר בדרך — נעשה סדר, נדייק מטרה,
            ונבנה תוכנית פעולה ברורה שתוכל/י להתחיל ליישם כבר השבוע.
          </p>

          <div class="trustline">
            <span class="trustchip"> שיחה ראשונה קצרה</span>
            <span class="trustchip"> דיסקרטי</span>
            <span class="trustchip"> ממוקד תוצאה</span>
          </div>

          <div class="actions">
            <a class="btn btn--primary" href="./ContactPage.aspx">קבע/י שיחה</a>
            <a class="btn btn--ghost" href="#how">איך זה עובד?</a>
          </div>

          <p class="micro">מספיק רצון לצעד אחד קדימה — משם זה כבר תהליך.</p>
        </div>

        <aside class="hero__card" aria-label="מה תקבל/י?">
          <h3>מה תקבל/י בתהליך?</h3>
          <ul class="benefits">
            <li><span class="dot"></span> בהירות: מה באמת חשוב לך עכשיו</li>
            <li><span class="dot"></span> זיהוי כוחות מקדמים ומעכבים</li>
            <li><span class="dot"></span> תוכנית פעולה פשוטה ליישום</li>
          </ul>

          <div class="card__cta">
            <p class="smallmuted">רוצה להתחיל בקטן?</p>
            <a class="btn btn--primary btn--full" href="./ContactPage.aspx">שלח/י הודעה</a>
          </div>
        </aside>
      </div>
    </header>

    <!-- VALUES -->
    <section class="section">
      <div class="container">
        <h2 class="sectionTitle">מה אני מביא לתהליך</h2>

        <div class="cards3">
          <article class="card">
            <h3>הקשבה</h3>
            <p>גם למה שנאמר, וגם למה שלא. לקצב, לרגש, ולמה שמסתתר מתחת לפני השטח.</p>
          </article>

          <article class="card">
            <h3>פרקטיות</h3>
            <p>תהליך מנוהל ויישומי. לא נשארים רק בדיבור — יוצאים עם צעדים ברורים.</p>
          </article>

          <article class="card">
            <h3>גמישות מחשבתית</h3>
            <p>מזהים “אוטומטים” ותבניות שמנהלות אותך — ובונים דרך חדשה שעובדת עבורך.</p>
          </article>
        </div>
      </div>
    </section>

    <!-- HOW -->
    <section class="section section--muted" id="how">
      <div class="container">
        <h2 class="sectionTitle">איך זה עובד בפועל</h2>

        <div class="steps">
          <div class="step">
            <div class="step__num">1</div>
            <h3>מיפוי</h3>
            <p>מבינים מה קורה עכשיו: מה מניע ומה מעכב.</p>
          </div>

          <div class="step">
            <div class="step__num">2</div>
            <h3>דיוק יעד</h3>
            <p>מנסחים מטרה ברורה שאפשר להתקדם אליה בפועל.</p>
          </div>

          <div class="step">
            <div class="step__num">3</div>
            <h3>תוכנית פעולה</h3>
            <p>בונים צעדים יישומיים + כלים להטמעה ולעקביות.</p>
          </div>
        </div>

        <p class="noteCenter">
          לרוב המטרה מתחדדת אחרי כמה מפגשים — וזה חלק טבעי מהתהליך.
        </p>
      </div>
    </section>

    <!-- WHO -->
    <section class="section" id="who">
      <div class="container split">
        <div class="panel">
          <h2 class="sectionTitle">למי זה מתאים?</h2>
          <p class="text">
            לכל מי שרוצה להתקדם, לשנות כיוון או לקבל החלטה — ולא רוצה להישאר לבד עם זה.
          </p>
          <ul class="bullets">
            <li>קריירה והתקדמות מקצועית</li>
            <li>זוגיות ותקשורת בינאישית</li>
            <li>אורח חיים בריא והרגלים</li>
            <li>ביטחון עצמי, מיקוד ועקביות</li>
          </ul>
        </div>

        <div class="panel panel--glow">
          <h2 class="sectionTitle">המסר הפשוט</h2>
          <p class="text">
            שינוי טוב מתחיל בצעד שמזיז מהמצוי הלאה.
            אני פה כדי להפוך את הצעד הזה לברור, אפשרי ויישומי.
          </p>
          <a class="btn btn--primary" href="#contact">בוא/י נתחיל</a>
        </div>
      </div>
      
    </section>
    </main>

      



    <!-------------------------------->
    <!-- Log In SighUp -->
    <!------------------------------>
    <dialog open="true" id="authDialog">
      <form action="" id="LogIn_Form">
        <div class="EmailContainer">
          <label for="LogIn_Email">אימייל</label>
          <input type="email" id="LogIn_Email" name="LogIn_Email">
        </div>
        <div class="PassContainer">
          <label for="LogIn_Pass">סיסמא</label>
          <input type="password" id="LogIn_Pass" name="LogIn_Pass">
          <p id="passwordMessage"></p>
        </div>
    
        <button type="submit" id="LogInSubmitBTN" class="FormBtn" action="LogIn">התחבר</button>
      </form>
      <div id="or">
        <span></span>
        <h1>או</h1>
        <span></span>
      </div>
      <button type="button" id="SignUpBTN" class="FormBtn" action="SignUp">הירשם</button>
      <h3 id="Later" action="None" class="FormBtn">בפעם הבאה</h3>
    </dialog>
    <div class="" id="dialogBG"></div>
     <script src="./js/Auth.js"></script>
</asp:Content>

<%@ Page Title="" Language="C#" MasterPageFile="~/Master.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs"
  Inherits="YanivZur.About" %>
  <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="css/About.css">
  </asp:Content>
  <asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <main>
      <section class="aboutPage">
        <header class="aboutHeader">
          <h1>יניב צור — מאמן להעצמה ודיוק אישי</h1>
          <p class="sub">ההזדמנות שלך לפיתוח ה"אני המיטבי" להשגת המטרה שלך</p>
        </header>

        <div class="aboutLayout">
          <!-- LEFT / FIRST: Facts about me -->
          <aside class="aboutCard" aria-label="עובדות עליי">
            <h2>עובדות עליי</h2>

            <div class="facts">
              <div class="fact">
                <span>מי אני</span>
                <small>בן 53, נשוי + 2 מתבגרים, מהצפון.</small>
              </div>

              <div class="fact">
                <span>השכלה והסמכה</span>
                <small>
                  תואר ראשון ושני במנהל עסקים (התמחות בשיווק).<br />
                  בוגר קורס הסמכת מאמנים מטעם גומא-גבים (מוכרים בלשכת המאמנים).
                </small>
              </div>

              <div class="fact">
                <span>איך אני עובד</span>
                <small>אימון פרונטלי / מקוון.</small>
              </div>

              <div class="fact">
                <span>ניסיון מקצועי</span>
                <small>
                  ניסיון רב בארץ ובחו"ל בתחומי תפעול, שירות, מכירות, ייעוץ ארגוני ורכש —
                  לצד ניסיון בתהליכי התפתחות והעצמה של אנשים בנקודות קבלת החלטה שונות.
                </small>
              </div>
            </div>
          </aside>

          <!-- RIGHT: Main content with breathing space -->
          <article class="aboutCard" aria-label="על התהליך והגישה">
            <h2>הגישה שלי</h2>
            <p>
              אני מאמין שלכל אחד.ת מגיעה הזדמנות למיקסום הפוטנציאל שלו.ה לכדי השגת מטרה שהגדיר.ה.
              ניסיון החיים שלי – האישי והתעסוקתי – זימן לי חוויות מהן צמחתי ולמדתי על עצמי, על אנשים ועל תהליכים.
              מתוך כך פיתחתי זווית ראייה שמקדמת יצירתיות וגמישות מחשבתית בתהליך האימון.
            </p>

            <hr class="softDivider" />

            <h2>איך נראה תהליך האימון</h2>
            <p>
              כמאמן, אני מוביל את המתאמן.ת להבנה מוחשית של הכוחות המניעים ומעכבים אותו.ה,
              בונה איתו.ה תוכנית פעולה, ומקנה כלים להטמעתה — כך שאפשר לצעוד קדימה לכיוון היעד המבוקש.
              כל זאת באמצעות ניהול תהליך COACHING בהקשבה ושיתוף פעולה.
            </p>

            <div class="quote">
              אני נהנה לראות את הניצוץ בעיניי המתאמן.ת — בזכות ההכרה בעוד גילוי תודעתי במהלך המפגש.
            </div>

            <hr class="softDivider" />

            <h2>למי זה מתאים?</h2>
            <p>
              האימון מתאים לכל אדם (עדיף מגיל 22+). לרוב, הבקשה/המטרה האימונית מתגבשת (מזוקקת) לאחר מספר מפגשים.
              מרכז התהליך הוא האדם עצמו, והמהות של תהליך השינוי יכולה "להתגלגל" לתחומים שונים:
              קריירה מתאימה, זוגיות מיטיבה, תקשורת בינאישית, אורח חיים בריא ועוד.
            </p>

            <hr class="softDivider" />

            <h2>העוצמות שאני מביא לתהליך</h2>
            <h3>הקשבה</h3>
            <p>גם למה שלא נאמר, כמו גם לקול הפנימי שב“מקור”.</p>

            <h3>פרקטיות</h3>
            <p>כינוס לתהליך מנוהל ויישומי, המותאם לצורך ולדרך.</p>

            <h3>גמישות מחשבתית</h3>
            <p>איתגור ההתנהלות על פי ה“אוטומט” ותבניות מחשבתיות.</p>

            <hr class="softDivider" />

            <h2>הערך הייחודי שלי</h2>
            <p>
              תהליך אימוני טוב יכול להסב השפעה מקדמת באופן עוצמתי.
              מדובר בהבנה אמיצה ששינוי מקדם מתחיל בצעד שמזיז מהמצוי הלאה.
              זהו מסע משותף (בד"כ 12–14 מפגשים) לפריצת דרך — תהיה אשר תהיה —
              אל עבר השגת מטרת האימון.
            </p>
          </article>
        </div>

        <div class="tableWrap" role="region" aria-label="טבלת נושאי אימון" tabindex="0">
          <table class="topicsTable">
            <thead>
              <tr>
                <th scope="col"> </th>
                <th scope="col">קריירה</th>
                <th scope="col">זוגיות</th>
                <th scope="col">יחסי אנוש</th>
              </tr>
            </thead>

            <tbody>
              <tr>
                <th scope="row">נושאי אימון</th>
                <td>
                  <ul class="tList">
                    <li>ביטחון תעסוקתי</li>
                    <li>התפתחות לתפקיד הבא</li>
                    <li>מקום העבודה המיטבי עבורי</li>
                  </ul>
                </td>
                <td>
                  <ul class="tList">
                    <li>משמעות זוגיות עבורי</li>
                    <li>איפה אני בתוך הזוגיות</li>
                    <li>מה היא זוגיות מיטבית עבורי</li>
                  </ul>
                </td>
                <td>
                  <ul class="tList">
                    <li>ביטחון עצמי</li>
                    <li>תקשורת בין־אישית</li>
                    <li>מי אני רוצה להיות בתקשורת עם האחר</li>
                    <li>מיומנויות ניהול שיחה</li>
                  </ul>
                </td>
              </tr>

              <tr>
                <th scope="row">מספר מפגשים מומלץ</th>
                <td>בד״כ 12–14 (מותאם אישית)</td>
                <td>בד״כ 12–14 (מותאם אישית)</td>
                <td>בד״כ 12–14 (מותאם אישית)</td>
              </tr>

              <tr>
                <th scope="row">אפשרות לליווי בהטמעה</th>
                <td>כן — בין מפגשים ובדגש יישומי</td>
                <td>כן — בין מפגשים ובדגש יישומי</td>
                <td>כן — בין מפגשים ובדגש יישומי</td>
              </tr>
            </tbody>
          </table>
        </div>
      </section>

    </main>

  </asp:Content>
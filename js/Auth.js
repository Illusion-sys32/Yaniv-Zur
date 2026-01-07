

document.addEventListener('DOMContentLoaded', function () {
  const LogInPass = document.getElementById('LogIn_Pass');
  const authDialog = document.getElementById('authDialog');
  const passwordMessage = document.getElementById('passwordMessage');
  const authBackdrop = document.getElementById('dialogBG');
  const userState = localStorage.getItem('userState');
  
  if (userState == null || userState === 'guest') {
    showAouthDialog(authDialog, authBackdrop);
  }
  
  LogInPass.addEventListener('input', function () {
    ValidatePassword();
  });

  function ValidatePassword() {
    const minLength = 8;

    pass = LogInPass.value;
    if (pass.length < minLength) {
      passwordMessage.innerText = "הסיסמא חייבת להיות לפחות " + minLength + " תווים.";
      return false;
    }
    passwordMessage.innerText = "";
    return true;
  }

  document.querySelectorAll('.FormBtn').forEach(button => {
    button.addEventListener('click', function () {
      const action = this.getAttribute('action');
      afterFormValidation(action, authDialog, authBackdrop);
    });
  });


});
function showAouthDialog(authDialog, Backdrop) {
  authDialog.style.display = "flex";
  Backdrop.style.display = "block";
}


function removeSignInUpForm(authDialog, Backdrop) {
  authDialog.style.display = "none";
  Backdrop.style.display = "none";
}

function SignUp() {

}

function LogIn() {

}

function afterFormValidation(Action, authDialog, authBackdrop) {
  switch (Action) {
    case "LogIn":
      LogIn();
      
      break;
    case "SignUp":
      SignUp();
      break;
    case "None":
      removeSignInUpForm(authDialog, authBackdrop);
      localStorage.setItem('userState', 'guest');
      break;
    default:
      console.error("Unknown action: " + Action);
  }
}
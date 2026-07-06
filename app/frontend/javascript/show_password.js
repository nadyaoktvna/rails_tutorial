document.addEventListener("DOMContentLoaded", function() {
  
  // 1. Logika untuk Password Utama
  const toggleButton = document.getElementById("toggle-password");
  const passwordField = document.getElementById("password-field");
  const eyeIcon = document.getElementById("eye-icon");

  if (toggleButton && passwordField && eyeIcon) {
    toggleButton.addEventListener("click", function() {
      const type = passwordField.type === "password" ? "text" : "password";
      passwordField.type = type;
      eyeIcon.classList.toggle("bi-eye");
      eyeIcon.classList.toggle("bi-eye-slash");
    });
  }

  // 2. Logika untuk Password Konfirmasi
  const toggleButtonConf = document.getElementById("toggle-password-confirmation");
  const passwordFieldConf = document.getElementById("password-confirmation-field");
  const eyeIconConf = document.getElementById("eye-icon-confirmation");

  if (toggleButtonConf && passwordFieldConf && eyeIconConf) {
    toggleButtonConf.addEventListener("click", function() {
      const type = passwordFieldConf.type === "password" ? "text" : "password";
      passwordFieldConf.type = type;
      eyeIconConf.classList.toggle("bi-eye");
      eyeIconConf.classList.toggle("bi-eye-slash");
    });
  }
});

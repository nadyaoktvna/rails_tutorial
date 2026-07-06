// app/javascript/custom/micropost_form.js

document.addEventListener("DOMContentLoaded", () => {
  const actualBtn = document.getElementById('micropost_image');
  const fileChosen = document.getElementById('file-chosen');
  const clearBtn = document.getElementById('clear-file');

  if (actualBtn) {
    actualBtn.addEventListener('change', function(){
      if (this.files && this.files.length > 0) {
        const fileName = this.files[0].name;
        fileChosen.textContent = fileName.length > 20 ? fileName.substring(0, 17) + '...' : fileName;
        fileChosen.style.color = "green";
        clearBtn.classList.remove('d-none');
      }
    });

    clearBtn.addEventListener('click', function() {
      actualBtn.value = '';
      fileChosen.textContent = 'No file chosen';
      fileChosen.style.color = "inherit";
      clearBtn.classList.add('d-none');
    });
  }
});

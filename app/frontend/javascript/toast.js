function success(message) {
  show('success', message);
}

function error(message) {
  show('error', message);
}

function info(message) {
  show('info', message);
}

function show(type, message) {
  const body = document.body;

  // Создаем контейнер для toast'ов если его нет
  if (body && !body.contains(document.querySelector('.toast-container'))) {
    const toastContainer = document.createElement('div');
    toastContainer.classList.add('toast-container', 'fixed', 'top-4', 'right-4', 'z-50', 'flex', 'flex-col', 'gap-2');
    body.append(toastContainer);
  }

  const toast = document.createElement('div');
  
  function remove() {
    toast.classList.add('opacity-0', 'translate-x-full');
    setTimeout(() => {
      toast.remove();
      // Удаляем контейнер если больше нет toast'ов
      if (body && !document.querySelector('.toast-container')?.querySelector('.toast')) {
        document.querySelector('.toast-container')?.remove();
      }
    }, 300);
  }

  // Базовые стили
  toast.classList.add('toast', 'flex', 'items-center', 'p-4', 'mb-2', 'text-sm', 'rounded-lg', 'shadow-lg', 'border-l-4', 'transition-all', 'duration-300', 'max-w-md');
  
  // Стили в зависимости от типа
  if (type === 'success') {
    toast.classList.add('text-green-800', 'bg-green-50', 'border-green-500');
    toast.innerHTML = `
      <div class="flex items-center gap-3 w-full">
        <div class="flex-shrink-0">
          <i class="fas fa-check-circle text-green-500 text-xl"></i>
        </div>
        <div class="flex-1 font-exo">${message}</div>
        <button class="flex-shrink-0 ml-auto text-green-500 hover:text-green-700 transition-colors close-toast">
          <i class="fas fa-times"></i>
        </button>
      </div>
    `;
  } else if (type === 'error') {
    toast.classList.add('text-red-800', 'bg-red-50', 'border-red-500');
    toast.innerHTML = `
      <div class="flex items-center gap-3 w-full">
        <div class="flex-shrink-0">
          <i class="fas fa-exclamation-circle text-red-500 text-xl"></i>
        </div>
        <div class="flex-1 font-exo">${message}</div>
        <button class="flex-shrink-0 ml-auto text-red-500 hover:text-red-700 transition-colors close-toast">
          <i class="fas fa-times"></i>
        </button>
      </div>
    `;
  } else {
    toast.classList.add('text-blue-800', 'bg-blue-50', 'border-blue-500');
    toast.innerHTML = `
      <div class="flex items-center gap-3 w-full">
        <div class="flex-shrink-0">
          <i class="fas fa-info-circle text-blue-500 text-xl"></i>
        </div>
        <div class="flex-1 font-exo">${message}</div>
        <button class="flex-shrink-0 ml-auto text-blue-500 hover:text-blue-700 transition-colors close-toast">
          <i class="fas fa-times"></i>
        </button>
      </div>
    `;
  }
  
  // Обработчик закрытия
  toast.querySelector('.close-toast')?.addEventListener('click', remove);

  document.querySelector('.toast-container')?.append(toast);

  // Анимация появления
  setTimeout(() => toast.classList.add('toast-visible'), 10);
  
  // Автоматическое скрытие через 5 секунд
  setTimeout(remove, 5000);
}

const toast = { success, error, info };

export default toast;



function debounce(func, wait) {
  let timeout;
  return function executedFunction(...args) {
    const later = () => {
      clearTimeout(timeout);
      func(...args);
    };
    clearTimeout(timeout);
    timeout = setTimeout(later, wait);
  };
}

function throttle(func, limit) {
  let inThrottle;
  return function() {
    const args = arguments;
    const context = this;
    if (!inThrottle) {
      func.apply(context, args);
      inThrottle = true;
      setTimeout(() => inThrottle = false, limit);
    }
  };
}


// Utility – escape HTML to prevent XSS in messages
const escapeHTML = (str) => {
  if (typeof str !== 'string') return '';
  return str.replace(/&/g, '&amp;')
            .replace(/</g, '&lt;')
            .replace(/>/g, '&gt;')
            .replace(/"/g, '&quot;')
            .replace(/'/g, '&#039;');
};


// Format price according to normalization rules:
// - If price < 10: show one decimal point (e.g., "9.0")
// - If price >= 10: round and add comma separators for thousands (e.g., "100,000")
function formatPrice(price) {
  if (!price || price === '0' || price === '0.0') return null;
  
  const priceFloat = parseFloat(price);
  if (isNaN(priceFloat)) return price;
  
  if (priceFloat < 10) {
    // For prices less than 10, show one decimal point
    return priceFloat.toFixed(1);
  } else {
    // For prices 10 or greater, round and add comma separators for thousands
    return Math.round(priceFloat).toLocaleString();
  }
}

function loadContentorTracking(article_id, user_id = null) {
  if (!article_id) return;    
  const contentorData = {
    id: article_id
  };
  
  if (user_id) {
    contentorData.user = user_id;
  }
  
  // Send tracking data via fetch
  const url = `https://ticks.contentor.io/?d=${encodeURIComponent(JSON.stringify(contentorData))}`;
  
  fetch(url, {
    method: 'GET',
    mode: 'no-cors' // Required for cross-origin requests
  }).catch(error => {
    // Silently handle errors as tracking should not break the user experience
    console.debug('Contentor tracking error:', error);
  });
}

function showMessage(message, type = 'error') {
  // for now we only support one message at a time
  clearMessages();
  
  // Bootstrap alert classes
  const alertClass = type === 'success' ? 'alert-success' : 'alert-danger';
  const iconClass = type === 'success' ? 'fa-check-circle' : 'fa-exclamation-circle';
  
  // Create message element using Bootstrap alerts
  const $messageDiv = $(`
    <div class="alert ${alertClass} fade show text-center" role="alert">
      <i class="fas ${iconClass} me-2"></i>
      ${message}
    </div>
  `);
  
  // Add click handler to dismiss the message
  $messageDiv.on('click', function() {
    $(this).addClass('fade-out');
    setTimeout(() => {
      $(this).remove();
    }, 300);
  });
  
  // Use the dedicated flash messages container
  const $container = $('#flash-messages-container');
  
  if ($container.length) {   
    // Insert at the top of the container
    $container.prepend($messageDiv);
    
    // Auto remove success messages after 5 seconds
    if (type === 'success') {
      setTimeout(() => {
        $messageDiv.addClass('fade-out');
        setTimeout(() => {
          $messageDiv.remove();
        }, 300);
      }, 5000);
    }
  }
}

function clearMessages() {
  // Remove all flash messages
  $('.alert, .message-alert').remove();
}

function showToast(message, type = 'info') {
  // Create a simple toast message
  const $toast = $('<div>')
    .addClass(`alert alert-${type} alert-dismissible fade show position-fixed`)
    .css({
      'top': '20px',
      'right': '20px',
      'z-index': '10000',
      'min-width': '300px'
    })
    .html(`
      ${message}
      <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    `);
  
  $('body').append($toast);
  
  // Auto-remove after 5 seconds
  setTimeout(() => {
    $toast.alert('close');
  }, 5000);
}

// Handle Ruby-side flash messages
// Initialize flash messages when DOM is ready
$(document).ready(function() {
  const $flashContainer = $('#flash-messages-container');
  
  if ($flashContainer.length) {
    const $alert = $flashContainer.find('.alert');
    
    if ($alert.length) {
      // Add click handler to dismiss the message
      $alert.on('click', function() {
        $(this).addClass('fade-out');
        setTimeout(() => {
          $flashContainer.remove();
        }, 300);
      });
      
      // Auto remove success messages after 5 seconds
      if ($alert.hasClass('alert-success')) {
        setTimeout(() => {
          $alert.addClass('fade-out');
          setTimeout(() => {
            $flashContainer.remove();
          }, 300);
        }, 5000);
      }
    }
  }
});

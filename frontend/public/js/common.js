// Common API utilities and helper functions

// Use relative path to work with any proxy configuration
const API_BASE_URL = '';

// API request helper
async function apiRequest(endpoint, options = {}) {
  try {
    console.log(`API Request: ${endpoint}`);
    const response = await fetch(`${API_BASE_URL}${endpoint}`, {
      headers: {
        'Content-Type': 'application/json',
        ...options.headers
      },
      ...options
    });
    
    console.log(`API Response status: ${response.status}`);
    
    if (!response.ok) {
      const errorText = await response.text();
      console.error(`API Error: ${response.status} - ${errorText}`);
      throw new Error(`HTTP error! status: ${response.status}`);
    }
    
    const data = await response.json();
    console.log(`API Success:`, data);
    return data;
  } catch (error) {
    console.error('API request failed:', error);
    showAlert(`API hatası: ${error.message}`, 'danger');
    throw error;
  }
}

// Format currency
function formatCurrency(amount, showDecimals = false) {
  if (amount === null || amount === undefined) return '₺0';
  const formatter = new Intl.NumberFormat('tr-TR', {
    style: 'currency',
    currency: 'TRY',
    minimumFractionDigits: showDecimals ? 2 : 0,
    maximumFractionDigits: showDecimals ? 2 : 0
  });
  return formatter.format(amount);
}

// Format number
function formatNumber(num, decimals = 0) {
  if (num === null || num === undefined) return '0';
  return new Intl.NumberFormat('tr-TR', {
    minimumFractionDigits: decimals,
    maximumFractionDigits: decimals
  }).format(num);
}

// Format percentage
function formatPercentage(value, decimals = 1) {
  if (value === null || value === undefined) return '0%';
  return `${formatNumber(value, decimals)}%`;
}

// Show loading spinner
function showLoading() {
  const overlay = document.createElement('div');
  overlay.className = 'loading-overlay';
  overlay.id = 'loadingOverlay';
  overlay.innerHTML = `
    <div class="text-center">
      <div class="spinner-border text-primary" role="status">
        <span class="visually-hidden">Yükleniyor...</span>
      </div>
      <p class="mt-3 text-muted">Veriler yükleniyor...</p>
    </div>
  `;
  document.body.appendChild(overlay);
}

// Hide loading spinner
function hideLoading() {
  const overlay = document.getElementById('loadingOverlay');
  if (overlay) {
    overlay.remove();
  }
}

// Show alert message
function showAlert(message, type = 'info') {
  const alertDiv = document.createElement('div');
  alertDiv.className = `alert alert-${type} alert-dismissible fade show position-fixed`;
  alertDiv.style.cssText = 'top: 20px; right: 20px; z-index: 9999; min-width: 300px;';
  alertDiv.innerHTML = `
    ${message}
    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
  `;
  document.body.appendChild(alertDiv);
  
  setTimeout(() => {
    alertDiv.remove();
  }, 5000);
}

// Get status badge HTML
function getStatusBadge(status) {
  const badges = {
    'Yıldız Personel': '<span class="badge badge-success">⭐ Yıldız Personel</span>',
    'Verimli': '<span class="badge badge-info">✓ Verimli</span>',
    'Geliştirilmeli': '<span class="badge badge-warning">⚠ Geliştirilmeli</span>'
  };
  return badges[status] || status;
}

// Get risk badge HTML
function getRiskBadge(risk) {
  const badges = {
    'Low': '<span class="badge badge-success">✓ Düşük Risk</span>',
    'Medium': '<span class="badge badge-warning">⚠ Orta Risk</span>',
    'High': '<span class="badge badge-danger">✗ Yüksek Risk</span>'
  };
  return badges[risk] || risk;
}

// Set active navigation
function setActiveNav(pageName) {
  const navLinks = document.querySelectorAll('.nav-link');
  navLinks.forEach(link => {
    if (link.getAttribute('href') === pageName) {
      link.classList.add('active');
    } else {
      link.classList.remove('active');
    }
  });
}

// Chart.js default configuration
if (typeof Chart !== 'undefined') {
  Chart.defaults.font.family = '-apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif';
  Chart.defaults.color = '#64748b';
  Chart.defaults.plugins.legend.display = true;
  Chart.defaults.plugins.legend.position = 'bottom';
}

// Export functions
if (typeof module !== 'undefined' && module.exports) {
  module.exports = {
    apiRequest,
    formatCurrency,
    formatNumber,
    formatPercentage,
    showLoading,
    hideLoading,
    showAlert,
    getStatusBadge,
    getRiskBadge,
    setActiveNav
  };
}

// Cart Page JavaScript - Server-side Implementation
document.addEventListener('DOMContentLoaded', function() {
    // Initialize cart functionality
    initializeCart();
});

function initializeCart() {
    // Add event listeners for quantity controls
    document.querySelectorAll('.quantity-input').forEach(input => {
        input.addEventListener('change', function() {
            const form = this.closest('form');
            if (form) {
                form.submit();
            }
        });
    });
    
    // Add loading effects to buttons
    document.querySelectorAll('.btn').forEach(button => {
        button.addEventListener('click', function() {
            if (!this.disabled) {
                this.style.opacity = '0.7';
                this.style.pointerEvents = 'none';
            }
        });
    });
    
    // Add confirmation for remove buttons
    document.querySelectorAll('.remove-form').forEach(form => {
        form.addEventListener('submit', function(e) {
            if (!confirm('Are you sure you want to remove this item from your cart?')) {
                e.preventDefault();
            }
        });
    });
}

function updateQuantity(foodId, change) {
    const input = document.getElementById('qty-' + foodId);
    if (input) {
        let newQuantity = parseInt(input.value) + change;
        if (newQuantity < 1) newQuantity = 1;
        input.value = newQuantity;
        
        // Submit the form
        const form = input.closest('form');
        if (form) {
            form.submit();
        }
    }
}

function removeItem(foodId) {
    if (confirm('Are you sure you want to remove this item from your cart?')) {
        const form = document.createElement('form');
        form.method = 'POST';
        form.action = 'CartServlet';
        
        const actionInput = document.createElement('input');
        actionInput.type = 'hidden';
        actionInput.name = 'action';
        actionInput.value = 'remove';
        form.appendChild(actionInput);
        
        const foodIdInput = document.createElement('input');
        foodIdInput.type = 'hidden';
        foodIdInput.name = 'foodId';
        foodIdInput.value = foodId;
        form.appendChild(foodIdInput);
        
        document.body.appendChild(form);
        form.submit();
    }
}

function proceedToCheckout() {
    const checkoutBtn = document.querySelector('.btn-primary[href="checkout.jsp"]');
    if (checkoutBtn) {
        checkoutBtn.style.opacity = '0.7';
        checkoutBtn.style.pointerEvents = 'none';
        checkoutBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Loading...';
        window.location.href = 'checkout.jsp';
    }
}

function continueShopping() {
    const menuBtn = document.querySelector('.btn-secondary[href="menu.jsp"]');
    if (menuBtn) {
        menuBtn.style.opacity = '0.7';
        menuBtn.style.pointerEvents = 'none';
        menuBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Loading...';
        window.location.href = 'menu.jsp';
    }
}

// Add smooth animations
function addCartAnimations() {
    const cartItems = document.querySelectorAll('.cart-item');
    cartItems.forEach((item, index) => {
        item.style.opacity = '0';
        item.style.transform = 'translateY(20px)';
        
        setTimeout(() => {
            item.style.transition = 'all 0.3s ease';
            item.style.opacity = '1';
            item.style.transform = 'translateY(0)';
        }, index * 100);
    });
}

// Initialize animations when page loads
document.addEventListener('DOMContentLoaded', function() {
    addCartAnimations();
});

// Add hover effects to cart items
function addHoverEffects() {
    const cartItems = document.querySelectorAll('.cart-item');
    
    cartItems.forEach(item => {
        item.addEventListener('mouseenter', function() {
            this.style.transform = 'translateY(-5px)';
            this.style.boxShadow = '0 10px 25px rgba(0,0,0,0.15)';
        });
        
        item.addEventListener('mouseleave', function() {
            this.style.transform = 'translateY(0)';
            this.style.boxShadow = '0 5px 15px rgba(0,0,0,0.1)';
        });
    });
}

// Initialize hover effects
document.addEventListener('DOMContentLoaded', function() {
    addHoverEffects();
});

// Show notification function
function showNotification(message, type = 'success') {
    const existingNotification = document.querySelector('.notification');
    if (existingNotification) {
        existingNotification.remove();
    }
    
    const notification = document.createElement('div');
    notification.className = `notification ${type}`;
    notification.style.cssText = `
        position: fixed;
        top: 20px;
        right: 20px;
        background: ${type === 'success' ? '#4CAF50' : '#f44336'};
        color: white;
        padding: 15px 20px;
        border-radius: 5px;
        z-index: 1000;
        animation: slideIn 0.3s ease;
        box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        font-weight: 500;
    `;
    notification.textContent = message;
    
    document.body.appendChild(notification);
    
    const style = document.createElement('style');
    style.textContent = `
        @keyframes slideIn {
            from {
                transform: translateX(100%);
                opacity: 0;
            }
            to {
                transform: translateX(0);
                opacity: 1;
            }
        }
    `;
    document.head.appendChild(style);
    
    setTimeout(() => {
        notification.remove();
        style.remove();
    }, 3000);
}
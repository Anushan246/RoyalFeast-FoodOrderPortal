// Menu Page JavaScript with 25 Real Food Items with Unique Images
document.addEventListener('DOMContentLoaded', function() {
    loadMenuItems();
    setupCategoryFilters();
    setupSearch();
    updateCartCount();
});

function loadMenuItems() {
    // 25 Real food items with unique and appropriate images for each dish
    const menuItems = [
        {
            id: 1,
            name: "Butter Chicken",
            description: "Creamy, rich and flavorful Indian curry with tender chicken pieces",
            price: 280,
            rating: 4.8,
            category: "North Indian",
            image: "https://images.unsplash.com/photo-1565557623262-b51c2513a641?w=400&h=300&fit=crop"
        },
        {
            id: 2,
            name: "Masala Dosa",
            description: "Crispy rice crepe with spicy potato filling and coconut chutney",
            price: 80,
            rating: 4.7,
            category: "South Indian",
            image: "https://foodiewish.com/wp-content/uploads/2020/05/Masala-Dosa-Recipe.jpg"
        },
        {
            id: 3,
            name: "Hyderabadi Biryani",
            description: "Aromatic basmati rice with tender meat and authentic spices",
            price: 250,
            rating: 4.9,
            category: "Biryani",
            image: "https://th.bing.com/th/id/OIP.z_Cp-ukdSnN08CmmAsmdDgHaLH?o=7rm=3&rs=1&pid=ImgDetMain&o=7&rm=3"
        },
        {
            id: 4,
            name: "Pizza Margherita",
            description: "Classic Italian pizza with fresh mozzarella and basil",
            price: 350,
            rating: 4.6,
            category: "Italian",
            image: "https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=400&h=300&fit=crop"
        },
        {
            id: 5,
            name: "Thai Green Curry",
            description: "Classic Thai curry with vegetables and coconut milk",
            price: 350,
            rating: 4.5,
            category: "Asian",
            image: "https://th.bing.com/th/id/OIP.rDEPyRiGghf2OD4YwZPABgAAAA?w=200&h=200&c=12&rs=1&p=0&o=6&cb=thws4&pid=23.1"
        },
        {
            id: 6,
            name: "Gulab Jamun",
            description: "Soft milk-solid balls in sweet sugar syrup",
            price: 90,
            rating: 4.9,
            category: "Dessert",
            image: "https://tse3.mm.bing.net/th/id/OIP.kq4e7jHaSt3t1BAKFKVjNgHaHa?rs=1&pid=ImgDetMain&o=7&rm=3"
        },
        {
            id: 7,
            name: "Chicken Tikka",
            description: "Grilled chicken skewers with aromatic spices",
            price: 260,
            rating: 4.8,
            category: "North Indian",
            image: "https://th.bing.com/th/id/OIP.62Wq4oDNhZK3TN6ZLbs2vwHaGt?o=7rm=3&rs=1&pid=ImgDetMain&o=7&rm=3"
        },
        {
            id: 8,
            name: "Idli Sambar",
            description: "Steamed rice cakes served with lentil soup",
            price: 60,
            rating: 4.4,
            category: "South Indian",
            image: "https://foodiewish.com/wp-content/uploads/2020/04/Idli-Sambar-Recipe-728x518.jpg"
        },
        {
            id: 9,
            name: "Veg Biryani",
            description: "Aromatic rice with fresh vegetables and spices",
            price: 180,
            rating: 4.5,
            category: "Biryani",
            image: "https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=400&h=300&fit=crop&crop=center"
        },
        {
            id: 10,
            name: "Pasta Alfredo",
            description: "Creamy pasta with mushrooms and parmesan cheese",
            price: 320,
            rating: 4.5,
            category: "Italian",
            image: "https://www.modernhoney.com/wp-content/uploads/2018/08/Fettuccine-Alfredo-Recipe-1.jpg"
        },
        {
            id: 11,
            name: "Sushi Platter",
            description: "Fresh and delicious Japanese delicacy",
            price: 600,
            rating: 4.9,
            category: "Asian",
            image: "https://th.bing.com/th/id/OIP.lfBykfb88wKQB_1YMg6oiAHaHC?o=7rm=3&rs=1&pid=ImgDetMain&o=7&rm=3"
        },
        {
            id: 12,
            name: "Rasmalai",
            description: "Cottage cheese dumplings in sweet milk",
            price: 120,
            rating: 4.8,
            category: "Dessert",
            image: "https://tse3.mm.bing.net/th/id/OIP.q7dpi4X8j5UBNjT_EhibfwHaHV?rs=1&pid=ImgDetMain&o=7&rm=3"
        },
        {
            id: 13,
            name: "Dal Makhani",
            description: "Creamy black lentils cooked overnight",
            price: 150,
            rating: 4.6,
            category: "North Indian",
            image: "https://tse1.mm.bing.net/th/id/OIP.iMyPqPqqrg2Hg3mNSt8hoQHaEK?rs=1&pid=ImgDetMain&o=7&rm=3"
        },
        {
            id: 14,
            name: "Vada Pav",
            description: "Spicy potato fritter in soft bread with chutney",
            price: 40,
            rating: 4.3,
            category: "South Indian",
            image: "https://th.bing.com/th/id/R.56bd82313b68cc6f97c1d2be58cac0a8?rik=enmYccrgxA8SZA&riu=http%3a%2f%2f3.bp.blogspot.com%2f-Ogzd8gXUkhg%2fVReRVMCaUVI%2fAAAAAAAAAVc%2fn_yC8Rm1_gs%2fs1600%2f09-Vada-Pav.jpg&ehk=qzDO%2fCXgmZyNXgpjQdg%2fOCzkolkuWGIQ6kMUPu%2bpAQY%3d&risl=&pid=ImgRaw&r=0"
        },
        {
            id: 15,
            name: "Chicken Biryani",
            description: "Fragrant rice with tender chicken and spices",
            price: 220,
            rating: 4.7,
            category: "Biryani",
            image: "https://tse3.mm.bing.net/th/id/OIP.k4xC3lQs22-ibkUtKVCYVAHaFj?rs=1&pid=ImgDetMain&o=7&rm=3"
        },
        {
            id: 16,
            name: "Lasagna",
            description: "Layered pasta with meat sauce and cheese",
            price: 380,
            rating: 4.7,
            category: "Italian",
            image: "https://tse2.mm.bing.net/th/id/OIP.4cEkCH2sVJfNw4t-rdMUigHaE8?rs=1&pid=ImgDetMain&o=7&rm=3"
        },
        {
            id: 17,
            name: "Pad Thai",
            description: "Stir-fried rice noodles with shrimp and peanuts",
            price: 280,
            rating: 4.4,
            category: "Asian",
            image: "https://th.bing.com/th/id/OIP.xUHMLZp8XvJXyGlEd3vyFAHaHa?o=7rm=3&rs=1&pid=ImgDetMain&o=7&rm=3"
        },
        {
            id: 18,
            name: "Kulfi",
            description: "Traditional Indian ice cream with cardamom",
            price: 80,
            rating: 4.6,
            category: "Dessert",
            image: "https://th.bing.com/th/id/OIP.YDO1zFCIdHHsv6qkVkq-lQHaHa?o=7rm=3&rs=1&pid=ImgDetMain&o=7&rm=3"
        },
        {
            id: 19,
            name: "Paneer Tikka",
            description: "Grilled cottage cheese with spices",
            price: 200,
            rating: 4.5,
            category: "North Indian",
            image: "https://th.bing.com/th/id/OIP.-ndMbbnDa5vPzgLYrBbLMgHaE7?w=289&h=192&c=7&r=0&o=7&pid=1.7&rm=3"
        },
        {
            id: 20,
            name: "Upma",
            description: "Semolina breakfast with vegetables",
            price: 50,
            rating: 4.2,
            category: "South Indian",
            image: "https://tse4.mm.bing.net/th/id/OIP.boBBw90ShLIHl5l9pQvbQgHaE7?rs=1&pid=ImgDetMain&o=7&rm=3"
        },
        {
            id: 21,
            name: "Mutton Biryani",
            description: "Fragrant rice with tender mutton and spices",
            price: 280,
            rating: 4.8,
            category: "Biryani",
            image: "https://tse2.mm.bing.net/th/id/OIP.pK3hTwN_FIWMmNhocPG9tgHaHa?rs=1&pid=ImgDetMain&o=7&rm=3"
        },
        {
            id: 22,
            name: "Risotto",
            description: "Creamy Italian rice dish with mushrooms",
            price: 420,
            rating: 4.6,
            category: "Italian",
            image: "https://tse1.mm.bing.net/th/id/OIP.fL1tLqHt6SZRMntz6IDWAAAAAA?rs=1&pid=ImgDetMain&o=7&rm=3"
        },
        {
            id: 23,
            name: "Dim Sum",
            description: "Steamed Chinese dumplings with various fillings",
            price: 320,
            rating: 4.7,
            category: "Asian",
            image: "https://tse1.explicit.bing.net/th/id/OIP.-OcDXy8BaCGmIvr4p3_64gHaER?rs=1&pid=ImgDetMain&o=7&rm=3"
        },
        {
            id: 24,
            name: "Jalebi",
            description: "Crispy sweet pretzel-shaped dessert",
            price: 70,
            rating: 4.5,
            category: "Dessert",
            image: "https://th.bing.com/th/id/R.ebf00c0df8d033eb4559c63ea9ef9e81?rik=VvS6gp3VYXWDLQ&riu=http%3a%2f%2frecipes.timesofindia.com%2fphoto%2f53099699.cms&ehk=6a4KDqN4ldnVGme4C5ujN3oarGD%2boXp27I8zyCyux%2b4%3d&risl=&pid=ImgRaw&r=0"
        },
        {
            id: 25,
            name: "Rogan Josh",
            description: "Aromatic lamb curry with Kashmiri spices",
            price: 320,
            rating: 4.8,
            category: "North Indian",
            image: "https://th.bing.com/th/id/R.22003c1631159f2c31b3253c5434ec76?rik=Ttc4r89KIs0OOw&riu=http%3a%2f%2fwww.archanaskitchen.com%2fimages%2farchanaskitchen%2f1-Author%2fShaheen_Ali%2fKashmiri_Rogan_Josh.jpg&ehk=eG9ODF%2bJfnqfWKoCEJ%2bYDPalZKPPlpdB4C05qSpuy7o%3d&risl=&pid=ImgRaw&r=0"
        }
    ];

    displayMenuItems(menuItems);
}

function displayMenuItems(items) {
    const menuGrid = document.getElementById('menuGrid');
    menuGrid.innerHTML = '';

    items.forEach(item => {
        const menuItem = document.createElement('div');
        menuItem.className = 'menu-item';
        menuItem.dataset.category = item.category;
        
        menuItem.innerHTML = `
            <div class="menu-item-image-container">
                <img src="${item.image}" alt="${item.name}" class="menu-item-image">
                <div class="menu-item-badge">${item.category}</div>
            </div>
            <div class="menu-item-content">
                <h3 class="menu-item-title">${item.name}</h3>
                <p class="menu-item-description">${item.description}</p>
                <div class="menu-item-meta">
                    <span class="menu-item-price">₹${item.price}</span>
                    <div class="menu-item-rating">
                        ${generateStars(item.rating)}
                        <span>${item.rating}</span>
                    </div>
                </div>
                <button class="add-to-cart-btn" onclick="addToCart(${item.id}, '${item.name}', ${item.price}, '${item.image}')">
                    <i class="fas fa-plus"></i> Add to Cart
                </button>
            </div>
        `;
        
        menuGrid.appendChild(menuItem);
    });
}

function generateStars(rating) {
    let stars = '';
    const fullStars = Math.floor(rating);
    const hasHalfStar = rating % 1 !== 0;
    
    for (let i = 1; i <= 5; i++) {
        if (i <= fullStars) {
            stars += '<i class="fas fa-star"></i>';
        } else if (i === fullStars + 1 && hasHalfStar) {
            stars += '<i class="fas fa-star-half-alt"></i>';
        } else {
            stars += '<i class="far fa-star"></i>';
        }
    }
    
    return stars;
}

function setupCategoryFilters() {
    const categoryButtons = document.querySelectorAll('.category-btn');
    
    categoryButtons.forEach(button => {
        button.addEventListener('click', function() {
            categoryButtons.forEach(btn => btn.classList.remove('active'));
            this.classList.add('active');
            
            const category = this.dataset.category;
            filterMenuItems(category);
        });
    });
}

function filterMenuItems(category) {
    const menuItems = document.querySelectorAll('.menu-item');
    
    menuItems.forEach(item => {
        if (category === 'all' || item.dataset.category === category) {
            item.style.display = 'block';
            item.style.opacity = '0';
            item.style.transform = 'translateY(20px)';
            setTimeout(() => {
                item.style.opacity = '1';
                item.style.transform = 'translateY(0)';
            }, 100);
        } else {
            item.style.display = 'none';
        }
    });
}

function setupSearch() {
    const searchInput = document.getElementById('searchInput');
    
    searchInput.addEventListener('input', function() {
        const searchTerm = this.value.toLowerCase();
        const menuItems = document.querySelectorAll('.menu-item');
        
        menuItems.forEach(item => {
            const title = item.querySelector('.menu-item-title').textContent.toLowerCase();
            const description = item.querySelector('.menu-item-description').textContent.toLowerCase();
            
            if (title.includes(searchTerm) || description.includes(searchTerm)) {
                item.style.display = 'block';
                item.style.opacity = '0';
                item.style.transform = 'translateY(20px)';
                setTimeout(() => {
                    item.style.opacity = '1';
                    item.style.transform = 'translateY(0)';
                }, 100);
            } else {
                item.style.display = 'none';
            }
        });
    });
}

function addToCart(id, name, price, image) {
    // Create a form to submit to CartServlet
    const form = document.createElement('form');
    form.method = 'POST';
    form.action = 'CartServlet';
    
    // Add form fields
    const actionInput = document.createElement('input');
    actionInput.type = 'hidden';
    actionInput.name = 'action';
    actionInput.value = 'add';
    form.appendChild(actionInput);
    
    const foodIdInput = document.createElement('input');
    foodIdInput.type = 'hidden';
    foodIdInput.name = 'foodId';
    foodIdInput.value = id;
    form.appendChild(foodIdInput);
    
    const quantityInput = document.createElement('input');
    quantityInput.type = 'hidden';
    quantityInput.name = 'quantity';
    quantityInput.value = '1';
    form.appendChild(quantityInput);
    
    // Submit the form
    document.body.appendChild(form);
    form.submit();
}

function updateCartCount() {
    // For now, we'll set a default count since we're using server-side cart
    // In a real implementation, you might want to make an AJAX call to get the cart count
    const cartCountElement = document.getElementById('cartCount');
    if (cartCountElement) {
        cartCountElement.textContent = '0'; // This will be updated when user visits cart page
    }
}

function showNotification(message) {
    const existingNotification = document.querySelector('.notification');
    if (existingNotification) {
        existingNotification.remove();
    }
    
    const notification = document.createElement('div');
    notification.className = 'notification';
    notification.style.cssText = `
        position: fixed;
        top: 20px;
        right: 20px;
        background: #4CAF50;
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

function addHoverEffects() {
    const menuItems = document.querySelectorAll('.menu-item');
    
    menuItems.forEach(item => {
        item.addEventListener('mouseenter', function() {
            this.style.transform = 'translateY(-10px)';
            this.style.boxShadow = '0 20px 40px rgba(0,0,0,0.2)';
        });
        
        item.addEventListener('mouseleave', function() {
            this.style.transform = 'translateY(0)';
            this.style.boxShadow = '0 10px 30px rgba(0,0,0,0.1)';
        });
    });
}

document.addEventListener('DOMContentLoaded', function() {
    addHoverEffects();
});

function addSmoothScrolling() {
    const categoryButtons = document.querySelectorAll('.category-btn');
    
    categoryButtons.forEach(button => {
        button.addEventListener('click', function() {
            const menuSection = document.querySelector('.menu-section');
            if (menuSection) {
                menuSection.scrollIntoView({ 
                    behavior: 'smooth',
                    block: 'start'
                });
            }
        });
    });
}

document.addEventListener('DOMContentLoaded', function() {
    addSmoothScrolling();
});

function showLoading() {
    const menuGrid = document.getElementById('menuGrid');
    if (menuGrid) {
        menuGrid.innerHTML = `
            <div style="grid-column: 1 / -1; text-align: center; padding: 40px;">
                <div class="loading-spinner"></div>
                <p>Loading delicious dishes...</p>
            </div>
        `;
    }
}

const loadingStyle = document.createElement('style');
loadingStyle.textContent = `
    .loading-spinner {
        width: 50px;
        height: 50px;
        border: 5px solid #f3f3f3;
        border-top: 5px solid #4CAF50;
        border-radius: 50%;
        animation: spin 1s linear infinite;
        margin: 0 auto 20px;
    }
    
    @keyframes spin {
        0% { transform: rotate(0deg); }
        100% { transform: rotate(360deg); }
    }
`;
document.head.appendChild(loadingStyle);

showLoading();
setTimeout(() => {
    loadMenuItems();
}, 1000); 
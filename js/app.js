const products = [
    {
        id: 1,
        name: "智能手表",
        price: 299,
        image: "https://via.placeholder.com/300x250/667eea/ffffff?text=智能手表",
        description: "多功能智能手表，支持心率监测、运动追踪"
    },
    {
        id: 2,
        name: "无线耳机",
        price: 199,
        image: "https://via.placeholder.com/300x250/764ba2/ffffff?text=无线耳机",
        description: "高品质无线蓝牙耳机，降噪功能"
    },
    {
        id: 3,
        name: "便携音箱",
        price: 149,
        image: "https://via.placeholder.com/300x250/e74c3c/ffffff?text=便携音箱",
        description: "小巧便携，音质出众"
    },
    {
        id: 4,
        name: "移动电源",
        price: 99,
        image: "https://via.placeholder.com/300x250/2ecc71/ffffff?text=移动电源",
        description: "20000mAh大容量，快速充电"
    },
    {
        id: 5,
        name: "蓝牙键盘",
        price: 129,
        image: "https://via.placeholder.com/300x250/f39c12/ffffff?text=蓝牙键盘",
        description: "机械手感，多设备连接"
    },
    {
        id: 6,
        name: "智能台灯",
        price: 179,
        image: "https://via.placeholder.com/300x250/1abc9c/ffffff?text=智能台灯",
        description: "护眼无蓝光，智能调光"
    },
    {
        id: 7,
        name: "运动手环",
        price: 89,
        image: "https://via.placeholder.com/300x250/3498db/ffffff?text=运动手环",
        description: "健身追踪，睡眠监测"
    },
    {
        id: 8,
        name: "无线鼠标",
        price: 79,
        image: "https://via.placeholder.com/300x250/9b59b6/ffffff?text=无线鼠标",
        description: "人体工学设计，精准定位"
    }
];

let cart = JSON.parse(localStorage.getItem('cart')) || [];

function renderProducts() {
    const container = document.getElementById('featured-products');
    if (!container) return;
    
    const featuredProducts = products.slice(0, 4);
    container.innerHTML = featuredProducts.map(product => `
        <div class="product-card">
            <img src="${product.image}" alt="${product.name}" class="product-image">
            <div class="product-info">
                <h3 class="product-title">${product.name}</h3>
                <p style="color: #666; margin-bottom: 10px; font-size: 14px;">${product.description}</p>
                <div class="product-price">¥${product.price}</div>
                <button class="add-to-cart" onclick="addToCart(${product.id})">加入购物车</button>
            </div>
        </div>
    `).join('');
}

function renderAllProducts() {
    const container = document.getElementById('all-products');
    if (!container) return;
    
    container.innerHTML = products.map(product => `
        <div class="product-card">
            <img src="${product.image}" alt="${product.name}" class="product-image">
            <div class="product-info">
                <h3 class="product-title">${product.name}</h3>
                <p style="color: #666; margin-bottom: 10px; font-size: 14px;">${product.description}</p>
                <div class="product-price">¥${product.price}</div>
                <button class="add-to-cart" onclick="addToCart(${product.id})">加入购物车</button>
            </div>
        </div>
    `).join('');
}

function addToCart(productId) {
    const product = products.find(p => p.id === productId);
    const existingItem = cart.find(item => item.id === productId);
    
    if (existingItem) {
        existingItem.quantity++;
    } else {
        cart.push({
            id: product.id,
            name: product.name,
            price: product.price,
            image: product.image,
            quantity: 1
        });
    }
    
    saveCart();
    updateCartCount();
    alert('已添加到购物车！');
}

function removeFromCart(productId) {
    cart = cart.filter(item => item.id !== productId);
    saveCart();
    updateCartCount();
    renderCart();
}

function updateQuantity(productId, change) {
    const item = cart.find(item => item.id === productId);
    if (item) {
        item.quantity += change;
        if (item.quantity <= 0) {
            removeFromCart(productId);
        } else {
            saveCart();
            renderCart();
        }
    }
}

function saveCart() {
    localStorage.setItem('cart', JSON.stringify(cart));
}

function updateCartCount() {
    const count = cart.reduce((sum, item) => sum + item.quantity, 0);
    const cartCountEl = document.getElementById('cart-count');
    if (cartCountEl) {
        cartCountEl.textContent = count;
    }
}

function renderCart() {
    const container = document.getElementById('cart-items');
    const totalEl = document.getElementById('cart-total');
    const itemsCountEl = document.getElementById('cart-items-count');
    const summaryEl = document.getElementById('cart-summary');
    if (!container) return;
    
    if (cart.length === 0) {
        container.innerHTML = `
            <div class="empty-cart">
                <h3>购物车为空</h3>
                <p>还没有添加任何商品</p>
                <a href="products.html" class="continue-shopping">继续购物</a>
            </div>
        `;
        if (summaryEl) summaryEl.style.display = 'none';
        if (totalEl) totalEl.textContent = '¥0';
        return;
    }
    
    container.innerHTML = cart.map(item => `
        <div class="cart-item">
            <img src="${item.image}" alt="${item.name}" class="cart-item-image">
            <div class="cart-item-info">
                <h4>${item.name}</h4>
                <p class="cart-item-price">¥${item.price}</p>
                <div class="cart-item-quantity">
                    <button onclick="updateQuantity(${item.id}, -1)">-</button>
                    <span>${item.quantity}</span>
                    <button onclick="updateQuantity(${item.id}, 1)">+</button>
                </div>
            </div>
            <div class="cart-item-total">¥${item.price * item.quantity}</div>
            <button class="cart-item-remove" onclick="removeFromCart(${item.id})">×</button>
        </div>
    `).join('');
    
    const total = cart.reduce((sum, item) => sum + (item.price * item.quantity), 0);
    const itemCount = cart.reduce((sum, item) => sum + item.quantity, 0);
    
    if (totalEl) totalEl.textContent = `¥${total}`;
    if (itemsCountEl) itemsCountEl.textContent = itemCount;
    if (summaryEl) summaryEl.style.display = 'block';
}

document.addEventListener('DOMContentLoaded', () => {
    renderProducts();
    renderAllProducts();
    updateCartCount();
    renderCart();
});
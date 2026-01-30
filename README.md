# 我的电商网站

一个使用纯HTML、CSS和JavaScript构建的静态电商网站。

## 功能特点

- 首页展示精选商品
- 完整的商品列表页面
- 购物车功能（添加、删除、修改数量）
- 关于我们页面
- 联系我们页面（含表单）
- 响应式设计，支持移动端
- 本地存储购物车数据

## 如何使用

1. 在浏览器中打开 `index.html` 文件即可查看网站
2. 浏览商品，点击"加入购物车"按钮添加商品
3. 点击"购物车"查看已添加的商品
4. 在购物车中可以修改商品数量或删除商品

## 文件结构

```
ecommerce-website/
├── index.html          # 首页
├── products.html       # 商品列表页
├── about.html          # 关于我们
├── contact.html        # 联系我们
├── cart.html           # 购物车页
├── css/
│   └── style.css       # 样式文件
└── js/
    └── app.js          # JavaScript逻辑
```

## 技术栈

- HTML5
- CSS3
- JavaScript (ES6+)
- LocalStorage (用于存储购物车数据)

## 定制

你可以通过修改以下文件来自定义网站：

- `js/app.js` - 修改商品数据（products数组）
- `css/style.css` - 修改样式和颜色
- `index.html`, `products.html` 等 - 修改页面内容

## 注意事项

这是一个前端演示网站，不包含后端服务器和支付功能。
如需添加真实支付功能，需要：
1. 搭建后端服务器
2. 集成支付网关（如支付宝、微信支付等）
3. 添加用户认证系统

## 浏览器兼容性

支持所有现代浏览器（Chrome、Firefox、Safari、Edge等）
建议使用Chrome或Firefox以获得最佳体验。
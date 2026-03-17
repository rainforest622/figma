# Figma 设计 UI 项目 (React + Flutter)

本项目包含一个 React 前端 Web 应用和一个 Flutter 移动端应用。
原始设计参考: [Figma Design Link](https://www.figma.com/design/RKRwd15Viuu6Ci0ITnfOOu/%E8%AE%BE%E8%AE%A1%E7%BE%8E%E8%A7%82%E7%9A%84UI%E7%95%8C%E9%9D%A2)

## 📂 目录结构 (Directory Structure)

- `src/` - React 前端源代码 (使用 Vite 构建)
- `my_app/` - Flutter 移动端应用源代码
- `guidelines/` - 设计规范文档
- `scripts/` - 构建和部署脚本

---

## 🚀 Web 前端 (React + Vite)

前端应用位于项目根目录，使用 React 和 Vite 构建。

### 环境要求
- Node.js (推荐 v18 或更高版本)
- npm 或 yarn

### 快速开始

1. **安装依赖**:
   ```bash
   npm install
   # 或者
   yarn install
   ```

2. **启动开发服务器**:
   ```bash
   npm run dev
   ```
   这将启动本地开发服务器，通常在 `http://localhost:5173`。

3. **构建生产版本**:
   ```bash
   npm run build
   ```
   构建后的文件将位于 `dist/` 目录。

---

## 📱 移动端应用 (Flutter)

移动端应用位于 `my_app/` 目录，是一个标准的 Flutter 项目。

### 环境要求
- Flutter SDK (最新稳定版)
- Android Studio (用于 Android 开发)
- Xcode (用于 iOS 开发，仅限 macOS)

### 快速开始

1. **进入项目目录**:
   ```bash
   cd my_app
   ```

2. **获取依赖**:
   ```bash
   flutter pub get
   ```

3. **运行应用**:
   连接你的设备或启动模拟器，然后运行:
   ```bash
   flutter run
   ```

### 构建

- **Android APK**:
  ```bash
  flutter build apk
  ```

- **iOS (需 macOS)**:
  ```bash
  flutter build ios
  ```

---

## 📄 注意事项

- **忽略文件**: `.gitignore` 文件已配置，排除了 `node_modules`、`build`、`.env`、`local.properties` 等不必要或敏感的文件，确保上传到 GitHub 时的整洁和安全。
- **混合项目**: 这是一个混合项目结构，请分别管理 Web 端和移动端的依赖。

## 🤝 贡献指南

欢迎提交 Issue 或 Pull Request 来改进本项目。

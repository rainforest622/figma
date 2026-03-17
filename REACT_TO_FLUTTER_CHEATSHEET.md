# React to Flutter 快速对照表

## 🎯 基础概念对照

| 概念 | React | Flutter |
|------|-------|---------|
| 组件 | Function Component / Class Component | StatelessWidget / StatefulWidget |
| Props | `function MyComponent({ title })` | `final String title;` (构造函数参数) |
| State | `const [count, setCount] = useState(0)` | `int count = 0; setState(() => count++)` |
| 生命周期 | `useEffect(() => {}, [])` | `initState()`, `dispose()` |
| 条件渲染 | `{condition && <Component />}` | `if (condition) Widget()` 或三元表达式 |
| 列表渲染 | `{items.map(item => <Item />)}` | `items.map((item) => Item()).toList()` |

---

## 🎨 样式对照

### 背景渐变

**React (Tailwind CSS):**
```jsx
<div className="bg-gradient-to-br from-purple-900 via-pink-800 to-orange-700">
```

**Flutter:**
```dart
Container(
  decoration: BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0xFF581C87), // purple-900
        Color(0xFF9F1239), // pink-800
        Color(0xFFC2410C), // orange-700
      ],
    ),
  ),
)
```

### 圆角边框

**React:**
```jsx
<div className="rounded-2xl border-2 border-yellow-300/50">
```

**Flutter:**
```dart
Container(
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(16),
    border: Border.all(
      color: AppColors.yellow300.withOpacity(0.5),
      width: 2,
    ),
  ),
)
```

### 阴影

**React:**
```jsx
<div className="shadow-xl shadow-purple-900/50">
```

**Flutter:**
```dart
Container(
  decoration: BoxDecoration(
    boxShadow: [
      BoxShadow(
        color: AppColors.purple900.withOpacity(0.5),
        blurRadius: 12,
        offset: Offset(0, 4),
      ),
    ],
  ),
)
```

---

## 🎬 动画对照

### 基础动画

**React (Motion):**
```jsx
<motion.div
  initial={{ opacity: 0, y: 20 }}
  animate={{ opacity: 1, y: 0 }}
  transition={{ duration: 0.6 }}
>
```

**Flutter:**
```dart
TweenAnimationBuilder<Offset>(
  tween: Tween(begin: Offset(0, 20), end: Offset.zero),
  duration: Duration(milliseconds: 600),
  builder: (context, offset, child) {
    return Transform.translate(
      offset: offset,
      child: Opacity(
        opacity: offset.dy == 0 ? 1 : 0,
        child: child,
      ),
    );
  },
  child: YourWidget(),
)
```

### 循环动画

**React (Motion):**
```jsx
<motion.div
  animate={{ rotate: 360 }}
  transition={{ duration: 3, repeat: Infinity }}
>
```

**Flutter:**
```dart
class _MyWidgetState extends State<MyWidget> 
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
    )..repeat();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.rotate(
          angle: _controller.value * 2 * pi,
          child: child,
        );
      },
      child: YourWidget(),
    );
  }
}
```

### 缩放动画

**React (Motion):**
```jsx
<motion.button
  whileHover={{ scale: 1.05 }}
  whileTap={{ scale: 0.95 }}
>
```

**Flutter:**
```dart
GestureDetector(
  onTapDown: (_) => setState(() => _scale = 0.95),
  onTapUp: (_) => setState(() => _scale = 1.0),
  onTapCancel: () => setState(() => _scale = 1.0),
  child: AnimatedScale(
    scale: _scale,
    duration: Duration(milliseconds: 100),
    child: YourWidget(),
  ),
)
```

---

## 🧭 路由对照

### 路由配置

**React (React Router):**
```jsx
const router = createBrowserRouter([
  { path: "/", Component: Home },
  { path: "/about", Component: About },
]);

<RouterProvider router={router} />
```

**Flutter (GoRouter):**
```dart
final router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => HomeScreen()),
    GoRoute(path: '/about', builder: (context, state) => AboutScreen()),
  ],
);

MaterialApp.router(routerConfig: router)
```

### 导航

**React:**
```jsx
import { useNavigate } from "react-router";
const navigate = useNavigate();
navigate("/about");
```

**Flutter:**
```dart
import 'package:go_router/go_router.dart';
context.go('/about');
// 或
context.push('/about');
```

---

## 📊 图表对照

### 雷达图

**React (Recharts):**
```jsx
<RadarChart data={data}>
  <PolarGrid />
  <PolarAngleAxis dataKey="subject" />
  <Radar dataKey="value" stroke="#8884d8" fill="#8884d8" />
</RadarChart>
```

**Flutter (fl_chart):**
```dart
RadarChart(
  RadarChartData(
    dataSets: [
      RadarDataSet(
        borderColor: Colors.blue,
        fillColor: Colors.blue.withOpacity(0.5),
        dataEntries: data.map((e) => RadarEntry(value: e.value)).toList(),
      ),
    ],
    getTitle: (index, angle) => RadarChartTitle(text: data[index].subject),
  ),
)
```

---

## 🎪 布局对照

### Flex布局

**React:**
```jsx
<div className="flex items-center gap-2">
  <Icon />
  <Text>Hello</Text>
</div>
```

**Flutter:**
```dart
Row(
  children: [
    Icon(Icons.star),
    SizedBox(width: 8),  // gap-2 = 8px
    Text('Hello'),
  ],
)
```

### Grid布局

**React:**
```jsx
<div className="grid grid-cols-2 gap-4">
  {items.map(item => <Card key={item.id} />)}
</div>
```

**Flutter:**
```dart
GridView.builder(
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    crossAxisSpacing: 16,
    mainAxisSpacing: 16,
  ),
  itemCount: items.length,
  itemBuilder: (context, index) => Card(),
)
```

---

## 🎯 交互对照

### 点击事件

**React:**
```jsx
<button onClick={() => handleClick()}>Click</button>
```

**Flutter:**
```dart
GestureDetector(
  onTap: () => handleClick(),
  child: Container(child: Text('Click')),
)
// 或使用
ElevatedButton(
  onPressed: () => handleClick(),
  child: Text('Click'),
)
```

### 输入框

**React:**
```jsx
<input
  value={text}
  onChange={(e) => setText(e.target.value)}
  placeholder="Enter text"
/>
```

**Flutter:**
```dart
TextField(
  controller: _textController,
  onChanged: (value) => setState(() => text = value),
  decoration: InputDecoration(
    hintText: 'Enter text',
  ),
)
```

---

## 💡 状态管理对照

### 本地状态

**React:**
```jsx
const [count, setCount] = useState(0);

<button onClick={() => setCount(count + 1)}>
  Count: {count}
</button>
```

**Flutter:**
```dart
class _MyWidgetState extends State<MyWidget> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => setState(() => count++),
      child: Text('Count: $count'),
    );
  }
}
```

### 全局状态 (Provider)

**React:**
```jsx
const ThemeContext = createContext();

function App() {
  const [theme, setTheme] = useState('dark');
  return (
    <ThemeContext.Provider value={{ theme, setTheme }}>
      <MyComponent />
    </ThemeContext.Provider>
  );
}

const { theme } = useContext(ThemeContext);
```

**Flutter:**
```dart
class ThemeProvider extends ChangeNotifier {
  String _theme = 'dark';
  String get theme => _theme;
  
  void setTheme(String newTheme) {
    _theme = newTheme;
    notifyListeners();
  }
}

// 在 main.dart
ChangeNotifierProvider(
  create: (_) => ThemeProvider(),
  child: MyApp(),
)

// 在组件中使用
final theme = context.watch<ThemeProvider>().theme;
```

---

## 🌈 常用组件对照速查

| React组件 | Flutter Widget |
|----------|---------------|
| `<div>` | `Container` |
| `<span>`, `<p>` | `Text` |
| `<img>` | `Image` |
| `<button>` | `ElevatedButton`, `TextButton`, `IconButton` |
| `<input>` | `TextField` |
| `<ul>`, `<ol>` | `ListView` |
| `<a>` | `GestureDetector` + `context.go()` |
| Fragment `<>` | `SizedBox.shrink()` 或直接返回 Widget |
| Conditional `{cond && <Comp>}` | `if (cond) Widget()` |

---

## 🔧 开发工具对照

| 功能 | React | Flutter |
|-----|-------|---------|
| 热重载 | Fast Refresh (Vite/Webpack) | `r` (hot reload) / `R` (hot restart) |
| 开发工具 | React DevTools | Flutter DevTools |
| 包管理 | npm / yarn / pnpm | pub / flutter pub |
| 配置文件 | package.json | pubspec.yaml |
| 依赖安装 | `npm install package` | `flutter pub add package` |
| 运行应用 | `npm run dev` | `flutter run` |

---

## 🚀 快速启动命令对照

### React
```bash
npm create vite@latest my-app -- --template react-ts
cd my-app
npm install
npm run dev
```

### Flutter
```bash
flutter create my_app
cd my_app
flutter pub get
flutter run
```

---

## 📝 命名约定对照

| 项目 | React | Flutter |
|-----|-------|---------|
| 文件名 | `MyComponent.tsx` (PascalCase) | `my_component.dart` (snake_case) |
| 类名 | `MyComponent` (PascalCase) | `MyComponent` (PascalCase) |
| 变量名 | `myVariable` (camelCase) | `myVariable` (camelCase) |
| 常量 | `MY_CONSTANT` (UPPER_CASE) | `kMyConstant` (k + PascalCase) |
| 私有变量 | `#privateVar` 或 `_privateVar` | `_privateVar` (underscore prefix) |

---

## 💎 最佳实践

### React → Flutter 迁移建议

1. **组件拆分**：将大组件拆分成小的 Widget，就像 React 的组件化
2. **常量提取**：将颜色、尺寸等常量提取到单独的文件（类似 Tailwind config）
3. **类型安全**：充分利用 Dart 的强类型系统
4. **性能优化**：使用 `const` 构造函数（类似 React.memo）
5. **状态管理**：小应用用 setState，中大型应用用 Provider/Riverpod

### 常见陷阱

1. **不要忘记 Key**：就像 React 一样，列表需要唯一的 key
   ```dart
   ListView.builder(
     itemBuilder: (context, index) => MyItem(key: ValueKey(items[index].id)),
   )
   ```

2. **dispose 很重要**：记得清理 AnimationController 等资源
   ```dart
   @override
   void dispose() {
     _controller.dispose();
     super.dispose();
   }
   ```

3. **BuildContext 的作用域**：注意 context 的使用位置
   ```dart
   // ❌ 错误：在 build 方法之外使用
   final theme = Theme.of(context);
   
   // ✅ 正确：在 build 方法内使用
   @override
   Widget build(BuildContext context) {
     final theme = Theme.of(context);
   }
   ```

---

祝您迁移顺利！🎉

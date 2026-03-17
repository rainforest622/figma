# 后端开发任务清单

本文档旨在为 `NexusMajor` Flutter 应用提供后端支持所需的所有 API 接口和数据结构。前端已根据这些预期的结构进行开发，请后端团队参照此文档进行实现。

## 1. 通用要求

- **认证**: 所有需要用户身份的接口都应通过 `Authorization: Bearer <token>` 请求头进行保护。建议使用 JWT (JSON Web Tokens)。
- **基础 URL**: 所有 API 接口都应以 `/api` 为前缀。
- **错误处理**: API 应该有统一的错误响应格式，例如：
  ```json
  {
    "error": {
      "code": 404,
      "message": "Resource not found"
    }
  }
  ```

---

## 2. 用户认证 (Authentication)

### `POST /api/auth/login`
- **描述**: 用户登录。
- **请求体**:
  ```json
  {
    "username": "user",
    "password": "password"
  }
  ```
- **成功响应 (200 OK)**:
  ```json
  {
    "token": "your_jwt_token",
    "user": {
      "id": "user_id",
      "username": "user",
      "avatar": "url_to_avatar"
    }
  }
  ```

### `POST /api/auth/register`
- **描述**: 新用户注册。
- **请求体**:
  ```json
  {
    "username": "new_user",
    "password": "password",
    "email": "user@example.com"
  }
  ```
- **成功响应 (201 Created)**: 返回与登录成功时相同的数据结构。

---

## 3. 主页 (Home Screen)

### `GET /api/home`
- **描述**: 获取主页显示的所有动态数据。
- **成功响应 (200 OK)**:
  ```json
  {
    "stats": {
      "nodes_lit": 42,
      "overall_progress": 78, // 百分比
      "current_level": 5
    },
    "todays_missions": [
      {
        "id": "mission_1",
        "title": "完成数据结构练习",
        "subtitle": "还需 30 分钟",
        "type": "practice" // practice, chat, etc.
      },
      {
        "id": "mission_2",
        "title": "与AI导师对话",
        "subtitle": "巩固算法知识",
        "type": "chat"
      }
    ]
  }
  ```

---

## 4. 技能宇宙 (Skill Universe)

### `GET /api/skills`
- **描述**: 获取当前用户的完整技能树。
- **成功响应 (200 OK)**:
  ```json
  [
    {
      "id": "1",
      "name": "程序设计基础",
      "emoji": "💻",
      "status": "completed", // "completed", "available", "locked"
      "progress": 100.0,
      "description": "C/Python基础语法",
      "children": ["2", "3"]
    },
    // ... more skill nodes
  ]
  ```

### `GET /api/skills/{id}`
- **描述**: 获取单个技能节点的详细信息，包括学习资源等。
- **成功响应 (200 OK)**:
  ```json
  {
    "id": "2",
    "name": "数据结构",
    // ... 其他基本信息
    "learning_resources": [
      {"type": "book", "description": "核心教材：《算法导论》第3章"},
      {"type": "video", "description": "视频课程：数据结构基础"},
      {"type": "practice", "description": "练习题：LeetCode Top 100"}
    ],
    "unlock_conditions": "完成 '程序设计基础' 节点"
  }
  ```

---

## 5. 能力雷达 (Ability Radar)

### `GET /api/radar`
- **描述**: 获取用户的能力雷达图数据。
- **成功响应 (200 OK)**:
  ```json
  {
    "radar_data": [
      {"group": "实际产出", "data": [{"axis": "工程能力", "value": 85}, /*...*/]},
      {"group": "技术潜力", "data": [{"axis": "工程能力", "value": 70}, /*...*/]}
    ],
    "dimension_data": [
      {
        "id": "engineering",
        "name": "工程能力",
        "value": 85,
        "trend": "up", // "up", "down", "stable"
        "change": "+5",
        "icon": "zap" // 图标名称
      },
      // ... more dimensions
    ]
  }
  ```

---

## 6. 职业匹配 (Career Match)

### `GET /api/career/matches`
- **描述**: 根据用户的技能情况，获取推荐的职业列表。
- **成功响应 (200 OK)**:
  ```json
  [
    {
      "id": "1",
      "title": "后端开发工程师",
      "emoji": "💻",
      "match": 85, // 匹配度 (0-100)
      "skills": ["数据库", "分布式系统", "操作系统"],
      "salary": "15K-25K",
      "gap": "需要加强：微服务架构、Redis",
      "companies": ["字节跳动", "阿里巴巴", "腾讯"]
    },
    // ... more job matches
  ]
  ```

---

## 7. AI 导师 (AI Tutor)

### `POST /api/tutor/chat`
- **描述**: 向 AI 导师发送消息并获取回复。
- **请求体**:
  ```json
  {
    "session_id": "optional_session_id",
    "message": "什么是二叉树？"
  }
  ```
- **成功响应 (200 OK)**:
  ```json
  {
    "response_id": "response_uuid",
    "content": "二叉树是一种非常重要的数据结构！🌳 它的每个节点最多有两个子节点。让我用苏格拉底式的方法引导你：你觉得为什么二叉树要限制每个节点最多两个子节点呢？这样的限制有什么好处？"
  }
  ```

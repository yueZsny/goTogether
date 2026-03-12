## 数据库整体设计（活动平台）

本设计基于 `vite-project` 前端现有页面与功能，后端采用关系型数据库（推荐 PostgreSQL，也可 MySQL）。

### 1. 核心实体与关系概览

- **用户（User）**
  - 维护个人信息（头像、昵称、城市、签名等）
  - 可以发布活动、报名参与活动、发表评论
- **活动（Activity）**
  - 由某个用户发起
  - 包含标题、详情、类型、时间、地点、人数限制、费用等
- **报名记录（ActivityRegistration）**
  - 记录用户对活动的报名信息
  - 带有当前状态（已报名、已取消、已参加等）
- **评论（ActivityComment）**
  - 用户在某个活动下的评论
- **通知设置（UserNotificationSetting，可选）**
  - 用户对于活动提醒、新活动推荐、评论回复等开关

关系：

- `User 1 - N Activity`（一个用户可以创建多个活动）
- `User N - M Activity` 通过 `ActivityRegistration` 建立多对多关系
- `User 1 - N ActivityComment`，`Activity 1 - N ActivityComment`

---

### 2. 表结构设计

#### 2.1 用户表：`users`

用于支撑个人中心页中的头像、昵称、城市、个人简介、统计信息等。

| 字段名            | 类型              | 说明                         |
|-------------------|-------------------|------------------------------|
| id                | BIGINT / SERIAL   | 主键，自增                   |
| user_name         | VARCHAR(50)       | 用户名/昵称                  |
| email             | VARCHAR(100)      | 邮箱，唯一，用于登录/通知   |
| phone             | VARCHAR(20)       | 手机号，可选                 |
| password_hash     | VARCHAR(255)      | 密码哈希                     |
| avatar_url        | VARCHAR(255)      | 头像地址                     |
| location          | VARCHAR(100)      | 城市，如“上海”、“成都”      |
| user_signal       | VARCHAR(255)      | 个性签名 / 个人简介         |
| status            | SMALLINT          | 账号状态：0 正常、1 停用等  |
| created_at        | TIMESTAMP         | 创建时间                     |
| updated_at        | TIMESTAMP         | 更新时间                     |

索引与约束：

- `email` 唯一索引
- 根据查询需要可为 `location` 建普通索引

#### 2.2 活动表：`activities`

对应首页活动列表、活动详情页、创建活动页的表单字段。

| 字段名              | 类型               | 说明                                      |
|---------------------|--------------------|-------------------------------------------|
| id                  | BIGINT / SERIAL    | 主键，自增                                |
| creator_id          | BIGINT             | 发起人用户 id，外键 -> `users.id`        |
| title               | VARCHAR(100)       | 活动标题                                  |
| description         | TEXT               | 活动详情，支持较长文本                    |
| type                | VARCHAR(50)        | 活动类型，如“户外运动”、“编程”等        |
| cover_image_url     | VARCHAR(255)       | 封面图片 URL                              |
| city                | VARCHAR(100)       | 城市，如“上海”                            |
| address             | VARCHAR(255)       | 详细地址                                  |
| is_online           | BOOLEAN            | 是否支持线上参与                          |
| start_time          | TIMESTAMP          | 活动开始时间                              |
| end_time            | TIMESTAMP NULL     | 活动结束时间（可选）                      |
| limit_participants  | BOOLEAN            | 是否限制人数                              |
| max_participants    | INT NULL           | 最大参与人数（仅当 `limit_participants` 为 true 有效） |
| is_free             | BOOLEAN            | 是否免费                                  |
| price               | DECIMAL(10,2) NULL | 费用（非免费活动时使用）                  |
| status              | SMALLINT           | 活动状态：0 草稿、1 报名中、2 进行中、3 已结束、4 已取消 |
| current_participants| INT                | 当前已报名人数（可冗余字段加速查询）     |
| created_at          | TIMESTAMP          | 创建时间                                  |
| updated_at          | TIMESTAMP          | 更新时间                                  |

索引与约束：

- 外键：`creator_id` -> `users.id`
- 组合索引：`(city, start_time)` 支持首页按城市+时间筛选
- 普通索引：`type`、`status`

#### 2.3 报名记录表：`activity_registrations`

支持活动报名、统计“已报名人数 / 剩余名额”等。

| 字段名        | 类型             | 说明                                      |
|---------------|------------------|-------------------------------------------|
| id            | BIGINT / SERIAL  | 主键，自增                                |
| activity_id   | BIGINT           | 活动 id，外键 -> `activities.id`         |
| user_id       | BIGINT           | 用户 id，外键 -> `users.id`              |
| status        | SMALLINT         | 报名状态：0 已报名、1 已取消、2 已参加等 |
| created_at    | TIMESTAMP        | 报名时间                                  |
| updated_at    | TIMESTAMP        | 更新时间                                  |

约束与索引：

- 唯一约束：`UNIQUE (activity_id, user_id)` 防止重复报名
- 外键：`activity_id`、`user_id`
- 索引：`activity_id`（查询某活动下的报名列表）、`user_id`（查询某用户的报名记录）

#### 2.4 评论表：`activity_comments`

对应活动详情页的评论区。

| 字段名      | 类型             | 说明                               |
|-------------|------------------|------------------------------------|
| id          | BIGINT / SERIAL  | 主键，自增                         |
| activity_id | BIGINT           | 活动 id，外键 -> `activities.id`  |
| user_id     | BIGINT           | 用户 id，外键 -> `users.id`       |
| content     | TEXT             | 评论内容                           |
| created_at  | TIMESTAMP        | 评论时间                           |

索引：

- `activity_id` 索引
- 可选 `(activity_id, created_at DESC)` 组合索引

#### 2.5 用户通知设置表（可选）：`user_notification_settings`

用于个人中心的通知开关（活动提醒、新活动推荐、评论回复等）。

| 字段名                       | 类型            | 说明                             |
|------------------------------|-----------------|----------------------------------|
| id                           | BIGINT / SERIAL | 主键，自增                       |
| user_id                      | BIGINT          | 用户 id，外键 -> `users.id`      |
| activity_reminder            | BOOLEAN         | 活动提醒开关                     |
| new_activity_recommendation  | BOOLEAN         | 新活动推荐开关                   |
| comment_reply                | BOOLEAN         | 评论回复开关                     |
| created_at                   | TIMESTAMP       | 创建时间                         |
| updated_at                   | TIMESTAMP       | 更新时间                         |

约束：

- `UNIQUE (user_id)`，一名用户一条设置记录

---

### 3. 典型业务场景与字段映射

#### 3.1 首页活动列表（`Home/index.vue`）

展示“即将开始的活动”、“找到 X 个活动”等：

- 数据来源：`activities`
- 关键字段：
  - 标题：`title`
  - 时间：`start_time`
  - 城市 + 地址：`city` + `address`
  - 活动类型：`type`
  - 费用：`is_free` + `price`
  - 参与人数：`current_participants` / 报名统计
- 过滤/筛选：
  - 城市筛选：按 `city`
  - 活动类型：按 `type`
  - 仅免费：`is_free = TRUE`
  - 排序：按 `start_time` / 热度（报名人数）

#### 3.2 活动详情页（`activityMore.vue`）

静态文案将替换为数据库字段：

- 标题：`activities.title`
- 活动类型标签：`activities.type`（或扩展到多标签表）
- 日期时间：`start_time` / `end_time`
- 城市 + 详细地址：`city` + `address`
- 活动费用：`is_free` + `price`
- 报名进度：通过 `activity_registrations` 统计人数 + `max_participants`
- 组织者信息：`users`（发起人），展示 `user_name`、`avatar_url`
- 活动详情/亮点：`description` 字段可存结构化或 markdown 文本
- 评论列表：来自 `activity_comments`，关联到评论用户

#### 3.3 创建活动页（`setActivity.vue`）

表单字段与 `activities` 表字段对应关系：

- `activityForm.title` → `activities.title`
- `activityForm.description` → `activities.description`
- `activityForm.type` → `activities.type`
- `activityForm.startDate + startTime` → 组合为 `activities.start_time`
- `activityForm.endDate + endTime` → 组合为 `activities.end_time`
- `activityForm.city` → `activities.city`
- `activityForm.address` → `activities.address`
- `activityForm.online` → `activities.is_online`
- `activityForm.limitParticipants` → `activities.limit_participants`
- `activityForm.maxPeople` → `activities.max_participants`
- `activityForm.isFree` → `activities.is_free`
- 若后续支持收费活动，再增加表单字段 → `activities.price`

#### 3.4 个人中心（`PersonalCenter/index.vue`）

- 用户信息卡片：
  - 用户名：`users.user_name`
  - 位置：`users.location`
  - 简介：`users.user_signal`
  - 头像：`users.avatar_url`
  - “发布了 X 个活动”：统计 `activities` 中 `creator_id = user.id`
  - “参加了 X 个活动”：统计 `activity_registrations` 中 `user_id = user.id AND status = 已参加`
- “我发布的活动”Tab：
  - 查询 `activities` 表，`creator_id = 当前用户`
- “我报名的活动”Tab：
  - 通过 `activity_registrations` 关联到 `activities`
- 通知设置：
  - 数据来自 `user_notification_settings`

---

### 4. 建议的物理实现方式

#### 4.1 使用 Prisma + PostgreSQL（推荐）

在 `backEnd` 使用 Prisma 定义模型，示例：

```prisma
model User {
  id          Int       @id @default(autoincrement())
  userName    String
  email       String    @unique
  phone       String? 
  passwordHash String
  avatarUrl   String?
  location    String?
  userSignal  String?
  status      Int       @default(0)
  activities  Activity[]    @relation("UserActivities")
  registrations ActivityRegistration[]
  comments    ActivityComment[]
  notificationSetting UserNotificationSetting?
  createdAt   DateTime  @default(now())
  updatedAt   DateTime  @updatedAt
}

model Activity {
  id                 Int       @id @default(autoincrement())
  creator            User      @relation("UserActivities", fields: [creatorId], references: [id])
  creatorId          Int
  title              String
  description        String
  type               String
  coverImageUrl      String?
  city               String
  address            String
  isOnline           Boolean   @default(false)
  startTime          DateTime
  endTime            DateTime?
  limitParticipants  Boolean   @default(false)
  maxParticipants    Int?
  isFree             Boolean   @default(true)
  price              Decimal? 
  status             Int       @default(1)
  currentParticipants Int      @default(0)
  registrations      ActivityRegistration[]
  comments           ActivityComment[]
  createdAt          DateTime  @default(now())
  updatedAt          DateTime  @updatedAt
}

model ActivityRegistration {
  id         Int      @id @default(autoincrement())
  activity   Activity @relation(fields: [activityId], references: [id])
  activityId Int
  user       User     @relation(fields: [userId], references: [id])
  userId     Int
  status     Int      @default(0)
  createdAt  DateTime @default(now())
  updatedAt  DateTime @updatedAt

  @@unique([activityId, userId])
}

model ActivityComment {
  id         Int      @id @default(autoincrement())
  activity   Activity @relation(fields: [activityId], references: [id])
  activityId Int
  user       User     @relation(fields: [userId], references: [id])
  userId     Int
  content    String
  createdAt  DateTime @default(now())
}

model UserNotificationSetting {
  id                         Int   @id @default(autoincrement())
  user                       User  @relation(fields: [userId], references: [id])
  userId                     Int   @unique
  activityReminder           Boolean @default(true)
  newActivityRecommendation  Boolean @default(true)
  commentReply               Boolean @default(true)
  createdAt                  DateTime @default(now())
  updatedAt                  DateTime @updatedAt
}
```

> 上述 Prisma 模型可直接复制到 `backEnd` 中的 `prisma/schema.prisma` 使用，并根据实际技术栈（PostgreSQL / MySQL）调整类型。

---

### 5. 后续扩展方向

- 支持多标签：新增 `tags` 表和 `activity_tags` 关联表
- 收藏/点赞：新增 `activity_likes` / `activity_favorites` 表
- 活动审核流：为 `activities` 增加审核状态字段和审核记录表
- 富文本 / Markdown：在前端编辑器与后端字段（`description`）之间约定格式


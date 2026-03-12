<script setup>
import { ref } from 'vue'

// 这里的逻辑可以由用户补充
const activityForm = ref({
  title: '',
  description: '',
  type: '',
  startDate: '',
  startTime: '',
  endDate: '',
  endTime: '',
  city: '',
  address: '',
  online: false,
  limitParticipants: false,
  isFree: true,
  image: ''
})

const activityTypes = ['户外运动', '科技', '生活方式', '文化', '社交', '健康', '编程', '摄影', '音乐', '艺术']
</script>

<template>
  <div class="set-activity-page">
    <div class="page-container">
      <!-- 页面标题 -->
      <header class="page-header">
        <h1>创建新活动</h1>
        <p>分享你的活动，连接更多人</p>
      </header>

      <div class="content-layout">
        <!-- 左侧表单部分 -->
        <div class="form-section">
          <!-- 封面图片卡片 -->
          <div class="form-card">
            <h2 class="card-title">封面图片 *</h2>
            <div class="upload-area">
              <div class="upload-placeholder">
                <span class="upload-icon">📤</span>
                <span class="upload-text">点击上传封面图片</span>
                <span class="upload-hint">推荐尺寸 16:9</span>
              </div>
            </div>
          </div>

          <!-- 基础信息卡片 -->
          <div class="form-card ">
            <div class="form-item">
              <h2 class="card-title">活动标题 *</h2>
              <el-input
                v-model="activityForm.title"
                placeholder="例如：周末徒步探索最美滨江步道"
                maxlength="50"
                show-word-limit
              />
            </div>
            <div class="form-item">
              <h2 class="card-title">活动详情 *</h2>
              <el-input
                v-model="activityForm.description"
                type="textarea"
                :rows="6"
                placeholder="详细描述你的活动内容、亮点、注意事项等..."
              />
              <span class="input-hint">支持 Markdown 格式</span>
            </div>
          </div>

          <!-- 活动类型卡片 -->
          <div class="form-card">
            <h2 class="card-title">活动类型 *</h2>
            <div class="type-tags">
              <button
                v-for="type in activityTypes"
                :key="type"
                class="type-tag"
                :class="{ active: activityForm.type === type }"
                @click="activityForm.type = type"
              >
                {{ type }}
              </button>
            </div>
          </div>

          <!-- 时间卡片 -->
          <div class="form-card">
            <h2 class="card-title">📅 日期与时间 *</h2>
            <div class="time-grid">
              <div class="time-item">
                <span class="item-label">开始日期</span>
                <el-date-picker v-model="activityForm.startDate" type="date" placeholder="年 / 月 / 日" />
              </div>
              <div class="time-item">
                <span class="item-label">开始时间</span>
                <el-time-picker v-model="activityForm.startTime" placeholder="--:--:--" />
              </div>
              <div class="time-item">
                <span class="item-label">结束日期 (可选)</span>
                <el-date-picker v-model="activityForm.endDate" type="date" placeholder="年 / 月 / 日" />
              </div>
              <div class="time-item">
                <span class="item-label">结束时间 (可选)</span>
                <el-time-picker v-model="activityForm.endTime" placeholder="--:--:--" />
              </div>
            </div>
          </div>

          <!-- 地点卡片 -->
          <div class="form-card">
            <h2 class="card-title">📍 活动地点 *</h2>
            <div class="address-grid">
              <div class="address-item">
                <span class="item-label">城市</span>
                <el-input v-model="activityForm.city" placeholder="例如：上海" />
              </div>
              <div class="address-item">
                <span class="item-label">详细地址</span>
                <el-input v-model="activityForm.address" placeholder="例如：世纪公园2号口" />
              </div>
            </div>
            <div class="online-switch">
              <el-switch v-model="activityForm.online" />
              <span class="switch-label">🌐 提供线上参与方式</span>
            </div>
          </div>

          <!-- 参与人数卡片 -->
          <div class="form-card">
            <div class="switch-item">
              <div class="item-info">
                <span class="item-icon">👥</span>
                <span class="item-label">参与人数</span>
              </div>
              <el-switch v-model="activityForm.limitParticipants" />
            </div>
            <div v-if="activityForm.limitParticipants" class="limit-input">
               <el-input-number v-model="activityForm.maxPeople" :min="1" />
               <span class="unit">人</span>
            </div>
          </div>

          <!-- 费用卡片 -->
          <div class="form-card">
            <div class="switch-item">
              <div class="item-info">
                <span class="item-icon">💰</span>
                <span class="item-label">活动费用</span>
              </div>
              <el-switch v-model="activityForm.isFree" />
            </div>
            <div class="free-label" :class="{ active: activityForm.isFree }">
              {{ activityForm.isFree ? '免费活动' : '付费活动' }}
            </div>
          </div>

          <!-- 发布按钮 -->
          <div class="publish-section">
            <el-button type="success" class="publish-btn" size="large">发布活动</el-button>
            <p class="publish-tip">发布即表示你同意我们的服务条款和隐私政策</p>
          </div>
        </div>

        <!-- 右侧预览部分 -->
        <aside class="preview-section">
          <div class="sticky-preview">
            <h2 class="preview-header">实时预览</h2>

            <div class="preview-card">
              <div class="preview-image">
                <img v-if="activityForm.image" :src="activityForm.image" alt="preview" />
                <div v-else class="preview-img-placeholder"></div>
                <div class="status-badge">⚡ 即将开始</div>
              </div>
              <div class="preview-info">
                <h3 class="preview-title">{{ activityForm.title || '活动标题' }}</h3>
                <div class="preview-meta">
                  <div class="meta-item">
                    <span class="meta-icon">📅</span>
                    <span class="meta-text">03月10日 00:00</span>
                  </div>
                  <div class="meta-item">
                    <span class="meta-icon">📍</span>
                    <span class="meta-text">{{ activityForm.city || '城市' }} · {{ activityForm.address || '活动地点' }}</span>
                  </div>
                </div>
                <div class="preview-tags">
                  <span class="preview-tag">示例</span>
                </div>
                <div class="preview-footer">
                  <div class="participant-count">
                    <span class="count-icon">👥</span>
                    <span>0人</span>
                  </div>
                  <div class="price-tag" :class="{ free: activityForm.isFree }">
                    {{ activityForm.isFree ? '免费' : '￥0.00' }}
                  </div>
                </div>
              </div>
            </div>

            <p class="preview-footer-tip">这是你的活动卡片将在列表中显示的样子</p>
          </div>
        </aside>
      </div>
    </div>
  </div>
</template>

<style scoped>
.set-activity-page {
  min-height: 100vh;
  background-color: #f9fafb;
  padding-top: 80px;
  padding-bottom: 60px;
}

.page-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.page-header {
  margin-bottom: 40px;
}

.page-header h1 {
  font-size: 32px;
  font-weight: 700;
  color: #1e293b;
  margin-bottom: 8px;
}

.page-header p {
  font-size: 16px;
  color: #64748b;
}

.content-layout {
  display: flex;
  gap: 40px;
}

.form-section {
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 24px;
}

.form-card {
  background: #ffffff;
  border-radius: 16px;
  padding: 24px;
  box-shadow: 0 1px 3px 0 rgba(0, 0, 0, 0.05);
}

.card-title {
  font-size: 18px;
  font-weight: 700;
  color: #1e293b;
  margin-bottom: 16px;
}

/* 封面图片上传区 */
.upload-area {
  width: 100%;
  aspect-ratio: 16/9;
  border: 2px dashed #e2e8f0;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: all 0.2s;
}

.upload-area:hover {
  border-color: #3b82f6;
  background-color: #f8fafc;
}

.upload-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
  color: #94a3b8;
}

.upload-icon {
  font-size: 40px;
  margin-bottom: 8px;
}

.upload-text {
  font-size: 16px;
  font-weight: 500;
  color: #64748b;
}

.upload-hint {
  font-size: 14px;
}

/* 表单项 */
.form-item {
  margin-bottom: 24px;
}

.form-item:last-child {
  margin-bottom: 0;
}

.input-hint {
  display: block;
  margin-top: 8px;
  font-size: 12px;
  color: #94a3b8;
}

/* 活动类型标签 */
.type-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
}

.type-tag {
  padding: 8px 20px;
  border-radius: 100px;
  border: 1px solid #e2e8f0;
  background: #ffffff;
  color: #64748b;
  font-size: 14px;
  cursor: pointer;
  transition: all 0.2s;
}

.type-tag:hover {
  border-color: #3b82f6;
  color: #3b82f6;
}

.type-tag.active {
  background-color: #eff6ff;
  border-color: #3b82f6;
  color: #3b82f6;
  font-weight: 500;
}

/* 时间和地点网格 */
.time-grid, .address-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 20px;
}

.time-item, .address-item {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.item-label {
  font-size: 14px;
  font-weight: 600;
  color: #475569;
}

.online-switch {
  margin-top: 20px;
  display: flex;
  align-items: center;
  gap: 12px;
}

.switch-label {
  font-size: 14px;
  color: #475569;
}

/* 开关项 */
.switch-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.item-info {
  display: flex;
  align-items: center;
  gap: 12px;
}

.item-icon {
  font-size: 20px;
}

.free-label {
  margin-top: 12px;
  font-size: 14px;
  color: #94a3b8;
}

.free-label.active {
  color: #10b981;
}

/* 发布按钮部分 */
.publish-section {
  margin-top: 20px;
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 16px;
}

.publish-btn {
  width: 100%;
  height: 56px;
  font-size: 18px;
  font-weight: 700;
  border-radius: 12px;
  background-color: #00c853 !important;
  border-color: #00c853 !important;
}

.publish-tip {
  font-size: 14px;
  color: #94a3b8;
}

/* 右侧预览部分 */
.preview-section {
  width: 400px;
}

.sticky-preview {
  position: sticky;
  top: 100px;
}

.preview-header {
  font-size: 20px;
  font-weight: 700;
  color: #1e293b;
  margin-bottom: 24px;
}

.preview-card {
  background: #ffffff;
  border-radius: 20px;
  overflow: hidden;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
}

.preview-image {
  position: relative;
  width: 100%;
  aspect-ratio: 16/10;
  background-color: #1e293b;
}

.preview-img-placeholder {
  width: 100%;
  height: 100%;
  background: linear-gradient(rgba(0,0,0,0.1), rgba(0,0,0,0.4));
}

.status-badge {
  position: absolute;
  top: 16px;
  right: 16px;
  background-color: #6366f1;
  color: white;
  padding: 4px 12px;
  border-radius: 100px;
  font-size: 12px;
  font-weight: 600;
}

.preview-info {
  padding: 24px;
}

.preview-title {
  font-size: 20px;
  font-weight: 700;
  color: #1e293b;
  margin-bottom: 16px;
}

.preview-meta {
  display: flex;
  flex-direction: column;
  gap: 8px;
  margin-bottom: 16px;
}

.meta-item {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 14px;
  color: #64748b;
}

.meta-icon {
  color: #3b82f6;
}

.preview-tags {
  margin-bottom: 20px;
}

.preview-tag {
  background-color: #eff6ff;
  color: #3b82f6;
  padding: 4px 12px;
  border-radius: 100px;
  font-size: 12px;
}

.preview-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding-top: 16px;
  border-top: 1px solid #f1f5f9;
}

.participant-count {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 14px;
  color: #94a3b8;
}

.price-tag {
  font-size: 18px;
  font-weight: 700;
  color: #ef4444;
}

.price-tag.free {
  color: #10b981;
}

.preview-footer-tip {
  margin-top: 24px;
  text-align: center;
  font-size: 14px;
  color: #94a3b8;
}

/* 适配 Element Plus 样式 */
:deep(.el-input__wrapper), :deep(.el-textarea__inner) {
  background-color: #f1f5f9;
  border: none !important;
  box-shadow: none !important;
  border-radius: 8px;
  padding: 8px 16px;
}

:deep(.el-input__inner) {
  height: 40px;
}

:deep(.el-date-editor.el-input) {
  width: 100%;
}
</style>

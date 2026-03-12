<template>
  <div class="activity-card">
    <div class="card-image">
      <img src="https://fuss10.elemecdn.com/e/5d/4a731a90594a4af544c0c25941171jpeg.jpeg" alt="activity image">
      <div class="tags">
        <span class="tag status-processing">进行中</span>
        <span class="tag hot">热门</span>
        <span class="tag will-start">即将开始</span>
      </div>
    </div>
    <div class="card-content">
      <h3>周末徒步探索：上海最美滨江步道</h3>
      <div class="info-row">
        <el-icon><Calendar /></el-icon>
        <span>03月14日 09:00</span>
      </div>
      <div class="info-row">
        <el-icon><Location /></el-icon>
        <span>上海·世纪公园地铁站2号口</span>
      </div>
      <div class="tags-bottom">
        <span class="tag-bottom">户外运动</span>
        <span class="tag-bottom">徒步</span>
      </div>
      <div class="card-footer">
        <div class="participants">
          <el-icon><User /></el-icon>
          <span>18人, 剩12位</span>
        </div>
        <div class="price">免费</div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { Calendar, Location, User } from '@element-plus/icons-vue/dist/index';
</script>

<style scoped>
.activity-card {
  background-color: #fff;
  border-radius: 10px;
  overflow: hidden;
  box-shadow: 0 4px 8px rgba(0,0,0,0.1);
  transition: transform 0.3s;
}
.activity-card:hover {
  transform: translateY(-5px);
}
.card-image {
  position: relative;
}
.card-image img {
  width: 100%;
  height: 180px;
  object-fit: cover;
}
.tags {
  position: absolute;
  top: 10px;
  left: 10px;
  display: flex;
  gap: 5px;
}
.tag {
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 12px;
  color: #fff;
}
.status-processing {
  background-color: #67C23A;
}
.hot {
  background-color: #F56C6C;
}
.will-start {
  background-color: #409EFF;
}
.card-content {
  padding: 15px;
}
.card-content h3 {
  margin: 0 0 10px;
  font-size: 18px;
}
.info-row {
  display: flex;
  align-items: center;
  gap: 5px;
  color: #606266;
  font-size: 14px;
  margin-bottom: 8px;
}
.tags-bottom {
  display: flex;
  gap: 10px;
  margin: 10px 0;
}
.tag-bottom {
  background-color: #ecf5ff;
  color: #409EFF;
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 12px;
}
.card-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-top: 15px;
}
.participants {
  display: flex;
  align-items: center;
  gap: 5px;
  font-size: 14px;
  color: #909399;
}
.price {
  font-size: 18px;
  color: #67C23A;
  font-weight: bold;
}
</style>

<template>
  <div class="personal-center">
    <div class="user-profile" v-if="!isEditing">
      <el-avatar :size="80" :src="userInfo.avatarUrl" />
      <div class="user-info">
        <h1>{{ userInfo.userName }}</h1>
        <p class="location"><el-icon><Location /></el-icon> {{ userInfo.location }}</p>
        <p class="bio">{{ userInfo.userSignal }}</p>
        <div class="stats">
          <span><el-icon><Document /></el-icon> 发布了 <strong>12</strong> 个活动</span>
          <span><el-icon><CircleCheck /></el-icon> 参加了 <strong>28</strong> 个活动</span>
        </div>
      </div>
      <el-button class="edit-btn" :icon="Edit" @click="editMsg">编辑</el-button>
    </div>
    <div class="user-profile" v-if="isEditing">
      <el-upload
        class="avatar-uploader"
        action="https://run.mocky.io/v3/9d059bf9-4660-45f2-925d-ce80ad6c4d15"
        :show-file-list="false"
        :on-success="AvatarSuccess"
        :before-upload="beforeAvatarUpload"
      >
        <el-avatar :size="80" :src="userInfo.avatarUrl" />
        <div class="avatar-uploader-icon"><el-icon><Plus /></el-icon></div>
      </el-upload>
      <div class="user-info-edit">
        <el-input v-model="userInfo.userName" placeholder="请输入用户名" size="large" />
        <div class="location-edit">
          <el-icon><Location /></el-icon>
          <el-input v-model="userInfo.location" placeholder="请输入地区" />
        </div>
        <el-input v-model="userInfo.userSignal" type="textarea" :rows="2" placeholder="请输入个人简介" />
      </div>
      <el-button class="edit-btn" :icon="Edit" @click="keepMsg">保存</el-button>
    </div>
    <el-tabs v-model="activeTab" class="profile-tabs">
      <el-tab-pane label="我发布的活动" name="published">
        <h2>我发布的活动 (2)</h2>
        <div class="activity-list">
          <ActivityCard />
          <ActivityCard />
        </div>
      </el-tab-pane>
      <el-tab-pane label="我报名的活动" name="registered">
        <h2>我报名的活动 (3)</h2>
        <div class="activity-list">
          <ActivityCard />
          <ActivityCard />
          <ActivityCard />
        </div>
      </el-tab-pane>
      <el-tab-pane label="个人资料" name="profile">
        <div class="profile-form">
          <div class="form-section">
            <h2>账号设置</h2>
            <el-form label-position="top">
              <el-form-item label="邮箱地址">
                <el-input model-value="example@email.com" disabled />
                <div class="form-item-description">用于接收活动通知</div>
              </el-form-item>
              <el-form-item label="手机号码">
                <el-input model-value="+86 138 0000 0000" disabled />
              </el-form-item>
            </el-form>
          </div>

          <div class="form-section">
            <h2>通知设置</h2>
            <div class="notification-settings">
              <div class="setting-item">
                <span>活动提醒</span>
                <el-switch v-model="notificationSettings.activityReminder" />
              </div>
              <div class="setting-item">
                <span>新活动推荐</span>
                <el-switch v-model="notificationSettings.newActivityRecommendation" />
              </div>
              <div class="setting-item">
                <span>评论回复</span>
                <el-switch v-model="notificationSettings.commentReply" />
              </div>
            </div>
            <el-button type="primary">保存设置</el-button>
          </div>

          <div class="form-section danger-zone">
            <h2>危险区域</h2>
            <p>删除账号后所有数据将无法恢复</p>
            <el-button type="danger">删除账号</el-button>
          </div>
        </div>
      </el-tab-pane>
    </el-tabs>
  </div>
</template>

<script setup lang="ts">
import { reactive, ref } from 'vue';
import { Location, Document, CircleCheck, Edit, Plus } from '@element-plus/icons-vue/dist/index';
import ActivityCard from '../../components/activityCard/activityCard.vue';
import type { UploadProps } from 'element-plus';

const userInfo = reactive({
  userName: '张三',
  userSignal: '过好每一天',
  location: '成都',
  avatarUrl: 'https://cube.elemecdn.com/0/88/03b0d39583f48206768a7534e55bcpng.png',
});

const activeTab = ref('published');

const notificationSettings = reactive({
  activityReminder: true,
  newActivityRecommendation: true,
  commentReply: true,
});
const isEditing = ref(false);

const editMsg = () => {
  isEditing.value = true;
};

const keepMsg = () => {
  isEditing.value = false;
};

const AvatarSuccess: UploadProps['onSuccess'] = (response, uploadFile) => {
  userInfo.avatarUrl = URL.createObjectURL(uploadFile.raw!);
};

const beforeAvatarUpload: UploadProps['beforeUpload'] = (rawFile) => {
  if (rawFile.type !== 'image/jpeg') {
    ElMessage.error('Avatar picture must be JPG format!');
    return false;
  } else if (rawFile.size / 1024 / 1024 > 2) {
    ElMessage.error('Avatar picture size can not exceed 2MB!');
    return false;
  }
  return true;
};
</script>

<style scoped>
.personal-center {
  padding: 20px;
  max-width: 1200px;
  margin: 0 auto;
}
.user-profile {
  display: flex;
  align-items: center;
  background-color: #fff;
  padding: 20px;
  border-radius: 10px;
  box-shadow: 0 2px 12px 0 rgba(0,0,0,0.1);
  margin-bottom: 20px;
  position: relative;
}
.user-info {
  margin-left: 20px;
}
.user-info h1 {
  margin: 0;
  font-size: 24px;
}
.location {
  color: #606266;
  margin: 5px 0;
}
.bio {
  color: #909399;
  margin: 10px 0;
}
.stats {
  display: flex;
  gap: 20px;
  color: #606266;
}
.stats strong {
  color: #303133;
}
.edit-btn {
  position: absolute;
  top: 20px;
  right: 20px;
}
.profile-tabs {
  background-color: #fff;
  padding: 20px;
  border-radius: 10px;
  box-shadow: 0 2px 12px 0 rgba(0,0,0,0.1);
}
.activity-list {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
  gap: 20px;
}
.user-info-edit {
  flex: 1;
  margin-left: 20px;
  display: flex;
  flex-direction: column;
  gap: 10px;
}
.location-edit {
  display: flex;
  align-items: center;
  gap: 5px;
}
.user-info-edit .el-input {
  width: 50%;
}
.avatar-uploader {
  position: relative;
  display: inline-block;
}
.avatar-uploader .el-avatar {
  cursor: pointer;
}
.avatar-uploader-icon {
  position: absolute;
  top: 0;
  left: 0;
  width: 80px;
  height: 80px;
  border-radius: 50%;
  background-color: rgba(0,0,0,0.5);
  color: #fff;
  display: flex;
  justify-content: center;
  align-items: center;
  font-size: 24px;
  opacity: 0;
  transition: opacity 0.3s;
}
.avatar-uploader:hover .avatar-uploader-icon {
  opacity: 1;
}
.profile-form {
  max-width: 600px;
}
.form-section {
  margin-bottom: 40px;
}
.form-section h2 {
  font-size: 20px;
  margin-bottom: 20px;
  border-bottom: 1px solid #ebeef5;
  padding-bottom: 10px;
}
.form-item-description {
  color: #909399;
  font-size: 12px;
  line-height: 1.5;
}
.notification-settings .setting-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 15px 0;
  border-bottom: 1px solid #ebeef5;
}
.danger-zone h2 {
  color: #f56c6c;
}
.danger-zone p {
  color: #909399;
  margin-bottom: 20px;
}
</style>

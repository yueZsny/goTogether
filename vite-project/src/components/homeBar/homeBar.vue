<script lang="ts" setup>
import router from '../../router';
import { User, Plus } from '@element-plus/icons-vue/dist/index'

    function createActivity(){
      router.push('/setActivity/1')
    }
    function goToPersonalCenter(){
      router.push('/personalCenter/1')
    }
    function logout(){
      console.log('logout')
    }
    function goBackToHome(){
      router.push('/')
    }
</script>
<template>
<div class="homeBar">
  <span class="homeBar-slogan" @click="goBackToHome">一起走</span>
  <div class="homeBar-search">
      <img src="/src/assets/image/homeBar/search.png" alt="input" class="homeBar-logo" />
      <el-autocomplete
      placeholder="搜索活动城市，或兴趣"
        />
  </div>

  <div class="homeBar-right">
    <el-button :round="true" color="var(--Yblue)" @click="createActivity()">发起活动</el-button>
    <el-dropdown>
      <el-avatar src="https://cube.elemecdn.com/0/88/03b0d39583f48206768a7534e55bcpng.png" />
      <template #dropdown>
        <el-dropdown-menu>
          <div class="user-info">
            <div>张小明</div>
            <div>上海</div>
          </div>
          <el-dropdown-item @click="goToPersonalCenter">
            <el-icon><User /></el-icon>
            个人中心
          </el-dropdown-item>
          <el-dropdown-item @click="createActivity">
            <el-icon><Plus /></el-icon>
            发布活动
          </el-dropdown-item>
          <el-dropdown-item divided class="logout" @click="logout">退出登录</el-dropdown-item>
        </el-dropdown-menu>
      </template>
    </el-dropdown>
  </div>
</div>
</template>
<style scoped>
.homeBar {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 60px;
  background-color: var(--Ywhite);
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  display:grid;
  grid-template-columns: 1fr 600px 1fr;
  padding: 0 40px;
  box-sizing: border-box;
  align-items: center;
  z-index: 100;
}
.homeBar-slogan{
  justify-self: start;
}
.homeBar-search {
  width: 600px;
  margin: 0 20px;
  display: flex;
  align-items: center;
  justify-self: center;
  border: 1px solid var(--Yblack);
  border-radius: 8px;
  padding: 0 10px;
}
.homeBar-search :deep(.el-input__wrapper) {
  box-shadow: none !important;
  background: transparent;
  flex: 1;
}
.homeBar-search :deep(.el-autocomplete) {
  flex: 1;
}
.homeBar-logo{
  width: 20px;
  height: 20px;
}
.homeBar-right {
  justify-self: end;
  display: flex;
  align-items: center;
  gap: 20px;
}
.user-info{
  padding: 10px 16px;
  border-bottom: 1px solid var(--el-border-color-light);
}
.logout{
  color: red;
}
</style>

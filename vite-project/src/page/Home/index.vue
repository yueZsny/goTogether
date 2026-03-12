<script setup>
import CheckActivity from '../../components/checkActivity/checkActivity.vue';
import activityCard from '../../components/activityCard/activityCard.vue';
</script>

<template>
  <div class="mainContain">
      <div class="bgTop">
        <h1>发现身边有趣的活动</h1>
        <h2>一起走</h2>
        <h3>连接志同道合的人，参加有意义的活动，创造美好回忆</h3>
      </div>
     <CheckActivity class="activityBar"></CheckActivity>
     <div class="activityList">
      <div class="listTop">
        <h2>即将开始的活动</h2>
        <span>找到8个活动</span>
      </div>
      <div class="listContain" >
      <activityCard v-for="i in 8" :key="i"/>
      </div>

     </div>
  </div>

</template>

<style>
.bgTop{
  width: 100%;
  height: 500px;
  background:linear-gradient(to left,#144deb,#2a7eff);
  display: grid;
  align-content: center;
  justify-content: start;
  padding-left: 100px;
  gap: 10px;
  color: var(--Ywhite);
}
.activityBar {
  position: sticky;
  top: 60px;
  z-index: 99;
}
.activityList{
  width: 100%;
}
.listTop{
  padding-left: 10px;
  display: flex;
  align-items: center;
  gap:12px;
}
.listContain{
  display: grid;
  grid-template-columns: repeat(4,1fr);
  gap: 20px;
  padding: 20px 10px;
  box-sizing: border-box;
}
</style>

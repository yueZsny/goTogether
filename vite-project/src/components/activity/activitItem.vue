<script setup>
import router from '../../router';

const toActivityDetail = ()=>{
  router.push('/activityDetail/1')
}
</script>
<template>
<div class="listItem" @click="toActivityDetail">
        <div class="activityImg">
        </div>
        <div class="activityMsg">
          <div class="msgTitle">周末徒步探索</div>
          <div class="msgDetail">
            <div>03月14日 9:00</div>
            <div>周末徒步探索：上海最美滨江步道</div>
            <div>
              <span>户外运动</span>
              <span>徒步</span>
            </div>
          </div>
          <div class="msgParticipant">18人剩余12位</div>
        </div>
      </div>
</template>
<style>
.listItem{
  width: 100%; /* 让它填充网格容器的宽度 */
  aspect-ratio: 6/5;
  border-radius: 20px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
  overflow: hidden;
  display: flex;
  flex-direction: column;
}
.activityImg{
  width: 100%;
  height: 50%;
  background-image: url(../../assets/image/activity/image.png);
  background-position: center;
  background-size: cover;
  background-repeat: no-repeat;
}
.activityMsg{
  height: 50%; /* 直接使用 50% 对应图片的高度 */
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  background-color: white; /* 之前是青色，现在改回白色更美观 */
  padding: 15px;
}
</style>

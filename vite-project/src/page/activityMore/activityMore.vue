<script setup>
import {gsap} from 'gsap'
import { onMounted, nextTick, ref } from 'vue'

const newComment = ref('')

onMounted(() => {
  nextTick(() => {
    const bgStart = document.querySelector(".bgStart");
    const chars = gsap.utils.toArray('[class*="flowler"]');
    const numChars = chars.length;
    const angleIncrement = 360 / numChars;

    const originX = bgStart.offsetWidth / 2;
    const originY = bgStart.offsetHeight / 2;
    chars.forEach(char => {
      const bounds = char.getBoundingClientRect();
      const parentBounds = bgStart.getBoundingClientRect();
      const x = (parentBounds.left + originX) - bounds.left;
      const y = (parentBounds.top + originY) - bounds.top;
      gsap.set(char, { transformOrigin: `${x}px ${y}px` });
    });

    gsap.set(chars, {
      rotation: (i) => i * angleIncrement
    });

    gsap.to(chars, {
      rotation: "+=360",
      duration: 5,
      ease: "none",
      repeat: -1,
    });
  });
})
</script>

<template>
<div class="activity-more-page">
  <div class="activityImage">
    1111
    <image></image>
  </div>
  <div class="activityContent">
    <div class="activityMsg">
      <!-- 头部信息 -->
      <div class="activityHeader">
        <div class="backBtn" @click="$router.back()">
          <span class="backIcon">←</span>
          <span>返回</span>
        </div>
        <h1 class="activityTitle">周末徒步探索：上海最美滨江步道</h1>
        <div class="markContain">
          <span class="activityMark">户外运动</span>
          <span class="activityMark">徒步</span>
        </div>
      </div>

      <!-- 活动基本信息卡片 -->
      <div class="activityCard activityInfoCard">
        <div class="infoItem">
          <div class="infoIcon">📅</div>
          <div class="infoText">
            <div class="infoLabel">日期时间</div>
            <div class="infoValue">2026年03月14日 星期六</div>
            <div class="infoSub">09:00 - 15:00</div>
          </div>
        </div>
        <div class="infoItem">
          <div class="infoIcon">📍</div>
          <div class="infoText">
            <div class="infoLabel">活动地点</div>
            <div class="infoValue">上海</div>
            <div class="infoSub">世纪公园地铁站2号口</div>
          </div>
        </div>
        <div class="infoItem">
          <div class="infoIcon">💰</div>
          <div class="infoText">
            <div class="infoLabel">活动费用</div>
            <div class="infoValue highlight">免费</div>
          </div>
        </div>
      </div>

      <!-- 组织者信息卡片 -->
      <div class="activityCard organizerCard">
        <div class="cardHeader">活动组织者</div>
        <div class="organizerDetail">
          <div class="avatar">
            <img src="../../assets/image/activity/image.png" alt="avatar" />
          </div>
          <div class="organizerInfo">
            <span class="organizerName">张小明</span>
            <span class="organizerRole">创建者</span>
          </div>
        </div>
      </div>

      <!-- 活动详情卡片 -->
      <div class="activityCard detailCard">
        <div class="cardHeader">活动详情</div>
        <p class="detailText">加入我们的周末徒步活动，一起探索上海最美的滨江步道！</p>

        <div class="subHeader">活动亮点</div>
        <ul class="highlights">
          <li>专业领队带队，确保安全</li>
          <li>欣赏滨江美景，感受城市魅力</li>
          <li>结识志同道合的朋友</li>
        </ul>
      </div>

      <!-- 评论卡片 -->
      <div class="activityCard commentsCard">
        <div class="cardHeader">活动评论 (2)</div>
        <div class="commentList">
          <div class="commentItem">
            <div class="commentAvatar">
              <img src="../../assets/image/activity/image.png" alt="user" />
            </div>
            <div class="commentBody">
              <div class="commentInfo">
                <span class="commentUser">王小明</span>
                <span class="commentDate">2026-03-08</span>
              </div>
              <p class="commentText">非常期待这次活动！上次参加组织的徒步体验很好。</p>
            </div>
          </div>
          <div class="commentItem">
            <div class="commentAvatar">
              <img src="../../assets/image/activity/image.png" alt="user" />
            </div>
            <div class="commentBody">
              <div class="commentInfo">
                <span class="commentUser">李华</span>
                <span class="commentDate">2026-03-09</span>
              </div>
              <p class="commentText">滨江步道的风景确实不错，适合周末放松。</p>
            </div>
          </div>
        </div>
        <div class="commentInput">
          <el-input
            v-model="newComment"
            placeholder="分享你的想法..."
            type="textarea"
            :rows="2"
          />
          <el-button type="primary" class="sendBtn">发表评论</el-button>
        </div>
      </div>
    </div>

    <!-- 右边栏 - 加入活动 -->
    <div class="activityMini">
      <div class="bgStart">
         <div class="flowler1">加</div>
         <div class="flowler2">入</div>
         <div class="flowler3">活</div>
         <div class="flowler4">动</div>
      </div>

      <div class="miniSection">
        <div class="miniLabel">活动费用</div>
        <div class="miniValue highlight">免费</div>
      </div>

      <div class="miniSection">
        <div class="progressLabel">报名进度</div>
        <div class="progressBottom">
          <div class="progress"></div>
        </div>
        <div class="progressInfo">15 / 20 人已报名</div>
      </div>

      <div class="enterActivity">
         <el-button type="primary" size="large" class="joinBtn">立即报名</el-button>
         <span class="joinHint">报名后请准时参加活动</span>
      </div>
    </div>
  </div>
</div>
</template>

<style scoped>
.activity-more-page {
  margin-top: 60px;
  background-color: #f9fafb;
  min-height: 100vh;
}

.activityImage {
  width: 100%;
  height: 40vh;
  min-height: 200px;
  background-color: #e5e7eb;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 24px;
  color: #9ca3af;
}

.activityContent {
  max-width: 1200px;
  margin: 0 auto;
  padding: 40px 20px;
  display: flex;
  gap: 30px;
}

.activityMsg {
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 24px;
}

/* 头部样式 */
.activityHeader {
  margin-bottom: 10px;
}

.backBtn {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #64748b;
  cursor: pointer;
  font-size: 16px;
  margin-bottom: 20px;
  transition: color 0.2s;
}

.backBtn:hover {
  color: #3b82f6;
}

.activityTitle {
  font-size: 32px;
  font-weight: 700;
  color: #1e293b;
  margin-bottom: 16px;
  line-height: 1.2;
}

.markContain {
  display: flex;
  gap: 12px;
}

.activityMark {
  background-color: #eff6ff;
  color: #3b82f6;
  padding: 6px 16px;
  border-radius: 100px;
  font-size: 14px;
  font-weight: 500;
}

/* 卡片通用样式 */
.activityCard {
  background-color: #ffffff;
  border-radius: 16px;
  padding: 24px;
  box-shadow: 0 1px 3px 0 rgba(0, 0, 0, 0.1), 0 1px 2px -1px rgba(0, 0, 0, 0.1);
}

.cardHeader {
  font-size: 18px;
  font-weight: 600;
  color: #64748b;
  margin-bottom: 20px;
}

/* 信息卡片样式 */
.activityInfoCard {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 24px;
}

.infoItem {
  display: flex;
  gap: 16px;
}

.infoIcon {
  font-size: 24px;
  color: #3b82f6;
  width: 40px;
  height: 40px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.infoText {
  display: flex;
  flex-direction: column;
}

.infoLabel {
  font-size: 14px;
  color: #94a3b8;
  margin-bottom: 4px;
}

.infoValue {
  font-size: 18px;
  font-weight: 600;
  color: #1e293b;
}

.infoValue.highlight {
  color: #1e293b;
}

.infoSub {
  font-size: 14px;
  color: #64748b;
  margin-top: 2px;
}

/* 组织者卡片 */
.organizerDetail {
  display: flex;
  align-items: center;
  gap: 16px;
}

.avatar {
  width: 64px;
  height: 64px;
  border-radius: 50%;
  overflow: hidden;
  background-color: #f1f5f9;
}

.avatar img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.organizerInfo {
  display: flex;
  flex-direction: column;
}

.organizerName {
  font-size: 18px;
  font-weight: 600;
  color: #1e293b;
}

.organizerRole {
  font-size: 14px;
  color: #94a3b8;
}

/* 详情卡片 */
.detailCard .cardHeader {
  font-size: 24px;
  color: #1e293b;
  margin-bottom: 16px;
}

.detailText {
  font-size: 16px;
  line-height: 1.6;
  color: #475569;
  margin-bottom: 24px;
}

.subHeader {
  font-size: 18px;
  font-weight: 700;
  color: #1e293b;
  margin-bottom: 12px;
}

.highlights {
  list-style: none;
  padding: 0;
}

.highlights li {
  position: relative;
  padding-left: 20px;
  margin-bottom: 8px;
  color: #475569;
}

.highlights li::before {
    content: "•";
    position: absolute;
    left: 0;
    color: #3b82f6;
    font-weight: bold;
  }

  /* 评论卡片样式 */
  .commentsCard .cardHeader {
    font-size: 20px;
    color: #1e293b;
    margin-bottom: 24px;
  }

  .commentList {
    display: flex;
    flex-direction: column;
    gap: 20px;
    margin-bottom: 30px;
  }

  .commentItem {
    display: flex;
    gap: 16px;
  }

  .commentAvatar {
    width: 40px;
    height: 40px;
    border-radius: 50%;
    overflow: hidden;
    flex-shrink: 0;
    background-color: #f1f5f9;
  }

  .commentAvatar img {
    width: 100%;
    height: 100%;
    object-fit: cover;
  }

  .commentBody {
    flex: 1;
    background-color: #f8fafc;
    padding: 12px 16px;
    border-radius: 12px;
  }

  .commentInfo {
    display: flex;
    justify-content: space-between;
    margin-bottom: 4px;
  }

  .commentUser {
    font-weight: 600;
    color: #1e293b;
    font-size: 14px;
  }

  .commentDate {
    font-size: 12px;
    color: #94a3b8;
  }

  .commentText {
    font-size: 14px;
    color: #475569;
    line-height: 1.5;
  }

  .commentInput {
    display: flex;
    flex-direction: column;
    gap: 12px;
    margin-top: 20px;
    padding-top: 20px;
    border-top: 1px solid #f1f5f9;
  }

  .sendBtn {
    align-self: flex-end;
    border-radius: 8px;
    padding: 10px 24px;
  }

  /* 右边栏样式 */
.activityMini {
  position: sticky;
  top: 90px;
  width: 300px;
  height: fit-content;
  background-color: #ffffff;
  border-radius: 16px;
  padding: 24px;
  box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -2px rgba(0, 0, 0, 0.1);
  display: flex;
  flex-direction: column;
  gap: 24px;
}

.bgStart {
  display: flex;
  justify-content: center;
  gap: 10px;
  margin-bottom: 10px;
}

[class*="flowler"] {
  width: 32px;
  height: 32px;
  background-color: #3b82f6;
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 8px;
  font-weight: bold;
}

.miniSection {
  border-top: 1px solid #f1f5f9;
  padding-top: 20px;
}

.miniLabel {
  font-size: 14px;
  color: #64748b;
  margin-bottom: 8px;
}

.miniValue {
  font-size: 24px;
  font-weight: 700;
  color: #1e293b;
}

.miniValue.highlight {
  color: #1e293b;
}

.progressLabel {
  font-size: 14px;
  color: #64748b;
  margin-bottom: 12px;
}

.progressBottom {
  width: 100%;
  height: 8px;
  border-radius: 4px;
  background-color: #f1f5f9;
  overflow: hidden;
  margin-bottom: 8px;
}

.progress {
  width: 75%;
  height: 100%;
  background-color: #3b82f6;
}

.progressInfo {
  font-size: 12px;
  color: #94a3b8;
  text-align: right;
}

.enterActivity {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.joinBtn {
  width: 100%;
  height: 48px;
  font-size: 16px;
  font-weight: 600;
  border-radius: 12px;
}

.joinHint {
  font-size: 12px;
  color: #94a3b8;
  text-align: center;
}
</style>

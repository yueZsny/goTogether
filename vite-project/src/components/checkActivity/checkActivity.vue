<script setup>
import { ref } from 'vue'
const checkedItems = ref([])
const selectedCity = ref('all')
const selectedSort = ref('recent')

const cities = ref([
  { label: '全部城市', value: 'all' },
  { label: '上海', value: 'shanghai' },
  { label: '北京', value: 'beijing' },
  { label: '深圳', value: 'shenzhen' },
  { label: '杭州', value: 'hangzhou' },
  { label: '广州', value: 'guangzhou' },
  { label: '成都', value: 'chengdu' }
])

const sortOptions = ref([
  { label: '日期最近', value: 'recent' },
  { label: '最受欢迎', value: 'popular' },
  { label: '价格从低到高', value: 'price_low' },
  { label: '价格从高到低', value: 'price_high' }
])

const itemChange = (item) =>{
  if(checkedItems.value.includes(item.name)){
    checkedItems.value = checkedItems.value.filter(i=> i!== item.name)
  }else{
    checkedItems.value.push(item.name)
  }
}
</script>
<template>
  <div class="activityCheck">
    <div class="activity-row">
      <span class="row-label">活动类型</span>
      <div class="check-list-wrapper">
        <div id="checkList" v-for="item in [{name:'活动1'},{name:'活动2'},{name:'活动3'}]" :key="item.name">
          <el-button :type="checkedItems.includes(item.name) ? 'primary' : 'default'" @click="itemChange(item)" >
          {{ item.name }} <span v-if="checkedItems.includes(item.name)">X</span>
          </el-button>
        </div>
      </div>
    </div>

    <!-- 第二行：筛选选项（城市等） -->
    <div class="filter-options">
      <span class="filter-label">城市</span>
      <el-select
        v-model="selectedCity"
        placeholder="选择城市"
        class="custom-select"
        popper-class="custom-select-popper"
        placement="bottom-start"
        :fallback-placements="['bottom']"
      >
        <el-option
          v-for="city in cities"
          :key="city.value"
          :label="city.label"
          :value="city.value"
        />
      </el-select>
      <div class="onlyFree">
        <input type="checkBox">
        <span class="filter-item">仅免费活动</span>
      </div>

      <el-select
        v-model="selectedSort"
        placeholder="排序方式"
        class="custom-select"
        popper-class="custom-select-popper"
        placement="bottom-start"
        :fallback-placements="['bottom']"
      >
        <el-option
          v-for="item in sortOptions"
          :key="item.value"
          :label="item.label"
          :value="item.value"
        />
      </el-select>
    </div>
  </div>
</template>
<style scoped>
.activityCheck{
  width: 100%;
  background-color: var(--Ywhite);
  box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
  display: flex;
  flex-direction: column;
  padding: 20px 40px;
  box-sizing: border-box;
  gap: 20px;
}

.activity-row {
  display: flex;
  flex-direction: column;
  align-items: flex-start;
  width: 100%;
  gap: 12px;
}

.row-label {
  font-size: 16px;
  color: #333;
}

.check-list-wrapper {
  display: flex;
  flex-direction: row;
  gap: 10px;
}

#checkList{
  display: flex;
  flex-direction: row;
}

.filter-options {
  display: flex;
  align-items: center;
  gap: 20px;
  width: 100%;
}

.filter-label {
  font-size: 14px;
  color: #333;
}

.filter-item {
  font-size: 14px;
  color: #666;
  cursor: pointer;
}
.onlyFree{
  background-color: var(--Ygrey);
  border-radius: 5px;
  padding: 5px 10px;
}

/* 自定义 el-select 样式 */
.custom-select {
  width: 130px;
}

.custom-select .el-input__wrapper {
  background-color: #f4f4f6 !important;
  box-shadow: none !important;
  border-radius: 12px !important;
  height: 40px;
  border: none !important;
}

.custom-select .el-input.is-focus .el-input__wrapper {
  box-shadow: none !important;
}

.custom-select .el-input__wrapper.is-focus {
  box-shadow: none !important;
}

.custom-select .el-input__inner {
  color: #333 !important;
  font-weight: 500;
}

/* 下拉框容器样式 */
.custom-select-popper {
  border-radius: 12px !important;
  overflow: hidden;
  border: 1px solid #eee !important;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1) !important;
}

.custom-select-popper .el-select-dropdown__list {
  padding: 6px !important;
}

.custom-select-popper .el-select-dropdown__item {
  border-radius: 8px !important; /* 选项圆角 */
  margin-bottom: 2px;
  height: 40px;
  line-height: 40px;
  padding: 0 12px;
  color: #333;
}

/* 选中项样式：绿色背景，白色文字 */
.custom-select-popper .el-select-dropdown__item.selected {
  background-color: #19b980 !important; /* 绿色背景 */
  color: #fff !important;               /* 白色文字 */
  font-weight: 600;
}

/* 鼠标悬浮样式 */
.custom-select-popper .el-select-dropdown__item.hover,
.custom-select-popper .el-select-dropdown__item:hover {
  background-color: #f0fdf4; /* 浅绿色悬浮背景 */
}

/* 选中项悬浮时保持绿色 */
.custom-select-popper .el-select-dropdown__item.selected.hover,
.custom-select-popper .el-select-dropdown__item.selected:hover {
  background-color: #19b980 !important;
}

/* 隐藏 Element Plus 默认的选中打钩图标 */
.custom-select-popper .el-select__selected-item .el-icon,
.custom-select-popper .el-select-dropdown__item.selected span:last-child {
  display: none !important;
}

.custom-select-popper .el-select-dropdown__item.selected::after {
  content: '✓'; /* 使用自定义打钩 */
  position: absolute;
  right: 12px;
  font-size: 16px;
  color: #fff;
  display: block !important;
}
</style>

<script setup lang="ts">
import homeBar from './components/homeBar/homeBar.vue'

</script>

<template>
  <homeBar class="barTop" />
  <router-view class="main"></router-view>

</template>

<style scoped>
.barTop{
  z-index: 999;
}
.main{
  margin-top: 60px;
}
</style>

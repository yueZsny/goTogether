import { createWebHistory,createRouter } from "vue-router";

import Home from "../page/Home/index.vue"
import Activity from "../page/activityMore/activityMore.vue"
import setActivity from "../page/setActivity/setActivity.vue";
import PersonalCenter from "../page/PersonalCenter/index.vue";
import { id } from "element-plus/es/locale/index.mjs";
const routes = [
  {
    path:'/',
    name:'Home',
    component:Home,
  },
  {
    path:`/activityDetail/:id`,
    name:'Activity',
    component:Activity
  },
  {
    path:`/setActivity/:userId`,
    name:'setActivity',
    component:setActivity
  },
  {
    path:`/personalCenter/:userId`,
    name:'PersonalCenter',
    component:PersonalCenter
  }
]
const router  = createRouter({
  history:createWebHistory(),
  routes
})

export default router

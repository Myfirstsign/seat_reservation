import { createRouter, createWebHistory } from 'vue-router'

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    { path: '/', redirect: '/login'},
    {
      path: '/manager',
      name: 'Manager',
      component: () => import('@/views/Manager.vue'),
      redirect: '/manager/home',
      children: [
        { path: 'person', meta: { name: '个人资料' }, component: () => import('@/views/manager/Person.vue')},
        { path: 'password', meta: { name: '修改密码' }, component: () => import('@/views/manager/Password.vue')},
        { path: 'home', meta: { name: '系统首页' }, component: () => import('@/views/manager/Home.vue')},
        { path: 'admin', meta: { name: '管理员信息' }, component: () => import('@/views/manager/Admin.vue')},
        { path: 'user', meta: { name: '用户信息' }, component: () => import('@/views/manager/User.vue')},
        { path: 'notice', meta: { name: '系统公告' }, component: () => import('@/views/manager/Notice.vue')},
        // 新路由
        { path: 'feedback', meta: { name: '反馈信息' }, component: () => import('@/views/manager/Feedback.vue')},
        { path: 'apply', meta: { name: '座位预约' }, component: () => import('@/views/manager/Apply.vue')},
        { path: 'creditScore', meta: { name: '信用分信息' }, component: () => import('@/views/manager/CreditScore.vue')},
        { path: 'seat', meta: { name: '座位信息' }, component: () => import('@/views/manager/Seat.vue')},
        { path: 'room', meta: { name: '自习室信息' }, component: () => import('@/views/manager/Room.vue')},
        { path: 'userRoom', meta: { name: '自习室' }, component: () => import('@/views/manager/UserRoom.vue')},
        { path: 'userSeat', meta: { name: '座位选择' }, component: () => import('@/views/manager/UserSeat.vue')},
        { path: 'userFeedback', meta: { name: '座位选择' }, component: () => import('@/views/manager/UserFeedback.vue')},
      ]
    },
    {
      path: '/front',
      name: 'Front',
      component: () => import('@/views/Front.vue'),
      redirect: '/front/home',
      children: [
        { path: 'home', component: () => import('@/views/front/Home.vue')},
        { path: 'person', component: () => import('@/views/front/Person.vue')},
      ]
    },
    { path: '/login', component: () => import('@/views/Login.vue')},
    { path: '/retrievePassword', component: () => import('@/views/RetrievePassword.vue')},
    { path: '/register', component: () => import('@/views/Register.vue')},
    { path: '/404', component: () => import('@/views/404.vue')},
    { path: '/:pathMatch(.*)', redirect: '/404', hidden: true }
  ]
})

export default router

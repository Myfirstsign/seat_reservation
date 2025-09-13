<template>
  <div>
    <div class="card">尊敬的 <span style="font-weight: bold">{{ data.user?.name }}</span> 您好！欢迎使用本系统，祝您今天有个好心情！</div>
    <div style="margin-top: 10px; display: flex; grid-gap: 10px">
      <div class="card" style="width: 50%">
        <div style="font-size: 20px; font-weight: bold; padding: 15px 20px">系统公告</div>
        <el-timeline style="max-width: 650px">
          <el-timeline-item color="#0bbd87" :key="notice.id" v-for="notice in data.noticeList" placement="top" :timestamp="notice.time">
            <div style="font-weight: bold; font-size: 15px">{{ notice.title }}</div>
            <div style="margin-top: 10px; line-height: 20px">{{ notice.content }}</div>
          </el-timeline-item>
        </el-timeline>
      </div>
    </div>
  </div>
</template>

<script setup>
import {reactive} from "vue";
import request from "@/utils/request.js";
const data = reactive({
  user: JSON.parse(localStorage.getItem('xm-user') || '{}'),
  noticeList: [],
})
const loadNotice = () => {
  request.get('/notice/selectAll').then(res => {
    data.noticeList = res.data
  })
}

loadNotice()
</script>


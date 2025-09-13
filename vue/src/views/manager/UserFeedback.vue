<template>
  <div style="width: 80%; margin: 10px auto; ">
    <div class="card">
      <div style="font-size: 20px; font-weight: bold; margin-bottom: 10px;">请留下您的反馈信息:</div>
      <div>
        <el-input v-model="data.form.feedbackContent" :rows="5" type="textarea"></el-input>
      </div>
      <div style="text-align: right; margin-top: 10px;">
        <el-button @click="save" type="primary">提交</el-button>
      </div>
    </div>
    <div class="card" style="margin-top: 20px; padding: 20px;" v-if="data.tableData.length !== 0">
      <div>
        <div style="display: flex; align-items: center; margin-bottom: 10px;" v-for="item in data.tableData" :key="item.id">
          <div style=" display: flex; align-items: center;width: 10%" >
            <div>
              <img :src="item.userAvatar" style="width: 40px; height: 40px; border-radius: 50%; ">
            </div>
            <div style="margin-left: 10px;margin-bottom: 10px">{{item.userName}}</div>
          </div>
          <div style="flex: 4; margin-bottom: 40px">
            <div style="display: flex; margin-top: 30px">
              <div >{{item.feedbackContent}}</div>
              <div style="margin-left: 30px;">{{item.feedbackTime}}</div>
            </div>
            <div v-if="item.replyContent" style="margin-left: 40px;margin-top: 10px; color: #d48957;height: 20px">{{item.adminName}}  回复：{{item.replyContent}}</div>
          </div>
          <div v-if="item.replyTime" style="width: 200px; margin-top: 25px; color: #d48957">回复时间 {{item.replyTime}}</div>
        </div>
      </div>
    </div>

  </div>
</template>

<script setup>
import { reactive } from "vue"
import request from "@/utils/request";
import {ElMessage, ElMessageBox} from "element-plus";
const baseApi = '/feedback'

const data = reactive({
  user: JSON.parse(localStorage.getItem('xm-user') || '{}'),
  tableData: [],
  total: 0,
  pageNum: 1,  // 当前的页码
  pageSize: 5,  // 每页的个数
  formVisible: false,
  form: {},
  ids: [],
  content: null,
})

// 加载表格数据
const load = () => {
  request.get(baseApi + '/selectPage', {
    params: {
      pageNum: data.pageNum,
      pageSize: data.pageSize,
      userId:data.user.id,
      content: data.content
    }
  }).then(res => {
    data.tableData = res.data?.list || []
    data.total = res.data?.total
  })
}


// 新增
const add = () => {
  data.form.status = '未回复'
  request.post(baseApi + '/add', data.form).then(res => {
    if (res.code === '200') {
      data.form.feedbackContent = null
      load()
    } else {
      ElMessage.error(res.msg)
    }
  })
}

// 更新
const update = () => {
  request.put(baseApi + '/update', data.form).then(res => {
    if (res.code === '200') {
      data.formVisible = false
      load()
    } else {
      ElMessage.error(res.msg)
    }
  })
}

const save = () => {
  data.form.id ? update() : add()
}

load()

</script>
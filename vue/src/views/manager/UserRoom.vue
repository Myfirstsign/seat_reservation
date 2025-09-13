<template>
  <div>
    <div class="card" style="margin-bottom: 5px;">
      <el-input v-model="data.name" placeholder="请输入自习室名称查询" style="width: 240px"></el-input>
      <el-button type="info" plain style="margin-left: 10px" @click="load">查询</el-button>
      <el-button type="warning" plain style="margin-left: 10px" @click="reset">重置</el-button>
    </div>
    <div>
      <el-row :gutter="20">
        <el-col :span="6" v-for="item in data.tableData" :key="item.id">
          <div class="card" style="padding: 0; margin-bottom: 20px">
            <img alt="" :src="item.img" style="height: 200px; width: 100%"/>
            <div style="padding: 10px">
              <div style="font-size: 20px">
                {{item.name}}
              </div>
              <div style="margin-top: 10px">
                <span style="color: #666666;">负责人名称：</span>{{item.principalName}}
              </div>
              <div style="margin-top: 5px">
                <span style="color: #666666;">负责人电话：</span>{{item.principalPhone}}
              </div>
              <div style="margin-top: 5px">
                <span style="color: #666666;">地址：</span>{{item.address}}
              </div>
              <div style="text-align: right; margin-top: 5px">
                <el-button type="primary" @click="$router.push('/manager/userSeat?id='+item.id)">立即预约</el-button>
              </div>
            </div>
          </div>
        </el-col>
      </el-row>
    </div>
    <div class="card" v-if="data.total">
      <el-pagination @current-change="load" background layout="total, prev, pager, next" :page-size="data.pageSize" v-model:current-page="data.pageNum" :total="data.total"/>
    </div>
  </div>
</template>

<script setup>
import { reactive } from "vue"
import request from "@/utils/request";
import {ElMessage, ElMessageBox} from "element-plus";
import {Delete, Edit} from "@element-plus/icons-vue";
const baseUrl = import.meta.env.VITE_BASE_URL
const data = reactive({
  user: JSON.parse(localStorage.getItem('xm-user') || '{}'),
  tableData: [],
  total: 0,
  pageNum: 1,  // 当前的页码
  pageSize: 8,  // 每页的个数
  name: null,
})

// 加载表格数据
const load = () => {
  request.get('/room/selectPage', {
    params: {
      pageNum: data.pageNum,
      pageSize: data.pageSize,
      name: data.name
    }
  }).then(res => {
    data.tableData = res.data?.list || []
    data.total = res.data?.total
  })
}


// 新增
const add = () => {
  request.post('/room/add', data.form).then(res => {
    if (res.code === '200') {
      data.formVisible = false
      ElMessage.success('操作成功')
      load()
    } else {
      ElMessage.error(res.msg)
    }
  })
}

// 更新
const update = () => {
  request.put('/room/update', data.form).then(res => {
    if (res.code === '200') {
      data.formVisible = false
      ElMessage.success('操作成功')
      load()
    } else {
      ElMessage.error(res.msg)
    }
  })
}

const reset = () => {
  data.name = null
  load()
}

load()

</script>
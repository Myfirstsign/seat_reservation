<template>
  <div>
    <div class="card" style="margin-bottom: 5px;">
      <el-input v-model="data.seatNumber" placeholder="请输入座位编号查询" style="width: 240px"></el-input>
      <el-select style="width: 240px; margin-left: 10px" v-model="data.roomId" placeholder="请选择所属自习室查询">
        <el-option v-for="item in data.roomList" :key="item.id" :value="item.id" :label="item.name"></el-option>
      </el-select>
      <el-button type="info" plain style="margin-left: 10px" @click="load">查询</el-button>
      <el-button type="warning" plain style="margin-left: 10px" @click="reset">重置</el-button>
    </div>
    <div>
      <el-row :gutter="20">
        <el-col :span="6" v-for="item in data.tableData" :key="item.id">
          <div class="card" style="padding: 0; margin-bottom: 20px">
            <div style="padding: 10px">
              <div>
                <span style="color: #666666;">座位编号：</span>{{item.seatNumber}}
              </div>
              <div style="margin-top: 5px">
                <span style="color: #666666;">座位位置：</span>{{item.address}}
              </div>
              <div style="margin-top: 5px">
                <span style="color: #666666;">座位状态：</span>
                <el-tag type="success" v-if="item.status === '空闲中'">空闲中</el-tag>
                <el-tag type="warning" v-if="item.status === '维修中'">维修中</el-tag>
                <el-tag type="danger" v-if="item.status === '使用中'">使用中</el-tag>
              </div>
              <div style="text-align: right">
                <el-button type="primary" @click="handleAdd(item.id)" :disabled="item.status !== '空闲中'">立即预约</el-button>
              </div>
            </div>
          </div>
        </el-col>
      </el-row>
    </div>
    <div class="card" v-if="data.total">
      <el-pagination @current-change="load" background layout="total, prev, pager, next" :page-size="data.pageSize" v-model:current-page="data.pageNum" :total="data.total"/>
    </div>

    <el-dialog title="座位预约" v-model="data.formVisible" width="40%" :close-on-click-modal="false" destroy-on-close>
      <el-form :model="data.form" label-width="80px"  style="padding: 20px 30px" ref="formRef">
        <el-form-item label="预约日期" prop="day">
          <el-date-picker placeholder="请选择日期" format="YYYY-MM-DD" value-format="YYYY-MM-DD" v-model="data.form.day" style="width: 100%"></el-date-picker>
        </el-form-item>
        <el-form-item label="开始时间" prop="startTime">
          <el-time-select
              v-model="data.form.startTime"
              style="width: 100%"
              :max-time="data.form.endTime"
              placeholder="请选择预约开始时间"
              start="05:30"
              step="00:15"
              end="23:30"
          />
        </el-form-item>
        <el-form-item label="结束时间" prop="endTime">
          <el-time-select
              v-model="data.form.endTime"
              style="width: 100%"
              :min-time="data.form.startTime"
              placeholder="请选择预约结束时间"
              start="05:30"
              step="00:15"
              end="23:30"
          />
        </el-form-item>
        <el-form-item label="申请原因" prop="reason">
          <el-input v-model="data.form.reason" placeholder="申请原因" type="textarea" rows="3"></el-input>
        </el-form-item>
      </el-form>
      <template #footer>
        <span class="dialog-footer">
          <el-button @click="data.formVisible = false">取消</el-button>
          <el-button type="primary" @click="add">保存</el-button>
        </span>
      </template>
    </el-dialog>

  </div>
</template>

<script setup>
import { reactive } from "vue"
import request from "@/utils/request";
import {ElMessage, ElMessageBox} from "element-plus";
import {Delete, Edit} from "@element-plus/icons-vue";
const baseUrl = import.meta.env.VITE_BASE_URL
import {useRoute} from "vue-router";
const route = useRoute();
const roomId = route.query.id;
const data = reactive({
  user: JSON.parse(localStorage.getItem('xm-user') || '{}'),
  tableData: [],
  total: 0,
  pageNum: 1,  // 当前的页码
  pageSize: 12,  // 每页的个数
  formVisible: false,
  form: {},
  ids: [],
  seatNumber: null,
  roomId: null,
  roomList: [],
})

// 加载表格数据
const load = () => {
  request.get('/seat/selectPage', {
    params: {
      pageNum: data.pageNum,
      pageSize: data.pageSize,
      roomId: roomId
    }
  }).then(res => {
    data.tableData = res.data?.list || []
    data.total = res.data?.total
  })
}

// 打开新增弹窗
const handleAdd = (id) => {
  data.form = {}
  data.form.seatId = id
  data.formVisible = true
}

// 新增
const add = () => {
  data.form.roomId = roomId
  request.post('/apply/add', data.form).then(res => {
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
  data.seatNumber = null
  data.roomId = null
  load()
}

load()

</script>
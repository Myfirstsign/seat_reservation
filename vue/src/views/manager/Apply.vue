<template>
  <div>
    <div class="card" style="margin-bottom: 5px;">
      <el-date-picker placeholder="请输入预约日期查询" format="YYYY-MM-DD" value-format="YYYY-MM-DD" v-model="data.day" style="width: 240px"></el-date-picker>
      <el-button type="info" plain style="margin-left: 10px" @click="load">查询</el-button>
      <el-button type="warning" plain style="margin-left: 10px" @click="reset">重置</el-button>
    </div>

    <div class="card" style="margin-bottom: 5px" v-if="data.user.role === 'ADMIN'">
      <el-button type="danger" plain @click="delBatch">批量删除</el-button>
    </div>

    <div class="card" style="margin-bottom: 5px;">
      <el-table :data="data.tableData" stripe @selection-change="handleSelectionChange">
        <el-table-column type="selection" width="55" v-if="data.user.role === 'ADMIN'"></el-table-column>
        <el-table-column prop="userName" label="用户名称"></el-table-column>
        <el-table-column prop="roomName" label="自习室名称"></el-table-column>
        <el-table-column prop="seatSeatNumber" label="座位编号"></el-table-column>
        <el-table-column prop="day" label="预约日期"></el-table-column>
        <el-table-column prop="startTime" label="开始时间"></el-table-column>
        <el-table-column prop="endTime" label="结束时间"></el-table-column>
        <el-table-column prop="reason" label="申请原因"></el-table-column>
        <el-table-column prop="createTime" label="创建时间" show-overflow-tooltip></el-table-column>
        <el-table-column prop="status" label="申请状态"></el-table-column>
        <el-table-column label="操作" width="200" fixed="right">
          <template v-slot="scope" v-if="data.user.role === 'USER'">
            <el-button type="danger" @click="cancelApply(scope.row.id)">取消预约</el-button>
            <el-button type="primary" circle :icon="Edit" @click="handleEdit(scope.row)"></el-button>
            <el-button type="danger" circle :icon="Delete" @click="del(scope.row.id)"></el-button>
          </template>
          <template v-slot="scope" v-if="data.user.role === 'ADMIN'">
            <el-button type="success" @click="pass(scope.row.id)" v-if="scope.row.status === '待审批'">通过</el-button>
            <el-button type="danger" @click="refuse(scope.row.id)" v-if="scope.row.status === '待审批'">拒绝</el-button>
            <el-button type="danger" circle :icon="Delete" @click="del(scope.row.id)"></el-button>
          </template>
        </el-table-column>
      </el-table>

    </div>
    <div class="card" v-if="data.total">
      <el-pagination @current-change="load" background layout="total, prev, pager, next" :page-size="data.pageSize" v-model:current-page="data.pageNum" :total="data.total"/>
    </div>

    <el-dialog title="座位预约" v-model="data.formVisible" width="40%" :close-on-click-modal="false" destroy-on-close>
      <el-form :model="data.form" label-width="80px"  style="padding: 20px 30px" ref="formRef">
        <el-form-item label="用户id" prop="userId">
          <el-select style="width: 100%" v-model="data.form.userId">
            <el-option v-for="item in data.userList" :key="item.id" :value="item.id" :label="item.name"></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="自习室id" prop="roomId">
          <el-select style="width: 100%" v-model="data.form.roomId">
            <el-option v-for="item in data.roomList" :key="item.id" :value="item.id" :label="item.name"></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="座位id" prop="seatId">
          <el-select style="width: 100%" v-model="data.form.seatId">
            <el-option v-for="item in data.seatList" :key="item.id" :value="item.id" :label="item.seat_number"></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="预约日期" prop="day">
          <el-date-picker placeholder="请选择日期" format="YYYY-MM-DD" value-format="YYYY-MM-DD" v-model="data.form.day" style="width: 100%"></el-date-picker>
        </el-form-item>
        <el-form-item label="开始时间" prop="startTime">
          <el-date-picker placeholder="请选择日期时间" type="datetime" format="YYYY-MM-DD HH:mm:ss" value-format="YYYY-MM-DD HH:mm:ss" v-model="data.form.startTime" style="width: 100%"></el-date-picker>
        </el-form-item>
        <el-form-item label="结束时间" prop="endTime">
          <el-date-picker placeholder="请选择日期时间" type="datetime" format="YYYY-MM-DD HH:mm:ss" value-format="YYYY-MM-DD HH:mm:ss" v-model="data.form.endTime" style="width: 100%"></el-date-picker>
        </el-form-item>
        <el-form-item label="申请原因" prop="reason">
          <el-input v-model="data.form.reason" placeholder="申请原因"></el-input>
        </el-form-item>
        <el-form-item label="创建时间" prop="createTime">
          <el-date-picker placeholder="请选择日期时间" type="datetime" format="YYYY-MM-DD HH:mm:ss" value-format="YYYY-MM-DD HH:mm:ss" v-model="data.form.createTime" style="width: 100%"></el-date-picker>
        </el-form-item>
        <el-form-item label="申请状态" prop="status">
          <el-input v-model="data.form.status" placeholder="申请状态"></el-input>
        </el-form-item>
      </el-form>
      <template #footer>
        <span class="dialog-footer">
          <el-button @click="data.formVisible = false">取消</el-button>
          <el-button type="primary" @click="save">保存</el-button>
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
const data = reactive({
  user: JSON.parse(localStorage.getItem('xm-user') || '{}'),
  tableData: [],
  total: 0,
  pageNum: 1,  // 当前的页码
  pageSize: 5,  // 每页的个数
  formVisible: false,
  form: {},
  ids: [],
  name: null,
  userList: [],
  roomList: [],
  seatList: [],
  day: null
})

const loadUser = () => {
  request.get('/user/selectAll').then(res => {
    if (res.code === '200') {
      data.userList = res.data
    } else {
      ElMessage.error(res.msg)
    }
  })
}
loadUser()
const loadRoom = () => {
  request.get('/room/selectAll').then(res => {
    if (res.code === '200') {
      data.roomList = res.data
    } else {
      ElMessage.error(res.msg)
    }
  })
}
loadRoom()
const loadSeat = () => {
  request.get('/seat/selectAll').then(res => {
    if (res.code === '200') {
      data.seatList = res.data
    } else {
      ElMessage.error(res.msg)
    }
  })
}
loadSeat()
// 加载表格数据
const load = () => {
  request.get('/apply/selectPage', {
    params: {
      pageNum: data.pageNum,
      pageSize: data.pageSize,
      day: data.day
    }
  }).then(res => {
    data.tableData = res.data?.list || []
    data.total = res.data?.total
  })
}

// 打开新增弹窗
const handleAdd = () => {
  data.form = {}
  data.formVisible = true
}

// 打开编辑弹窗
const handleEdit = (row) => {
  data.form = JSON.parse(JSON.stringify(row))
  data.formVisible = true
}

// 新增
const add = () => {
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

// 更新
const update = () => {
  request.put('/apply/update', data.form).then(res => {
    if (res.code === '200') {
      data.formVisible = false
      ElMessage.success('操作成功')
      load()
    } else {
      ElMessage.error(res.msg)
    }
  })
}

// 删除
const del = (id) => {
  ElMessageBox.confirm('删除后数据无法恢复，您确定删除吗?', '删除确认', { type: 'warning' }).then(res => {
    request.delete('/apply/delete/' + id).then(res => {
      if (res.code === '200') {
        ElMessage.success('删除成功')
        load()
      } else {
        ElMessage.error(res.msg)
      }
    })
  }).catch(err => {
    console.error(err)
  })
}

// 批量删除
const handleSelectionChange = (rows) => {
  data.ids = rows.map(v => v.id)
}

const delBatch = () => {
  if (!data.ids.length) {
    ElMessage.warning("请选择数据")
    return
  }
  ElMessageBox.confirm('删除后数据无法恢复，您确定删除吗?', '删除确认', { type: 'warning' }).then(res => {
    request.delete('/apply/delete/batch', {data: data.ids}).then(res => {
      if (res.code === '200') {
        ElMessage.success('操作成功')
        load()  // 刷新表格数据
      } else {
        ElMessage.error(res.msg)
      }
    })
  }).catch(err => console.log(err))
}

const save = () => {
  data.form.id ? update() : add()
}

const reset = () => {
  data.day = null
  load()
}

const cancelApply = (id) => {
  ElMessageBox.confirm('您确定取消预约吗?', '取消确认', { type: 'warning' }).then(res => {
    data.form.id = id
    data.form.status = '已取消'
    request.put('/apply/update', data.form).then(res => {
      if (res.code === '200') {
        data.formVisible = false
        ElMessage.success('操作成功')
        load()
      } else {
        ElMessage.error(res.msg)
      }
    })
  }).catch(err => {
    console.error(err)
  })
}

// 点击通过
const pass = (id) => {
  data.form.id = id
  data.form.status = '已通过'
  request.put('/apply/update', data.form).then(res => {
    if (res.code === '200') {
      ElMessage.success('操作成功')
      load()
    } else {
      ElMessage.error(res.msg)
    }
  })
}

// 点击拒绝
const refuse = (id) => {
  data.form.id = id
  data.form.status = '已拒绝'
  request.put('/apply/update', data.form).then(res => {
    if (res.code === '200') {
      ElMessage.success('操作成功')
      load()
    } else {
      ElMessage.error(res.msg)
    }
  })
}
load()

</script>
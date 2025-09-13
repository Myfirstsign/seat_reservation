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

    <div class="card" style="margin-bottom: 5px">
      <el-button type="primary" plain @click="handleAdd">新增</el-button>
      <el-button type="danger" plain @click="delBatch">批量删除</el-button>
    </div>

    <div class="card" style="margin-bottom: 5px;">
      <el-table :data="data.tableData" stripe @selection-change="handleSelectionChange">
        <el-table-column type="selection" width="55"></el-table-column>
        <el-table-column prop="roomName" label="自习室名称"></el-table-column>
        <el-table-column prop="seatNumber" label="座位编号"></el-table-column>
        <el-table-column prop="address" label="座位位置"></el-table-column>
        <el-table-column prop="status" label="座位状态"></el-table-column>
        <el-table-column label="操作" width="100" fixed="right">
          <template v-slot="scope">
            <el-button type="primary" circle :icon="Edit" @click="handleEdit(scope.row)"></el-button>
            <el-button type="danger" circle :icon="Delete" @click="del(scope.row.id)"></el-button>
          </template>
        </el-table-column>
      </el-table>

    </div>
    <div class="card" v-if="data.total">
      <el-pagination @current-change="load" background layout="total, prev, pager, next" :page-size="data.pageSize" v-model:current-page="data.pageNum" :total="data.total"/>
    </div>

    <el-dialog title="座位信息" v-model="data.formVisible" width="40%" :close-on-click-modal="false" destroy-on-close>
      <el-form :model="data.form" label-width="100px"  style="padding: 20px 30px" ref="formRef">
        <el-form-item label="所属自习室" prop="roomId">
          <el-select style="width: 100%" v-model="data.form.roomId">
            <el-option v-for="item in data.roomList" :key="item.id" :value="item.id" :label="item.name"></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="座位编号" prop="seatNumber">
          <el-input v-model="data.form.seatNumber" placeholder="座位编号"></el-input>
        </el-form-item>
        <el-form-item label="座位位置" prop="address">
          <el-input v-model="data.form.address" placeholder="座位位置" type="textarea" rows="3"></el-input>
        </el-form-item>
        <el-form-item label="座位状态" prop="status">
          <el-radio-group v-model="data.form.status">
            <el-radio-button label="空闲中" value="空闲中" />
            <el-radio-button label="使用中" value="使用中" />
            <el-radio-button label="维修中" value="维修中" />
          </el-radio-group>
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
  seatNumber: null,
  roomId: null,
  roomList: [],
})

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
// 加载表格数据
const load = () => {
  request.get('/seat/selectPage', {
    params: {
      pageNum: data.pageNum,
      pageSize: data.pageSize,
      seatNumber: data.seatNumber,
      roomId: data.roomId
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
  request.post('/seat/add', data.form).then(res => {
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
  request.put('/seat/update', data.form).then(res => {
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
    request.delete('/seat/delete/' + id).then(res => {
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
    request.delete('/seat/delete/batch', {data: data.ids}).then(res => {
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
  data.seatNumber = null
  data.roomId = null
  load()
}

load()

</script>
<template>
  <div class="login-container">
    <div class="login-box">
      <el-form :model="data.form"  ref="formRef" :rules="data.rules">
        <el-form-item prop="username" label="账号" >
          <el-input v-model="data.form.username" placeholder="请输入账号"></el-input>
        </el-form-item>
        <el-form-item prop="email" label="邮箱">
          <el-input v-model="data.form.email" placeholder="请输入邮箱" />
        </el-form-item>
        <el-form-item prop="password" label="密码">
          {{data.form.password}}
        </el-form-item>
        <el-form-item>
          <el-button size="large" type="primary" style="width: 100%" @click="retrievePassword">确 认</el-button>
        </el-form-item>
      </el-form>
      <div style="display: flex; align-items: center;">
        <div style="text-align: right;">
          <a href="/login">返回登录</a>
        </div>
      </div>

    </div>

  </div>
</template>

<script setup>
import { reactive, ref } from "vue";
import { User, Lock } from "@element-plus/icons-vue";
import request from "@/utils/request";
import {ElMessage} from "element-plus";
import router from "@/router";

const data = reactive({
  form: {},
  rules: {
    username: [
      { required: true, message: '请输入账号', trigger: 'blur' },
    ],
    email: [
      { required: true, message: '请输入密码', trigger: 'blur' },
    ],
  }
})

const formRef = ref()

const retrievePassword = () => {
  formRef.value.validate((valid => {
    if (valid) {
      request.get('/user/retrievePassword', {
        params: {
          username: data.form.username,
          email: data.form.email,
        }
      }).then(res => {
        if (res.code === '200') {
          ElMessage.success("找回成功")
          data.form.password = res.data.password
        } else {
          ElMessage.error(res.msg)
        }
      })
    }
  })).catch(error => {
    console.error(error)
  })
}

</script>

<style scoped>
.login-container {
  height: 100vh;
  overflow:hidden;
  display: flex;
  justify-content: center;
  align-items: center;
  //background-image: url("@/assets/imgs/登录图片.jpeg");
  //background-repeat: no-repeat;
  //background-size: 100% 100%;
}
.login-box {
  width: 350px;
  padding: 30px;
  border-radius: 5px;
  box-shadow: 0 0 10px rgba(0, 0, 0,.1);
  background-color: rgba(255, 255, 255, .5);
}
</style>
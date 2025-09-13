package com.example.service;

import cn.hutool.core.date.DateUtil;
import cn.hutool.core.util.ObjectUtil;
import com.example.common.enums.RoleEnum;
import com.example.entity.Account;
import com.example.entity.CreditScore;
import com.example.entity.User;
import com.example.exception.CustomException;
import com.example.mapper.CreditScoreMapper;
import com.example.mapper.UserMapper;
import com.example.utils.TokenUtils;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;
import java.util.List;

/**
 * 信用分信息业务处理
 **/
@Service
public class CreditScoreService {

    @Resource
    private CreditScoreMapper creditScoreMapper;

    @Resource
    private UserMapper userMapper;

    /**
     * 新增
     */
    public void add(CreditScore creditScore) {
        creditScore.setCreateTime(DateUtil.now());
        if (ObjectUtil.isNotEmpty(creditScore.getTypeName())) {
            if (creditScore.getTypeName().equals("增加")) {
                User user = userMapper.selectById(creditScore.getUserId());
                if (ObjectUtil.isNotEmpty(user)) {
                    user.setCreditScore(user.getCreditScore() + creditScore.getScore());
                    userMapper.updateById(user);
                }
            } else {
                User user = userMapper.selectById(creditScore.getUserId());
                if (ObjectUtil.isNotEmpty(user)) {
//                    判断用户余额是否够减
                    if (user.getCreditScore() < creditScore.getScore()) {
                        throw new CustomException("500", "用户信誉积分不足" + creditScore.getScore());
                    } else {
                        user.setCreditScore(user.getCreditScore() - creditScore.getScore());
                        userMapper.updateById(user);
                    }
                }
            }
        }
        creditScoreMapper.insert(creditScore);
    }

    /**
     * 删除
     */
    public void deleteById(Integer id) {
        creditScoreMapper.deleteById(id);
    }

    /**
     * 批量删除
     */
    public void deleteBatch(List<Integer> ids) {
        for (Integer id : ids) {
            creditScoreMapper.deleteById(id);
        }
    }

    /**
     * 修改
     */
    public void updateById(CreditScore creditScore) {
        creditScoreMapper.updateById(creditScore);
    }

    /**
     * 根据ID查询
     */
    public CreditScore selectById(Integer id) {
        return creditScoreMapper.selectById(id);
    }

    /**
     * 查询所有
     */
    public List<CreditScore> selectAll(CreditScore creditScore) {
        return creditScoreMapper.selectAll(creditScore);
    }

    /**
     * 分页查询
     */
    public PageInfo<CreditScore> selectPage(CreditScore creditScore, Integer pageNum, Integer pageSize) {
        Account currentUser = TokenUtils.getCurrentUser();
        if (RoleEnum.USER.name().equals(currentUser.getRole())) {
            creditScore.setUserId(currentUser.getId());
        }
        PageHelper.startPage(pageNum, pageSize);
        List<CreditScore> list = this.selectAll(creditScore);
        return PageInfo.of(list);
    }

}
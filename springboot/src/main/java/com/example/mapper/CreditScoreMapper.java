package com.example.mapper;

import com.example.entity.CreditScore;
import java.util.List;

/**
 * 操作credit_score相关数据接口
*/
public interface CreditScoreMapper {

    /**
      * 新增
    */
    int insert(CreditScore creditScore);

    /**
      * 删除
    */
    int deleteById(Integer id);

    /**
      * 修改
    */
    int updateById(CreditScore creditScore);

    /**
      * 根据ID查询
    */
    CreditScore selectById(Integer id);

    /**
      * 查询所有
    */
    List<CreditScore> selectAll(CreditScore creditScore);

}
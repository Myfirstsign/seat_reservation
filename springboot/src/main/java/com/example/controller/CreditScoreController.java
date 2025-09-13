package com.example.controller;

import com.example.common.Result;
import com.example.entity.CreditScore;
import com.example.service.CreditScoreService;
import com.github.pagehelper.PageInfo;
import org.springframework.web.bind.annotation.*;
import jakarta.annotation.Resource;
import java.util.List;

/**
 * 信用分信息前端操作接口
 **/
@RestController
@RequestMapping("/creditScore")
public class CreditScoreController {

    @Resource
    private CreditScoreService creditScoreService;

    /**
     * 新增
     */
    @PostMapping("/add")
    public Result add(@RequestBody CreditScore creditScore) {
        creditScoreService.add(creditScore);
        return Result.success();
    }

    /**
     * 删除
     */
    @DeleteMapping("/delete/{id}")
    public Result deleteById(@PathVariable Integer id) {
        creditScoreService.deleteById(id);
        return Result.success();
    }

    /**
     * 批量删除
     */
    @DeleteMapping("/delete/batch")
    public Result deleteBatch(@RequestBody List<Integer> ids) {
        creditScoreService.deleteBatch(ids);
        return Result.success();
    }

    /**
     * 修改
     */
    @PutMapping("/update")
    public Result updateById(@RequestBody CreditScore creditScore) {
        creditScoreService.updateById(creditScore);
        return Result.success();
    }

    /**
     * 根据ID查询
     */
    @GetMapping("/selectById/{id}")
    public Result selectById(@PathVariable Integer id) {
        CreditScore creditScore = creditScoreService.selectById(id);
        return Result.success(creditScore);
    }

    /**
     * 查询所有
     */
    @GetMapping("/selectAll")
    public Result selectAll(CreditScore creditScore) {
        List<CreditScore> list = creditScoreService.selectAll(creditScore);
        return Result.success(list);
    }

    /**
     * 分页查询
     */
    @GetMapping("/selectPage")
    public Result selectPage(CreditScore creditScore,
                             @RequestParam(defaultValue = "1") Integer pageNum,
                             @RequestParam(defaultValue = "10") Integer pageSize) {
        PageInfo<CreditScore> page = creditScoreService.selectPage(creditScore, pageNum, pageSize);
        return Result.success(page);
    }

}
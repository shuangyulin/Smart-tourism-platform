package com.controller;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.text.ParseException;
import java.util.*;
import java.lang.*;
import java.math.*;
import java.util.stream.Collectors;
import javax.servlet.http.HttpServletRequest;
import com.utils.ValidatorUtils;
import com.utils.DeSensUtil;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.annotation.IgnoreAuth;

import com.entity.JingdianleixingEntity;
import com.entity.view.JingdianleixingView;

import com.service.JingdianleixingService;
import com.service.TokenService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;

/**
 * 景点类型
 * 后端接口
 * @author 
 * @email 
 * @date 2025-04-03 09:58:23
 */
@RestController
@RequestMapping("/jingdianleixing")
public class JingdianleixingController {
    @Autowired
    private JingdianleixingService jingdianleixingService;






    



    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,JingdianleixingEntity jingdianleixing,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<JingdianleixingEntity> ew = new EntityWrapper<JingdianleixingEntity>();


        //查询结果
		PageUtils page = jingdianleixingService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, jingdianleixing), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }
    
    /**
     * 前台列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,JingdianleixingEntity jingdianleixing, 
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<JingdianleixingEntity> ew = new EntityWrapper<JingdianleixingEntity>();

        //查询结果
		PageUtils page = jingdianleixingService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, jingdianleixing), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }



	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( JingdianleixingEntity jingdianleixing){
       	EntityWrapper<JingdianleixingEntity> ew = new EntityWrapper<JingdianleixingEntity>();
      	ew.allEq(MPUtil.allEQMapPre( jingdianleixing, "jingdianleixing")); 
        return R.ok().put("data", jingdianleixingService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(JingdianleixingEntity jingdianleixing){
        EntityWrapper< JingdianleixingEntity> ew = new EntityWrapper< JingdianleixingEntity>();
 		ew.allEq(MPUtil.allEQMapPre( jingdianleixing, "jingdianleixing")); 
		JingdianleixingView jingdianleixingView =  jingdianleixingService.selectView(ew);
		return R.ok("查询景点类型成功").put("data", jingdianleixingView);
    }
	
    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        JingdianleixingEntity jingdianleixing = jingdianleixingService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(jingdianleixing,deSens);
        return R.ok().put("data", jingdianleixing);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        JingdianleixingEntity jingdianleixing = jingdianleixingService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(jingdianleixing,deSens);
        return R.ok().put("data", jingdianleixing);
    }
    



    /**
     * 后台保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody JingdianleixingEntity jingdianleixing, HttpServletRequest request){
        //ValidatorUtils.validateEntity(jingdianleixing);
        jingdianleixingService.insert(jingdianleixing);
        return R.ok().put("data",jingdianleixing.getId());
    }
    
    /**
     * 前台保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody JingdianleixingEntity jingdianleixing, HttpServletRequest request){
        //ValidatorUtils.validateEntity(jingdianleixing);
        jingdianleixingService.insert(jingdianleixing);
        return R.ok().put("data",jingdianleixing.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody JingdianleixingEntity jingdianleixing, HttpServletRequest request){
        //ValidatorUtils.validateEntity(jingdianleixing);
        //全部更新
        jingdianleixingService.updateById(jingdianleixing);
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        jingdianleixingService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    








}

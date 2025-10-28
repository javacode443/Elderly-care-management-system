package com.cl.controller;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.text.ParseException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Map;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Date;
import java.util.List;
import javax.servlet.http.HttpServletRequest;

import com.cl.utils.ValidatorUtils;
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
import com.cl.annotation.IgnoreAuth;

import com.cl.entity.YanglaoyuanEntity;
import com.cl.entity.view.YanglaoyuanView;

import com.cl.service.YanglaoyuanService;
import com.cl.service.TokenService;
import com.cl.utils.PageUtils;
import com.cl.utils.R;
import com.cl.utils.MPUtil;
import com.cl.utils.CommonUtil;
import java.io.IOException;

/**
 * 养老院
 * 后端接口
 * @author 
 * @email 
 * @date 2024-01-31 21:50:01
 */
@RestController
@RequestMapping("/yanglaoyuan")
public class YanglaoyuanController {
    @Autowired
    private YanglaoyuanService yanglaoyuanService;



    


    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,YanglaoyuanEntity yanglaoyuan,
		HttpServletRequest request){
        EntityWrapper<YanglaoyuanEntity> ew = new EntityWrapper<YanglaoyuanEntity>();

		PageUtils page = yanglaoyuanService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, yanglaoyuan), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,YanglaoyuanEntity yanglaoyuan, 
		HttpServletRequest request){
        EntityWrapper<YanglaoyuanEntity> ew = new EntityWrapper<YanglaoyuanEntity>();

		PageUtils page = yanglaoyuanService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, yanglaoyuan), params), params));
        return R.ok().put("data", page);
    }

	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( YanglaoyuanEntity yanglaoyuan){
       	EntityWrapper<YanglaoyuanEntity> ew = new EntityWrapper<YanglaoyuanEntity>();
      	ew.allEq(MPUtil.allEQMapPre( yanglaoyuan, "yanglaoyuan")); 
        return R.ok().put("data", yanglaoyuanService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(YanglaoyuanEntity yanglaoyuan){
        EntityWrapper< YanglaoyuanEntity> ew = new EntityWrapper< YanglaoyuanEntity>();
 		ew.allEq(MPUtil.allEQMapPre( yanglaoyuan, "yanglaoyuan")); 
		YanglaoyuanView yanglaoyuanView =  yanglaoyuanService.selectView(ew);
		return R.ok("查询养老院成功").put("data", yanglaoyuanView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        YanglaoyuanEntity yanglaoyuan = yanglaoyuanService.selectById(id);
		yanglaoyuan = yanglaoyuanService.selectView(new EntityWrapper<YanglaoyuanEntity>().eq("id", id));
        return R.ok().put("data", yanglaoyuan);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        YanglaoyuanEntity yanglaoyuan = yanglaoyuanService.selectById(id);
		yanglaoyuan = yanglaoyuanService.selectView(new EntityWrapper<YanglaoyuanEntity>().eq("id", id));
        return R.ok().put("data", yanglaoyuan);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody YanglaoyuanEntity yanglaoyuan, HttpServletRequest request){
    	yanglaoyuan.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(yanglaoyuan);
        yanglaoyuanService.insert(yanglaoyuan);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody YanglaoyuanEntity yanglaoyuan, HttpServletRequest request){
    	yanglaoyuan.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(yanglaoyuan);
        yanglaoyuanService.insert(yanglaoyuan);
        return R.ok();
    }



    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody YanglaoyuanEntity yanglaoyuan, HttpServletRequest request){
        //ValidatorUtils.validateEntity(yanglaoyuan);
        yanglaoyuanService.updateById(yanglaoyuan);//全部更新
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        yanglaoyuanService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	








}

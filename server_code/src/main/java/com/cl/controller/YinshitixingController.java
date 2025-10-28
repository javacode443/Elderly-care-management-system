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

import com.cl.entity.YinshitixingEntity;
import com.cl.entity.view.YinshitixingView;

import com.cl.service.YinshitixingService;
import com.cl.service.TokenService;
import com.cl.utils.PageUtils;
import com.cl.utils.R;
import com.cl.utils.MPUtil;
import com.cl.utils.CommonUtil;
import java.io.IOException;

/**
 * 饮食提醒
 * 后端接口
 * @author 
 * @email 
 * @date 2024-01-31 21:50:00
 */
@RestController
@RequestMapping("/yinshitixing")
public class YinshitixingController {
    @Autowired
    private YinshitixingService yinshitixingService;



    


    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,YinshitixingEntity yinshitixing,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("laoren")) {
			yinshitixing.setLaorenzhanghao((String)request.getSession().getAttribute("username"));
		}
        EntityWrapper<YinshitixingEntity> ew = new EntityWrapper<YinshitixingEntity>();

		PageUtils page = yinshitixingService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, yinshitixing), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,YinshitixingEntity yinshitixing, 
		HttpServletRequest request){
        EntityWrapper<YinshitixingEntity> ew = new EntityWrapper<YinshitixingEntity>();

		PageUtils page = yinshitixingService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, yinshitixing), params), params));
        return R.ok().put("data", page);
    }

	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( YinshitixingEntity yinshitixing){
       	EntityWrapper<YinshitixingEntity> ew = new EntityWrapper<YinshitixingEntity>();
      	ew.allEq(MPUtil.allEQMapPre( yinshitixing, "yinshitixing")); 
        return R.ok().put("data", yinshitixingService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(YinshitixingEntity yinshitixing){
        EntityWrapper< YinshitixingEntity> ew = new EntityWrapper< YinshitixingEntity>();
 		ew.allEq(MPUtil.allEQMapPre( yinshitixing, "yinshitixing")); 
		YinshitixingView yinshitixingView =  yinshitixingService.selectView(ew);
		return R.ok("查询饮食提醒成功").put("data", yinshitixingView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        YinshitixingEntity yinshitixing = yinshitixingService.selectById(id);
		yinshitixing = yinshitixingService.selectView(new EntityWrapper<YinshitixingEntity>().eq("id", id));
        return R.ok().put("data", yinshitixing);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        YinshitixingEntity yinshitixing = yinshitixingService.selectById(id);
		yinshitixing = yinshitixingService.selectView(new EntityWrapper<YinshitixingEntity>().eq("id", id));
        return R.ok().put("data", yinshitixing);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody YinshitixingEntity yinshitixing, HttpServletRequest request){
    	yinshitixing.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(yinshitixing);
        yinshitixingService.insert(yinshitixing);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody YinshitixingEntity yinshitixing, HttpServletRequest request){
    	yinshitixing.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(yinshitixing);
        yinshitixingService.insert(yinshitixing);
        return R.ok();
    }



    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody YinshitixingEntity yinshitixing, HttpServletRequest request){
        //ValidatorUtils.validateEntity(yinshitixing);
        yinshitixingService.updateById(yinshitixing);//全部更新
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        yinshitixingService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	








}

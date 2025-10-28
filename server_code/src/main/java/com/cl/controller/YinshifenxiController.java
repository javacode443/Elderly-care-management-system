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

import com.cl.entity.YinshifenxiEntity;
import com.cl.entity.view.YinshifenxiView;

import com.cl.service.YinshifenxiService;
import com.cl.service.TokenService;
import com.cl.utils.PageUtils;
import com.cl.utils.R;
import com.cl.utils.MPUtil;
import com.cl.utils.CommonUtil;
import java.io.IOException;

/**
 * 饮食分析
 * 后端接口
 * @author 
 * @email 
 * @date 2024-01-31 21:50:00
 */
@RestController
@RequestMapping("/yinshifenxi")
public class YinshifenxiController {
    @Autowired
    private YinshifenxiService yinshifenxiService;



    


    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,YinshifenxiEntity yinshifenxi,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("laoren")) {
			yinshifenxi.setLaorenzhanghao((String)request.getSession().getAttribute("username"));
		}
        EntityWrapper<YinshifenxiEntity> ew = new EntityWrapper<YinshifenxiEntity>();

		PageUtils page = yinshifenxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, yinshifenxi), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,YinshifenxiEntity yinshifenxi, 
		HttpServletRequest request){
        EntityWrapper<YinshifenxiEntity> ew = new EntityWrapper<YinshifenxiEntity>();

		PageUtils page = yinshifenxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, yinshifenxi), params), params));
        return R.ok().put("data", page);
    }

	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( YinshifenxiEntity yinshifenxi){
       	EntityWrapper<YinshifenxiEntity> ew = new EntityWrapper<YinshifenxiEntity>();
      	ew.allEq(MPUtil.allEQMapPre( yinshifenxi, "yinshifenxi")); 
        return R.ok().put("data", yinshifenxiService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(YinshifenxiEntity yinshifenxi){
        EntityWrapper< YinshifenxiEntity> ew = new EntityWrapper< YinshifenxiEntity>();
 		ew.allEq(MPUtil.allEQMapPre( yinshifenxi, "yinshifenxi")); 
		YinshifenxiView yinshifenxiView =  yinshifenxiService.selectView(ew);
		return R.ok("查询饮食分析成功").put("data", yinshifenxiView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        YinshifenxiEntity yinshifenxi = yinshifenxiService.selectById(id);
		yinshifenxi = yinshifenxiService.selectView(new EntityWrapper<YinshifenxiEntity>().eq("id", id));
        return R.ok().put("data", yinshifenxi);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        YinshifenxiEntity yinshifenxi = yinshifenxiService.selectById(id);
		yinshifenxi = yinshifenxiService.selectView(new EntityWrapper<YinshifenxiEntity>().eq("id", id));
        return R.ok().put("data", yinshifenxi);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody YinshifenxiEntity yinshifenxi, HttpServletRequest request){
    	yinshifenxi.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(yinshifenxi);
        yinshifenxiService.insert(yinshifenxi);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody YinshifenxiEntity yinshifenxi, HttpServletRequest request){
    	yinshifenxi.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(yinshifenxi);
        yinshifenxiService.insert(yinshifenxi);
        return R.ok();
    }



    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody YinshifenxiEntity yinshifenxi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(yinshifenxi);
        yinshifenxiService.updateById(yinshifenxi);//全部更新
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        yinshifenxiService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	








}

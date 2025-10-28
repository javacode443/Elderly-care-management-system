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

import com.cl.entity.JinjitongzhiEntity;
import com.cl.entity.view.JinjitongzhiView;

import com.cl.service.JinjitongzhiService;
import com.cl.service.TokenService;
import com.cl.utils.PageUtils;
import com.cl.utils.R;
import com.cl.utils.MPUtil;
import com.cl.utils.CommonUtil;
import java.io.IOException;

/**
 * 紧急通知
 * 后端接口
 * @author 
 * @email 
 * @date 2024-01-31 21:50:01
 */
@RestController
@RequestMapping("/jinjitongzhi")
public class JinjitongzhiController {
    @Autowired
    private JinjitongzhiService jinjitongzhiService;



    


    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,JinjitongzhiEntity jinjitongzhi,
		HttpServletRequest request){
        EntityWrapper<JinjitongzhiEntity> ew = new EntityWrapper<JinjitongzhiEntity>();

		PageUtils page = jinjitongzhiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, jinjitongzhi), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,JinjitongzhiEntity jinjitongzhi, 
		HttpServletRequest request){
        EntityWrapper<JinjitongzhiEntity> ew = new EntityWrapper<JinjitongzhiEntity>();

		PageUtils page = jinjitongzhiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, jinjitongzhi), params), params));
        return R.ok().put("data", page);
    }

	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( JinjitongzhiEntity jinjitongzhi){
       	EntityWrapper<JinjitongzhiEntity> ew = new EntityWrapper<JinjitongzhiEntity>();
      	ew.allEq(MPUtil.allEQMapPre( jinjitongzhi, "jinjitongzhi")); 
        return R.ok().put("data", jinjitongzhiService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(JinjitongzhiEntity jinjitongzhi){
        EntityWrapper< JinjitongzhiEntity> ew = new EntityWrapper< JinjitongzhiEntity>();
 		ew.allEq(MPUtil.allEQMapPre( jinjitongzhi, "jinjitongzhi")); 
		JinjitongzhiView jinjitongzhiView =  jinjitongzhiService.selectView(ew);
		return R.ok("查询紧急通知成功").put("data", jinjitongzhiView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        JinjitongzhiEntity jinjitongzhi = jinjitongzhiService.selectById(id);
		jinjitongzhi = jinjitongzhiService.selectView(new EntityWrapper<JinjitongzhiEntity>().eq("id", id));
        return R.ok().put("data", jinjitongzhi);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        JinjitongzhiEntity jinjitongzhi = jinjitongzhiService.selectById(id);
		jinjitongzhi = jinjitongzhiService.selectView(new EntityWrapper<JinjitongzhiEntity>().eq("id", id));
        return R.ok().put("data", jinjitongzhi);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody JinjitongzhiEntity jinjitongzhi, HttpServletRequest request){
    	jinjitongzhi.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(jinjitongzhi);
        jinjitongzhiService.insert(jinjitongzhi);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody JinjitongzhiEntity jinjitongzhi, HttpServletRequest request){
    	jinjitongzhi.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(jinjitongzhi);
        jinjitongzhiService.insert(jinjitongzhi);
        return R.ok();
    }



    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody JinjitongzhiEntity jinjitongzhi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(jinjitongzhi);
        jinjitongzhiService.updateById(jinjitongzhi);//全部更新
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        jinjitongzhiService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	








}

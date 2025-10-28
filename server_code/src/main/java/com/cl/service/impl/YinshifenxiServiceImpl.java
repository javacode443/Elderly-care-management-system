package com.cl.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.cl.utils.PageUtils;
import com.cl.utils.Query;


import com.cl.dao.YinshifenxiDao;
import com.cl.entity.YinshifenxiEntity;
import com.cl.service.YinshifenxiService;
import com.cl.entity.view.YinshifenxiView;

@Service("yinshifenxiService")
public class YinshifenxiServiceImpl extends ServiceImpl<YinshifenxiDao, YinshifenxiEntity> implements YinshifenxiService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<YinshifenxiEntity> page = this.selectPage(
                new Query<YinshifenxiEntity>(params).getPage(),
                new EntityWrapper<YinshifenxiEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<YinshifenxiEntity> wrapper) {
		  Page<YinshifenxiView> page =new Query<YinshifenxiView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
	@Override
	public List<YinshifenxiView> selectListView(Wrapper<YinshifenxiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public YinshifenxiView selectView(Wrapper<YinshifenxiEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}

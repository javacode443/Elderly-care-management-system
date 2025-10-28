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


import com.cl.dao.YinshitixingDao;
import com.cl.entity.YinshitixingEntity;
import com.cl.service.YinshitixingService;
import com.cl.entity.view.YinshitixingView;

@Service("yinshitixingService")
public class YinshitixingServiceImpl extends ServiceImpl<YinshitixingDao, YinshitixingEntity> implements YinshitixingService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<YinshitixingEntity> page = this.selectPage(
                new Query<YinshitixingEntity>(params).getPage(),
                new EntityWrapper<YinshitixingEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<YinshitixingEntity> wrapper) {
		  Page<YinshitixingView> page =new Query<YinshitixingView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
	@Override
	public List<YinshitixingView> selectListView(Wrapper<YinshitixingEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public YinshitixingView selectView(Wrapper<YinshitixingEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}

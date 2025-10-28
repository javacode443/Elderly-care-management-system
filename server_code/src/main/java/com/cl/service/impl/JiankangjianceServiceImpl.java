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


import com.cl.dao.JiankangjianceDao;
import com.cl.entity.JiankangjianceEntity;
import com.cl.service.JiankangjianceService;
import com.cl.entity.view.JiankangjianceView;

@Service("jiankangjianceService")
public class JiankangjianceServiceImpl extends ServiceImpl<JiankangjianceDao, JiankangjianceEntity> implements JiankangjianceService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<JiankangjianceEntity> page = this.selectPage(
                new Query<JiankangjianceEntity>(params).getPage(),
                new EntityWrapper<JiankangjianceEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<JiankangjianceEntity> wrapper) {
		  Page<JiankangjianceView> page =new Query<JiankangjianceView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
	@Override
	public List<JiankangjianceView> selectListView(Wrapper<JiankangjianceEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public JiankangjianceView selectView(Wrapper<JiankangjianceEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}

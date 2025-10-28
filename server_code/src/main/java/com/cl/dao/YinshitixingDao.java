package com.cl.dao;

import com.cl.entity.YinshitixingEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.YinshitixingView;


/**
 * 饮食提醒
 * 
 * @author 
 * @email 
 * @date 2024-01-31 21:50:00
 */
public interface YinshitixingDao extends BaseMapper<YinshitixingEntity> {
	
	List<YinshitixingView> selectListView(@Param("ew") Wrapper<YinshitixingEntity> wrapper);

	List<YinshitixingView> selectListView(Pagination page,@Param("ew") Wrapper<YinshitixingEntity> wrapper);
	
	YinshitixingView selectView(@Param("ew") Wrapper<YinshitixingEntity> wrapper);
	

}

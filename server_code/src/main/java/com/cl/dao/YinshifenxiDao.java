package com.cl.dao;

import com.cl.entity.YinshifenxiEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.YinshifenxiView;


/**
 * 饮食分析
 * 
 * @author 
 * @email 
 * @date 2024-01-31 21:50:00
 */
public interface YinshifenxiDao extends BaseMapper<YinshifenxiEntity> {
	
	List<YinshifenxiView> selectListView(@Param("ew") Wrapper<YinshifenxiEntity> wrapper);

	List<YinshifenxiView> selectListView(Pagination page,@Param("ew") Wrapper<YinshifenxiEntity> wrapper);
	
	YinshifenxiView selectView(@Param("ew") Wrapper<YinshifenxiEntity> wrapper);
	

}

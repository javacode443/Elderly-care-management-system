package com.cl.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.cl.utils.PageUtils;
import com.cl.entity.YinshifenxiEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.YinshifenxiView;


/**
 * 饮食分析
 *
 * @author 
 * @email 
 * @date 2024-01-31 21:50:00
 */
public interface YinshifenxiService extends IService<YinshifenxiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<YinshifenxiView> selectListView(Wrapper<YinshifenxiEntity> wrapper);
   	
   	YinshifenxiView selectView(@Param("ew") Wrapper<YinshifenxiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<YinshifenxiEntity> wrapper);
   	

}


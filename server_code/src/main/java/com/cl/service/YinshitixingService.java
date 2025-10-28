package com.cl.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.cl.utils.PageUtils;
import com.cl.entity.YinshitixingEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.YinshitixingView;


/**
 * 饮食提醒
 *
 * @author 
 * @email 
 * @date 2024-01-31 21:50:00
 */
public interface YinshitixingService extends IService<YinshitixingEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<YinshitixingView> selectListView(Wrapper<YinshitixingEntity> wrapper);
   	
   	YinshitixingView selectView(@Param("ew") Wrapper<YinshitixingEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<YinshitixingEntity> wrapper);
   	

}


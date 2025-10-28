package com.cl.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.cl.utils.PageUtils;
import com.cl.entity.YanglaoyuanEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.YanglaoyuanView;


/**
 * 养老院
 *
 * @author 
 * @email 
 * @date 2024-01-31 21:50:01
 */
public interface YanglaoyuanService extends IService<YanglaoyuanEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<YanglaoyuanView> selectListView(Wrapper<YanglaoyuanEntity> wrapper);
   	
   	YanglaoyuanView selectView(@Param("ew") Wrapper<YanglaoyuanEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<YanglaoyuanEntity> wrapper);
   	

}


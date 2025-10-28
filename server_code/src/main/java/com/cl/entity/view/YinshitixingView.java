package com.cl.entity.view;

import com.cl.entity.YinshitixingEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.cl.utils.EncryptUtil;
 

/**
 * 饮食提醒
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2024-01-31 21:50:00
 */
@TableName("yinshitixing")
public class YinshitixingView  extends YinshitixingEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public YinshitixingView(){
	}
 
 	public YinshitixingView(YinshitixingEntity yinshitixingEntity){
 	try {
			BeanUtils.copyProperties(this, yinshitixingEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}

package com.cl.entity.view;

import com.cl.entity.YinshifenxiEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.cl.utils.EncryptUtil;
 

/**
 * 饮食分析
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2024-01-31 21:50:00
 */
@TableName("yinshifenxi")
public class YinshifenxiView  extends YinshifenxiEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public YinshifenxiView(){
	}
 
 	public YinshifenxiView(YinshifenxiEntity yinshifenxiEntity){
 	try {
			BeanUtils.copyProperties(this, yinshifenxiEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}

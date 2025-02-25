package kr.mil.ncoa.common.vo;


import java.util.HashMap;

import lombok.extern.slf4j.Slf4j;

@Slf4j
public class ReturnHashMap extends HashMap<String, Object> {

	private static final long serialVersionUID = -7147563216355270352L;
	
	
	/** 커스텀 메서드 구현 */
	
	public String getAsString(String key) {
		try {
			return super.get(key) != null ? super.get(key).toString() : null;
		} catch (RuntimeException e) {
			log.error(e.getMessage());
			return null;
		}
	}
	
	public Integer getAsInteger(String key) {
		try {
			return getAsString(key) != null ? Integer.parseInt(getAsString(key)) : null;
		} catch (RuntimeException e) {
			log.error(e.getMessage());
			return null;
		}
	}
	
	public Double getAsDouble(String key) {
		try {
			return getAsString(key) != null ? Double.parseDouble(getAsString(key)) : null;
		} catch (RuntimeException e) {
			log.error(e.getMessage());
			return null;
		}
	}
	
	public Boolean getAsBoolean(String key) {
		try {
			return getAsString(key) != null ? Boolean.parseBoolean(getAsString(key)) : false;
		} catch (RuntimeException e) {
			log.error(e.getMessage());
			return false;
		}
	}
	
}

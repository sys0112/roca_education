package kr.mil.ncoa.common.vo;

import java.util.Collection;
import java.util.HashMap;
import java.util.Map;
import java.util.Set;

import lombok.extern.slf4j.Slf4j;

@Slf4j
public class ParamMap {
	
	Map<String, Object> map = new HashMap<>();
	
	
	public Map<String, Object> getMap() {
		return map;
	}
	
	/** Map 인터페이스 구현 */
	
	public int size() {
		return map.size();
	}
	
	public boolean isEmpty() {
		return map.isEmpty();
	}
	
	public boolean containsKey(Object key) {
		return map.containsKey(key);
	}
	
	public boolean containsValue(Object value) {
		return map.containsValue(value);
	}
	
	public Object get(String key) {
		return map.get(key);
	}
	
	public void put(String key, Object value) {
		this.map.put(key, value);
	}
	
	public Object remove(String key) {
		return map.remove(key);
	}
	
	public void putAll(Map<String, Object> m) {
		map.putAll(m);
	}
	
	public void clear() {
		map.clear();
	}
	
	public Set<String> keySet() {
		return map.keySet();
	}
	
	public Collection<Object> values() {
		return map.values();
	}
	
	public Set<Map.Entry<String, Object>> entrySet() {
		return map.entrySet();
	}
	
	
	/** 커스텀 메서드 구현 */
	
	public String getAsString(String key) {
		try {
			return map.get(key) != null ? map.get(key).toString() : null;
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
	
	public String toString() {
	    StringBuilder sb = new StringBuilder();
	    sb.append("ParamMap{");
	    for (Map.Entry<String, Object> entry : map.entrySet()) {
	        sb.append(entry.getKey()).append(" : ").append(entry.getValue()).append(", ");
	    }
	    if (!map.isEmpty()) {
	        sb.setLength(sb.length() - 2); // 마지막 ", " 제거
	    }
	    sb.append("}");
	    return sb.toString();
	}

}

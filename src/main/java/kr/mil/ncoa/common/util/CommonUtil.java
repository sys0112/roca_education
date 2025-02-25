package kr.mil.ncoa.common.util;

import java.util.List;
import java.util.Map;

import lombok.extern.slf4j.Slf4j;
import net.sf.json.JSONArray;
import net.sf.json.JSONObject;

@Slf4j
public class CommonUtil {

	// List<Map<..>> => json array로 변환
	@SuppressWarnings("unchecked")
	public static JSONArray convertListToJson(List<Map<String, Object>> listMap) {

	    JSONArray jsonArray = new JSONArray();
	    for (Map<String, Object> map : listMap) {
	        jsonArray.add(convertMapToJson(map));
	    }
	    return jsonArray;

	}

	// Map<..> => json으로 변환
	@SuppressWarnings("unchecked")
	public static JSONObject convertMapToJson(Map<String, Object> map) {

	    JSONObject json = new JSONObject();
	    for (Map.Entry<String, Object> entry : map.entrySet()) {
	        String key = entry.getKey();
	        Object value = entry.getValue();
	        json.put(key, value);
	    }
	    return json;
	}

}

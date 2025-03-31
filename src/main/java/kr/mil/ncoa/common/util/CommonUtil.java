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
	
    public static String mapToString(Map<String, Object> map) {
        StringBuilder sb = new StringBuilder();
        sb.append("Map{");
        for (Map.Entry<String, Object> entry : map.entrySet()) {
            sb.append(entry.getKey()).append(" : ").append(entry.getValue()).append(", ");
        }
        if (!map.isEmpty()) {
            sb.setLength(sb.length() - 2);
        }
        sb.append("}");
        return sb.toString();
    }
	
    public static String mapListToString(List<Map<String, Object>> mapList) {

        if (mapList == null || mapList.isEmpty()) {
            return "MapList{출력할 데이터가 없습니다.}";
        }

        StringBuilder sb = new StringBuilder();
        sb.append("MapList{\n");

        for (int i = 0; i < mapList.size(); i++) {
            sb.append("=== Map ").append(i + 1).append(" ===\n");
            Map<String, Object> map = mapList.get(i);
            sb.append(mapToString(map)).append("\n");
        }

        sb.append("}");
        return sb.toString();
    }	

}

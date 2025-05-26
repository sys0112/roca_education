package kr.mil.ncoa.education.support.equipment.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.com.cmm.util.EgovHttpRequestHelper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.dao.CommonDao;
import kr.mil.ncoa.common.util.SessionUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service("educationRegistEquipmentService")
public class RegistEquipmentService {

	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "education.support.equipment.registEquipment.";

	// 교육장비/교보재 리스트 가져오기
	public ReturnHashMap selectEquipmentList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectEquipmentList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 교육장비/교보재 삭제
	public ReturnHashMap deleteEquipment(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;
		
		try {
			// 사용자 IP
			paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
			// 사용자 ID
			paramMap.put("inputId", SessionUtil.getUserId());
			paramMap.put("updateId", SessionUtil.getUserId());
			// 수정 URI
			paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());
			
			// 교육장비/교보재 대여이력 체크
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "대여가 진행되었던 장비(교보재) 이므로 삭제하실 수 없습니다.");
				return resultMap;
			}

			// 삭제 처리
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteEquipment", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteEquipment error!");
		}

		return resultMap;
	}

	// 교육장비/교보재 저장
	public ReturnHashMap saveEquipment(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;

		try {
			for (int i = 0; i < paramMapList.size(); i++) {
				// 사용자 IP
				paramMapList.get(i).put("updateIp", EgovHttpRequestHelper.getRequestIp());
				// 사용자 ID
				paramMapList.get(i).put("inputId", SessionUtil.getUserId());
				paramMapList.get(i).put("updateId", SessionUtil.getUserId());
				// 수정 URI
				paramMapList.get(i).put("updatePg", EgovHttpRequestHelper.getRequestURI());
			}
			
			// 저장 처리
			Map<String, Object> paramMap = new HashMap<String, Object>();
			paramMap.put("dataList", paramMapList);
			resultCount = commonDao.update(SQLNAMESPACE, "saveEquipment", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveEquipment error!");
		}

		return resultMap;
	}

	// 교육장비/교보재 폐기처리
	public ReturnHashMap discardEquipment(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;

		try {
			for (int i = 0; i < paramMapList.size(); i++) {
				// 사용자 IP
				paramMapList.get(i).put("updateIp", EgovHttpRequestHelper.getRequestIp());
				// 사용자 ID
				paramMapList.get(i).put("inputId", SessionUtil.getUserId());
				paramMapList.get(i).put("updateId", SessionUtil.getUserId());
				// 수정 URI
				paramMapList.get(i).put("updatePg", EgovHttpRequestHelper.getRequestURI());
			}
			
			// 폐기 처리
			Map<String, Object> paramMap = new HashMap<String, Object>();
			paramMap.put("dataList", paramMapList);
			resultCount = commonDao.update(SQLNAMESPACE, "discardEquipment", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "폐기처리가 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "폐기처리에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("discardEquipment error!");
		}

		return resultMap;
	}
}

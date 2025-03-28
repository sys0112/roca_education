package kr.mil.ncoa.assessment.assessment.traininggrade.service;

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
@Service("traininggradeBasicMngService")
public class BasicMngService {
	@Autowired
	private CommonDao commonDao;
	
	private final String SQLNAMESPACE = "assessment.assessment.traininggrade.";
	
	
	public ReturnHashMap selectYearChoice(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectYearChoice", paramMap);
		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	public ReturnHashMap selectGwajeongChoice(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectGwajeongChoice", paramMap);
		resultMap.put("resultList", resultList);

		return resultMap;
	}	

	
	public ReturnHashMap selectHunryeonChasuChoice(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectHunryeonChasuChoice", paramMap);
		resultMap.put("resultList", resultList);

		return resultMap;
	}	
	
	
	// 공지사항 리스트 가져오기
	public ReturnHashMap selectBasicMngList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectBasicMngList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 공지사항 리스트 가져오기
	public ReturnHashMap selectBasicMngList2(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectBasicMngList2", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 업무 삭제
	public ReturnHashMap deleteBasicMng(ParamMap paramMap) {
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
			
			this.printMap(paramMap);
			
			// 삭제 처리
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteBasicMng", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "1");
				resultMap.put("resultMsg" , "삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteBasicMng error!");
		}

		return resultMap;
	}
	
	//저장
//	public ReturnHashMap saveBasicMng(ParamMap paramMap) {
//		ReturnHashMap resultMap = new ReturnHashMap();
//		
//		int resultCount = 0;
//		
//		try {
//			// 사용자 IP
//			paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
//			// 사용자 ID
//			paramMap.put("inputId", SessionUtil.getUserId());
//			paramMap.put("updateId", SessionUtil.getUserId());
//			// 수정 URI
//			paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());
//			
//			// 삭제 처리
//			resultCount = commonDao.insert(SQLNAMESPACE, "saveBasicMng", paramMap);
//			if (resultCount > -1) {
//				resultMap.put("resultCode", "0");
//				resultMap.put("resultMsg" , "등록 되었습니다.");
//			} else {
//				resultMap.put("resultCode", "-1");
//				resultMap.put("resultMsg" , "등록에 실패하였습니다.");
//			}
//		} catch (Exception e) {
//			log.info("insertTraininggrade error!");
//		}
//
//		return resultMap;
//	}
	
    public static void printMapList(List<Map<String, Object>> mapList) {
        // 리스트가 null이거나 비어있는지 확인
        if (mapList == null || mapList.isEmpty()) {
        	log.info("출력할 데이터가 없습니다.");
            return;
        }

        // 리스트의 각 Map을 순회
        for (int i = 0; i < mapList.size(); i++) {
        	log.info("=== Map " + (i + 1) + " ===");
            Map<String, Object> map = mapList.get(i);

            // Map의 각 키-값 쌍을 순회하며 출력
            for (Map.Entry<String, Object> entry : map.entrySet()) {
                String key = entry.getKey();
                Object value = entry.getValue();
                log.info(key + " : " + value);
            }
            log.info(""); // Map 간 구분을 위한 빈 줄
        }
    }
    
    public static void printMap(ParamMap paramMap) {

        // Map의 각 키-값 쌍을 순회하며 출력
        for (Map.Entry<String, Object> entry : paramMap.entrySet()) {
            String key = entry.getKey();
            Object value = entry.getValue();
            log.info(key + " : " + value);
        }
        log.info(""); // Map 간 구분을 위한 빈 줄
    }    
	
	
	public ReturnHashMap saveBasicMng(List<Map<String, Object>> paramMapList) {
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
			
			printMapList(paramMapList);
			
			// 저장 처리
			Map<String, Object> paramMap = new HashMap<String, Object>();
			paramMap.put("dataList", paramMapList);
			resultCount = commonDao.update(SQLNAMESPACE, "saveBasicMng", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveBasicMng error!");
		}

		return resultMap;
	}	
	
	
	public ReturnHashMap countJucha(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;
		
		try {
			
			this.printMap(paramMap);			
			
			EgovMap result = commonDao.selectOne(SQLNAMESPACE, "countJucha", paramMap);			
			if (Integer.parseInt( result.get("cnt").toString() ) > 0) {
				// 제한코드명 확인
				resultMap.put("resultCode"  , result.get("cnt").toString());
				resultMap.put("resultMsg"   , "이미 생성된 주차가 있습니다.\\n삭제 후 재생성하시겠습니까?");
			} else {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "주차를 생성하시겠습니까?");
			}
		} catch (Exception e) {
			log.info("countJucha error!");
		}

		return resultMap;
	}	
	
	public ReturnHashMap deleteInsertBatchMng(ParamMap paramMap) {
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
			
			// 삭제 처리
			
			// 제한코드명 확인
			resultMap = this.deleteBasicMng(paramMap);
			
			resultCount = commonDao.insert(SQLNAMESPACE, "insertBatchMng", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "1");
				resultMap.put("resultMsg" , "정상 처리 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "추가에 실패하였습니다.");
			}
			
		} catch (Exception e) {
			log.info("insertBatchMng error!");
		}

		return resultMap;
	}		
	
	public ReturnHashMap insertBatchMng(ParamMap paramMap) {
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
			
			// 삭제 처리
			this.printMap(paramMap);
			// 해당내용이 있는지 판단후 삭제 
			resultCount = commonDao.insert(SQLNAMESPACE, "insertBatchMng", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "1");
				resultMap.put("resultMsg" , "정상 처리 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "추가에 실패하였습니다.");
			}
			
		} catch (Exception e) {
			log.info("insertBatchMng error!");
		}

		return resultMap;
	}	
	
	

}
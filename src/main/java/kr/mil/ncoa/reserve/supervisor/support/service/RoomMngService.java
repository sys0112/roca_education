package kr.mil.ncoa.reserve.supervisor.support.service;

import java.util.ArrayList;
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
@Service("reserveRoomMngService")
public class RoomMngService {
	@Autowired
	private CommonDao commonDao;
	
	private final String SQLNAMESPACE = "reserve.supervisor.support.roomMng.";
	
	// 숙소편성 셀렉트 리스트 가져오기  
	public ReturnHashMap selectList1(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectList1", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 숙소편성 셀렉트 리스트 가져오기  
	public ReturnHashMap selectList3(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectList3", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	//학적 수정
	public ReturnHashMap saveRoomMng(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;

		try {
			System.out.println("zzzaa paramMap2: " + paramMapList);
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
			
//					int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "sinsangCntCheck", paramMap);
//
//					// check 값 추가 (cnt > 0 이면 1, 아니면 0)
//					paramMap.put("check", cnt > 0 ? 1 : 0);
//
//					
//					System.out.println("qwqw paramMap4: " + paramMap);
			
			resultCount = commonDao.update(SQLNAMESPACE, "saveRoomMng", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveRegisterTask error!");
		}

		return resultMap;
	}
	
	//학적 수정
	public ReturnHashMap saveRoomMng2(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;

		try {
			System.out.println("zzzaa paramMap3: " + paramMapList);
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
			
//					int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "sinsangCntCheck", paramMap);
//
//					// check 값 추가 (cnt > 0 이면 1, 아니면 0)
//					paramMap.put("check", cnt > 0 ? 1 : 0);
//
//					
//					System.out.println("qwqw paramMap4: " + paramMap);
			
			resultCount = commonDao.update(SQLNAMESPACE, "saveRoomMng2", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveRegisterTask error!");
		}

		return resultMap;
	}
	
//  숙박 정보 삭제 
	public ReturnHashMap deleteRoomMng(ParamMap paramMap) {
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
			
//			// 과제 삭제 처리 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "deleteCheck1", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "호실을 먼저 삭제한 후 처리하세요.");
				return resultMap;
			}
//			
//			// 세부과제 삭제 처리 확인
//			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkSebuCount", paramMap);
//			if (resultCount > 0) {
//				resultMap.put("resultCode", "-1");
//				resultMap.put("resultMsg" , "세부과제를 먼저 삭제한 후 처리하세요.");
//				return resultMap;
//			}

			// 삭제 처리
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteRoomMng", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteRegisterTask error!");
		}

		return resultMap;
	}
	
	public ReturnHashMap deleteRoomMng2(ParamMap paramMap) {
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
			
//			// 과제 삭제 처리 확인
//			resultCount = commonDao.selectOne(SQLNAMESPACE, "deleteCheck1", paramMap);
//			if (resultCount > 0) {
//				resultMap.put("resultCode", "-1");
//				resultMap.put("resultMsg" , "호실을 먼저 삭제한 후 처리하세요.");
//				return resultMap;
//			}
//			
//			// 세부과제 삭제 처리 확인
//			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkSebuCount", paramMap);
//			if (resultCount > 0) {
//				resultMap.put("resultCode", "-1");
//				resultMap.put("resultMsg" , "세부과제를 먼저 삭제한 후 처리하세요.");
//				return resultMap;
//			}

			// 삭제 처리
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteRoomMng2", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteRegisterTask error!");
		}

		return resultMap;
	}
}

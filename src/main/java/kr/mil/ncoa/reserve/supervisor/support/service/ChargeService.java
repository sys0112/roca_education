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
@Service("reserveChargeService")
public class ChargeService {
	
	@Autowired
	private CommonDao commonDao;
	
	private final String SQLNAMESPACE = "reserve.supervisor.support.charge.";
	
	
	// 편성반 셀렉트 박스 리스트 가져오기  
	public ReturnHashMap selectChargeList(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectChargeList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
		
	// 편성반 셀렉트 박스 리스트 가져오기  
	public ReturnHashMap selectPsBanList(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectPsBanList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 건물코드 셀렉트 박스 리스트 가져오기  
	public ReturnHashMap selectSGeonmulCdList(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSGeonmulCdList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 건물코드 셀렉트 박스 리스트 가져오기  
	public ReturnHashMap selectSchengCdList(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		System.out.println("qwqw paramMap57: " + paramMap);
		
		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSchengCdList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 은행 및 계좌 리스트 가져오기  
	public ReturnHashMap getAccountInfo(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "getAccountInfo", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 숙박비 리스트 가져오기  
	public ReturnHashMap getSukbakInfo(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "getSukbakInfo", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 계산 확정 여부 리스트 가져오기  
	public ReturnHashMap hwakjeonCheck1(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "hwakjeonCheck1", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	//관리비 계좌변경
    public ReturnHashMap saveGwanri(List<Map<String, Object>> paramMapList) {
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
			
			//int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "sinsangCntCheck", paramMap);

			// check 값 추가 (cnt > 0 이면 1, 아니면 0)
			//paramMap.put("check", cnt > 0 ? 1 : 0);

			
			
			
			resultCount = commonDao.update(SQLNAMESPACE, "saveGwanri", paramMap);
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

    //관리비 계좌변경
    public ReturnHashMap saveSukbak(List<Map<String, Object>> paramMapList) {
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
			
			//int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "sinsangCntCheck", paramMap);

			// check 값 추가 (cnt > 0 이면 1, 아니면 0)
			//paramMap.put("check", cnt > 0 ? 1 : 0);

			
			System.out.println("qwqw paramMap4: " + paramMap);
			
			resultCount = commonDao.update(SQLNAMESPACE, "saveSukbak", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.error("saveRegisterTask error!", e);  // 예외 전체 출력
		}

		return resultMap;
	}
    
    //리스트1 저장
    public ReturnHashMap saveYogm1(List<Map<String, Object>> paramMapList) {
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
			
			//int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "sinsangCntCheck", paramMap);

			// check 값 추가 (cnt > 0 이면 1, 아니면 0)
			//paramMap.put("check", cnt > 0 ? 1 : 0);

			
			System.out.println("qwqw paramMap4: " + paramMap);
			
			resultCount = commonDao.update(SQLNAMESPACE, "saveYogm1", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.error("saveRegisterTask error!", e);  // 예외 전체 출력
		}

		return resultMap;
	}
    
    // hwakJechul 가져오기
 	public ReturnHashMap hwakJechul(ParamMap paramMap) {
 		ReturnHashMap resultMap = new ReturnHashMap();
 		
 		int resultCount = 0;
 		
 		try {
 			// 사용자 IP
 			String updateIp = EgovHttpRequestHelper.getRequestIp();
 	        // 사용자 ID
 	        String inputId = SessionUtil.getUserId();
 	        String updateId = SessionUtil.getUserId();
 	        // 수정 URI
 	        String updatePg = EgovHttpRequestHelper.getRequestURI();

 	        
 			System.out.println("📦 sendRegisterSubject paramMap2: " + paramMap);

 	        // ParamMap에 값 추가
 	        paramMap.put("updateIp", updateIp);
 	        paramMap.put("inputId", inputId);
 	        paramMap.put("updateId", updateId);
 	        paramMap.put("updatePg", updatePg);


 			// ---------------------- 조건 1: 요금제출 여부 확인 ----------------------
 			int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "yogmCheck1", paramMap);
 			if (cnt == 0) {
 				resultMap.put("resultCode", "-1");
 				resultMap.put("resultMsg", "이미 요금이 확정되었습니다.");
 				return resultMap;
 			}
 			
 			
 			
 			commonDao.delete(SQLNAMESPACE, "deleteJipgye", paramMap);
 			// 전송 처리
 			resultCount = commonDao.update(SQLNAMESPACE, "fnJipgye", paramMap);
 			
 			
 			if (resultCount > -1) {
 				resultMap.put("resultCode", "0");
 				resultMap.put("resultMsg" , "요금산정 일괄생성이 완료되었습니다.");
 			} else {
 				resultMap.put("resultCode", "-1");
 				resultMap.put("resultMsg" , "요금산정 일괄생성에 실패하였습니다.");
 			}
 		} catch (Exception e) {
 			log.info("insertAnnouncement error!");
 			throw new RuntimeException("fnJipgye 처리 중 오류 발생", e); // 트랜잭션 롤백 유도
 		}

 		return resultMap;
 	}
 	
 	// hwakjeongYogm1 가져오기
  	public ReturnHashMap hwakjeongYogm1(ParamMap paramMap) {
  		ReturnHashMap resultMap = new ReturnHashMap();
  		
  		int resultCount = 0;
  		
  		try {
  			// 사용자 IP
  			String updateIp = EgovHttpRequestHelper.getRequestIp();
  	        // 사용자 ID
  	        String inputId = SessionUtil.getUserId();
  	        String updateId = SessionUtil.getUserId();
  	        // 수정 URI
  	        String updatePg = EgovHttpRequestHelper.getRequestURI();

  	        
  			System.out.println("📦 sendRegisterSubject paramMap2: " + paramMap);

  	        // ParamMap에 값 추가
  	        paramMap.put("updateIp", updateIp);
  	        paramMap.put("inputId", inputId);
  	        paramMap.put("updateId", updateId);
  	        paramMap.put("updatePg", updatePg);


  			// ---------------------- 조건 1: 요금제출 여부 확인 ----------------------
  			int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "checkend1", paramMap);
  			if (cnt == 0) {
  				resultMap.put("resultCode", "-1");
  				resultMap.put("resultMsg", "요금산정된 내역이 없습니다.");
  				return resultMap;
  			}
  			

  			// 전송 처리
  			resultCount = commonDao.update(SQLNAMESPACE, "hwakjeongYogm1", paramMap);
  			
  			
  			if (resultCount > -1) {
  				resultMap.put("resultCode", "0");
  				resultMap.put("resultMsg" , "확정처리 되었습니다");
  			} else {
  				resultMap.put("resultCode", "-1");
  				resultMap.put("resultMsg" , "확정처리에 실패하였습니다");
  			}
  		} catch (Exception e) {
  			log.info("insertAnnouncement error!");
  			throw new RuntimeException("fnJipgye 처리 중 오류 발생", e); // 트랜잭션 롤백 유도
  		}

  		return resultMap;
  	}
  	
  	// deleteYogm1 가져오기
   	public ReturnHashMap deleteYogm1(ParamMap paramMap) {
   		ReturnHashMap resultMap = new ReturnHashMap();
   		
   		int resultCount = 0;
   		
   		try {
   			// 사용자 IP
   			String updateIp = EgovHttpRequestHelper.getRequestIp();
   	        // 사용자 ID
   	        String inputId = SessionUtil.getUserId();
   	        String updateId = SessionUtil.getUserId();
   	        // 수정 URI
   	        String updatePg = EgovHttpRequestHelper.getRequestURI();

   	        
   			System.out.println("📦 sendRegisterSubject paramMap2: " + paramMap);

   	        // ParamMap에 값 추가
   	        paramMap.put("updateIp", updateIp);
   	        paramMap.put("inputId", inputId);
   	        paramMap.put("updateId", updateId);
   	        paramMap.put("updatePg", updatePg);


   			// ---------------------- 조건 1: 요금제출 여부 확인 ----------------------
   			int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "checkend2", paramMap);
   			if (cnt == 0) {
   				resultMap.put("resultCode", "-1");
   				resultMap.put("resultMsg", "확정된 내역이 없습니다.");
   				return resultMap;
   			}
   			

   			// 전송 처리
   			resultCount = commonDao.update(SQLNAMESPACE, "deleteYogm1", paramMap);
   			
   			
   			if (resultCount > -1) {
   				resultMap.put("resultCode", "0");
   				resultMap.put("resultMsg" , "확정취소 처리 되었습니다");
   			} else {
   				resultMap.put("resultCode", "-1");
   				resultMap.put("resultMsg" , "확정취소 처리에 실패하였습니다");
   			}
   		} catch (Exception e) {
   			log.info("insertAnnouncement error!");
   			throw new RuntimeException("fnJipgye 처리 중 오류 발생", e); // 트랜잭션 롤백 유도
   		}

   		return resultMap;
   	}
}

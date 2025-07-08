package kr.mil.ncoa.assessment.cadet.traininggrade.service;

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
@Service("assessmentPointMngService")
public class PointMngService {
	
	@Autowired
	private CommonDao commonDao;
	
	private final String SQLNAMESPACE = "assessment.cadet.traininggrade.pointMng.";
	
	// 공지사항 리스트 가져오기
	public ReturnHashMap selectSubjectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSubjectList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 공지사항 리스트 가져오기
	public ReturnHashMap selectFormInwon(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectFormInwon", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
		
	// 공지사항 리스트 가져오기
	public ReturnHashMap selectSubjectList3(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSubjectList3", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 공지사항 리스트 가져오기
	public ReturnHashMap ssaCheck(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "ssaCheck", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	
	 // 
    public ReturnHashMap saveJeomsu(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;

		try {
			
			System.out.println(paramMapList);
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
			resultCount = commonDao.update(SQLNAMESPACE, "saveJeomsu", paramMap);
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
	
	public ReturnHashMap pointMngOpen(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;

		try {
				//Map<String, Object> tempToAdd = new HashMap<>();
				//List<String> keysToRemove = new ArrayList<>();
				Map<String, Object> toAdd = new HashMap<>();
				for (Map.Entry<String, Object> entry : paramMap.entrySet()) {
					String key = entry.getKey();
					if (key.startsWith("param[")) {
						String newKey = key.substring(6, key.length() - 1); // "param[s_year]" → "s_year"
						toAdd.put(newKey, entry.getValue());
					}
				}
				
				paramMap.putAll(toAdd);
				// 사용자 IP
				paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
				// 사용자 ID
				paramMap.put("inputId", SessionUtil.getUserId());
				paramMap.put("updateId", SessionUtil.getUserId());
				// 수정 URI
				paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());
				
				// ---------------------- 조건 1: 최종제출 여부 확인 ----------------------
				int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "binOpenCheck1", paramMap);
				if (cnt > 0) {
					resultMap.put("resultCode", "-1");
					resultMap.put("resultMsg", "[공개불가] 이미 성적공개가 완료된 내역입니다.");
					return resultMap;
				}
				
				// ---------------------- 조건 1: 최종제출 여부 확인 ----------------------
//				cnt = (int) commonDao.selectOne(SQLNAMESPACE, "binOpenCheck2", paramMap);
//				if (cnt > 0) {
//					resultMap.put("resultCode", "-1");
//					resultMap.put("resultMsg", "[공개불가] 이미 성적이 공개된 내역입니다.");
//					return resultMap;
//				}
				
//				// ---------------------- 조건 1: 최종제출 여부 확인 ----------------------
//				cnt = (int) commonDao.selectOne(SQLNAMESPACE, "vfCntCheck", paramMap);
//				if (cnt > 0) {
//					resultMap.put("resultCode", "-1");
//					resultMap.put("resultMsg", "[공개불가] 이미 성적이 공개된 내역입니다.");
//					return resultMap;
//				}
//				
				//System.out.println(paramMap);
			resultCount = commonDao.insert(SQLNAMESPACE, "pointMngOpen", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "1");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.error("saveScoringMng error!", e); // 예외 내용을 포함한 로그 출력
		}

		return resultMap;
	}	
	
	
	// fnJipgye 가져오기
	public ReturnHashMap fnJipgye(ParamMap paramMap) {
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

	        
			//System.out.println("📦 sendRegisterSubject paramMap2: " + paramMap);

	        // ParamMap에 값 추가
	        paramMap.put("updateIp", updateIp);
	        paramMap.put("inputId", inputId);
	        paramMap.put("updateId", updateId);
	        paramMap.put("updatePg", updatePg);
	        
	        paramMap.put("nyeondo", paramMap.get("item[nyeondo]"));
			paramMap.put("chasu", paramMap.get("item[chasu]"));
			paramMap.put("gwajeongGb", paramMap.get("item[gwajeongGb]"));
			paramMap.put("gwamokCd", paramMap.get("item[gwamokCd]"));
			


			// ---------------------- 조건 1: 최종제출 여부 확인 ----------------------
			int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "fnCreateCheck1", paramMap);
			if (cnt == 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg", "[평가>성적합산관리>훈육평가기초관리] 정보를 먼저 입력후 처리 가능합니다.");
				return resultMap;
			}
			
			// ---------------------- 조건 1: 최종제출 여부 확인 ----------------------
			cnt = (int) commonDao.selectOne(SQLNAMESPACE, "fnCreateCheck2", paramMap);
			if (cnt > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg", "[성적집계불가] 이미 평가실로 제출된 내역입니다.");
				return resultMap;
			}
			
			// ---------------------- 조건 1: 최종제출 여부 확인 ----------------------
//			cnt = (int) commonDao.selectOne(SQLNAMESPACE, "fnCreateCheck3", paramMap);
//			if (cnt <= 0) {
//				resultMap.put("resultCode", "-1");
//				resultMap.put("resultMsg", "[성적집계불가] 성적이 공개되지 않은 내역입니다.");
//				return resultMap;
//			}
			
			// ---------------------- 조건 1: 최종제출 여부 확인 ----------------------
			cnt = (int) commonDao.selectOne(SQLNAMESPACE, "fnCreateCheck4", paramMap);
			if (cnt > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg", "[제출불가] 처리되지 않은 성적이의제기 내역이 존재합니다.성적이의제기 내역을 모두 처리하신 후 집계하실 수 있습니다.");
				return resultMap;
			}
			
			// ---------------------- 조건 1: 최종제출 여부 확인 ----------------------
//			cnt = (int) commonDao.selectOne(SQLNAMESPACE, "fnCreateCheck5", paramMap);
//			if (cnt > 0) {
//				resultMap.put("resultCode", "-1");
//				resultMap.put("resultMsg", "[제출불가] 성적확인되지 않은 사관후보생이 존재합니다.\\r\\n모든 사관후보생이 성적을 확인한 후 집계하실 수 있습니다.");
//				return resultMap;
//			}
			
			
			commonDao.delete(SQLNAMESPACE, "deleteJipgye", paramMap);
			// 전송 처리
			resultCount = commonDao.insert(SQLNAMESPACE, "fnJipgye", paramMap);
			
			commonDao.update(SQLNAMESPACE, "fnJipgyeUpdate", paramMap);
			
			
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "과목성적 집계가 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "제출에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("insertAnnouncement error!");
			throw new RuntimeException("fnJipgye 처리 중 오류 발생", e); // 트랜잭션 롤백 유도
		}

		return resultMap;
	}
	

	// dataJechul 가져오기
	public ReturnHashMap dataJechul(ParamMap paramMap) {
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

	        
			//System.out.println("📦 sendRegisterSubject paramMap2: " + paramMap);

	        // ParamMap에 값 추가
	        paramMap.put("updateIp", updateIp);
	        paramMap.put("inputId", inputId);
	        paramMap.put("updateId", updateId);
	        paramMap.put("updatePg", updatePg);
	        
			
	     // ---------------------- 조건 1: 최종제출 여부 확인 ----------------------
 			int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "fnJechulCheck1", paramMap);
 			if (cnt == 0) {
 				resultMap.put("resultCode", "-1");
 				resultMap.put("resultMsg", "[제출불가] 이미 평가실로 제출된 내역입니다.");
 				return resultMap;
 			}
	     			
	        // 전송 처리
	     	resultCount = commonDao.delete(SQLNAMESPACE, "dataJechul", paramMap);
	     			
			
			
			
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "상벌점 내역 제출이 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "상벌점 내역 제출에 실패하였습니다");
			}
		} catch (Exception e) {
			log.info("insertAnnouncement error!");
			throw new RuntimeException("fnJipgye 처리 중 오류 발생", e); // 트랜잭션 롤백 유도
		}

		return resultMap;
	}
	
	
	// dataJechul 가져오기
	public ReturnHashMap deleteJechul(ParamMap paramMap) {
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

	        
			//System.out.println("📦 sendRegisterSubject paramMap2: " + paramMap);

	        // ParamMap에 값 추가
	        paramMap.put("updateIp", updateIp);
	        paramMap.put("inputId", inputId);
	        paramMap.put("updateId", updateId);
	        paramMap.put("updatePg", updatePg);
	        
	    	// ---------------------- 조건 1: 최종제출 여부 확인 ----------------------
			int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "openCancelCheck1", paramMap);
			if (cnt > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg", "[공개취소 불가] 이미 평가실로 제출된 내역입니다.");
				return resultMap;
			}
			
			// ---------------------- 조건 1: 최종제출 여부 확인 ----------------------
			cnt = (int) commonDao.selectOne(SQLNAMESPACE, "openCancelCheck2", paramMap);
			if (cnt > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg", "[공개취소 불가] 공개된 성적이 없습니다.");
				return resultMap;
			}
	        
			

			
			commonDao.delete(SQLNAMESPACE, "cancelDelete", paramMap);
				
			// 전송 처리
			resultCount = commonDao.update(SQLNAMESPACE, "cancelUpdate", paramMap);
			
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "성적 공개 취소가 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "제출에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("insertAnnouncement error!");
			throw new RuntimeException("fnJipgye 처리 중 오류 발생", e); // 트랜잭션 롤백 유도
		}

		return resultMap;
	}
	
	

}

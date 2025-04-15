package kr.mil.ncoa.assessment.assessment.standard.service;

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
@Service("assessmentRegisterTaskInstructorService")
public class RegisterTaskInstructorService {
	@Autowired
	private CommonDao commonDao;
	
	private final String SQLNAMESPACE = "assessment.assessment.standard.registerTaskInstructor.";
	
	
	// 평가과목 리스트 가져오기
	public ReturnHashMap selectGaeseolgwamokList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectGaeseolgwamokList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 평가 등급 리스트 가져오기
	public ReturnHashMap selectgwamokRankList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectgwamokRankList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 평가과목별 과제목록 리스트 가져오기 
	public ReturnHashMap selectGwajeList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectGwajeList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 평가과목 상세정보 리스트 가져오기 
	public ReturnHashMap selectFormList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectFormList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 평가과목 저장
	public ReturnHashMap saveRegisterTaskInstructor(ParamMap paramMap, List<Map<String, Object>> paramMapList)  {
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
			log.debug("dataList : {}", paramMap);
			log.debug("paramMapList : {}", paramMapList);
			paramMap.put("dataList", paramMapList);
			resultCount = commonDao.update(SQLNAMESPACE, "saveRegisterTaskInstructor", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveRegisterTaskInstructor error!");
		}

		return resultMap;
	}
	
	// 평가 등급 삭제
	public ReturnHashMap deleteGwamokRank(ParamMap paramMap) {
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
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteGwamokRank", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteGwamokRank error!");
		}

		return resultMap;
	}
	
	//  세부과제 삭제 전 체크 
	public ReturnHashMap checkSebuCount(ParamMap paramMap) {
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
			
			// 임관종합평가 과목내역이 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkSebuCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" ,"세부과제를 먼저 삭제한 후 처리하세요.");
				return resultMap;
			} else {
				resultMap.put("resultCode", "1");
				resultMap.put("resultMsg" ,"과제 [" + paramMap.get("gwajeNm") + "]을(를) 삭제하시겠습니까?");
				return resultMap;
			}
			
		} catch (Exception e) {
			log.info("checkSebuCount error!");
		}

		return resultMap;
	}
	
	// 세부과제 삭제 
	public ReturnHashMap deleteGwaje(ParamMap paramMap) {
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
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteGwaje", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제가 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteGwaje error!");
		}

		return resultMap;
	}
	
	// 과정별 평가과제 및 평가점검표 리스트 가져오기 
	public ReturnHashMap selectCopyRegisterTaskInstructorList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectCopyRegisterTaskInstructorList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 평가과목 저장
	@SuppressWarnings("unused")
	public ReturnHashMap copyRegisterTaskInstructor(ParamMap paramMap, List<Map<String, Object>> paramMapList)  {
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
			int vfRankCnt = commonDao.selectOne(SQLNAMESPACE, "vfRankCnt", paramMap);
			int vfNewCd = commonDao.selectOne(SQLNAMESPACE, "vfNewCd", paramMap);
			for (int i = 0; i < paramMapList.size(); i++) {
				// 사용자 IP
				paramMapList.get(i).put("updateIp", EgovHttpRequestHelper.getRequestIp());
				// 사용자 ID
				paramMapList.get(i).put("inputId", SessionUtil.getUserId());
				paramMapList.get(i).put("updateId", SessionUtil.getUserId());
				// 수정 URI
				paramMapList.get(i).put("updatePg", EgovHttpRequestHelper.getRequestURI());
				int j = i -1;
				if(i == 0) {
					paramMapList.get(i).put("gwajeCdChk", "0");
				} else if (paramMapList.get(i).get("gwajeCd") != paramMapList.get(j).get("gwajeCd")) {
					vfNewCd++;
					paramMapList.get(i).put("newGwajeCd", vfNewCd);
					paramMapList.get(i).put("gwajeCdChk", "1");
				} else if (paramMapList.get(i).get("gwajeCd") == paramMapList.get(j).get("gwajeCd")) {
					paramMapList.get(i).put("gwajeCdChk", "2");
				}
			}
			
			
			//int vfNewCdP = commonDao.selectOne(SQLNAMESPACE, "vfNewCdP", paramMap);
			//paramMap.put("vfNewCdP", vfNewCdP);
			
			paramMap.put("vfNewCd", vfNewCd);
			paramMap.put("vfRankCnt", vfRankCnt);
			// 저장 처리
			log.debug("dataList : {}", paramMap);
			log.debug("paramMapList : {}", paramMapList);
			paramMap.put("dataList", paramMapList);
			log.debug("dataList2 : {}", paramMap);
			resultCount = commonDao.update(SQLNAMESPACE, "copyRegisterTaskInstructor", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveRegisterTaskInstructor error!");
		}

		return resultMap;
	}
}

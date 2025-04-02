package kr.mil.ncoa.commissioned.commissioned.completion.service;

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
@Service("commissionedPeopleMngService")
public class PeopleMngService {
	
	@Autowired
	private CommonDao commonDao;
	
	private final String SQLNAMESPACE = "commissioned.commissioned.completion.peopleMng.";
	
	// 평가과목 리스트 가져오기
	public ReturnHashMap selectSuryoList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		@SuppressWarnings("unused")
		List<EgovMap> resultCountList = commonDao.selectList(SQLNAMESPACE, "selectSuryoCountAndAvg", paramMap);
		System.out.println("resultCountList : " + resultCountList);
		EgovMap countAndAvgMap = resultCountList.get(0);
		
		paramMap.put("totCnt", countAndAvgMap.get("vTotCnt"));
	    paramMap.put("totJeomsu", countAndAvgMap.get("vTotJeomsu"));
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSuryoList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	//  대상자 생성 전 체크 
	public ReturnHashMap checkSuryo(ParamMap paramMap) {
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
			
			// 이관된 자료가 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkSuryoTransferCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "이미 수료처리된 내역이 있습니다.");
				return resultMap;
			}
			
			// 작성된 병과신청 내역이 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkSuryoDetailsCount", paramMap);
			if (paramMap.get("check") == "Create") {
				if (resultCount > 0) {
					resultMap.put("resultCode", "1");
					resultMap.put("resultMsg" , "이미 " + paramMap.get("s_year") + "년도"  + paramMap.get("gwajeongGbNm") + " 과정 수료대상자가 생성되었습니다.. \n삭제 후 다시 생성하시겠습니까?");
					return resultMap;
				} else {
					resultMap.put("resultCode", "1");
					resultMap.put("resultMsg" , paramMap.get("s_year") + "년도"  + paramMap.get("gwajeongGbNm") + " 과정 수료대상자를 생성하시겠습니까?");
					return resultMap;
				}
			} else {
				if (resultCount > 0) {
					resultMap.put("resultCode", "1");
					resultMap.put("resultMsg" , "이미 " + paramMap.get("s_year") + "년도"  + paramMap.get("gwajeongGbNm") + " 과정 수료성적이 생성되었습니다.. \n삭제 후 다시 생성하시겠습니까?");
					return resultMap;
				} else {
					resultMap.put("resultCode", "1");
					resultMap.put("resultMsg" , paramMap.get("s_year") + "년도"  + paramMap.get("gwajeongGbNm") + " 과정 수료성적을 생성하시겠습니까?");
					return resultMap;
				}
			}
			
		} catch (Exception e) {
			log.info("createPeopleMng error!");
		}

		return resultMap;
	}
	
	//  대상자 생성 
	public ReturnHashMap createSuryo(ParamMap paramMap) {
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
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteSuryoseongjeok", paramMap);
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteSuryodaesang", paramMap);
			// 복사 처리
			resultCount = commonDao.insert(SQLNAMESPACE, "createSuryo", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "대상자 생성이 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "대상자 생성에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteTrainingSchedule error!");
		}

		return resultMap;
	}
	
	//  성적집계 
	public ReturnHashMap totSeongjeok(ParamMap paramMap) {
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
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteSuryoseongjeok", paramMap);
			// 복사 처리
			resultCount = commonDao.update(SQLNAMESPACE, "totSeongjeok", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "성적집계가 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "성적집계에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteTrainingSchedule error!");
		}

		return resultMap;
	}
	
	// 평가과목별 과제 저장
	public ReturnHashMap savePeopleMng(List<Map<String, Object>> paramMapList) {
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
			resultCount = commonDao.update(SQLNAMESPACE, "savePeopleMng", paramMap);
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
}

package kr.mil.ncoa.commissioned.commissioned.commissioned.service;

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
@Service("commissionedPeopleMngedService")
public class PeopleMngedService {
	
	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "commissioned.commissioned.commissioned.peopleMng.";
	
	// 임관 대상자 리스트 가져오기
	public ReturnHashMap selectImgwanList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		//토달 개수와 점수 체크
		List<EgovMap> resultCountList = commonDao.selectList(SQLNAMESPACE, "selectImgwanCountAndAvg", paramMap);
		EgovMap countAndAvgMap = resultCountList.get(0);
		
		paramMap.put("totCnt", countAndAvgMap.get("vTotCnt"));
	    paramMap.put("totJeomsu", countAndAvgMap.get("vTotJeomsu"));
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectImgwanList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	//  대상자 생성 전 체크 
	public ReturnHashMap checkImgwan(ParamMap paramMap) {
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
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkImgwanpyeonggaCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "임관종합평가 결과가 확정처리되었습니다.");
				return resultMap;
			}
			
			// 작성된 병과신청 내역이 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkImgwandaesangCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "1");
				resultMap.put("resultMsg" , "이미 " + paramMap.get("s_year") + "년도"  + paramMap.get("gwajeongGbNm") + " 과정 임관대상자가 있습니다.\n삭제 후 다시 생성하시겠습니까?");
				return resultMap;
			} else {
				resultMap.put("resultCode", "1");
				resultMap.put("resultMsg" , paramMap.get("s_year") + "년도"  + paramMap.get("gwajeongGbNm") + " 과정 임관대상자를 생성하시겠습니까?");
				return resultMap;
			}
			
		} catch (Exception e) {
			log.info("checkImgwan error!");
		}

		return resultMap;
	}
	
	//  대상자 생성 
	public ReturnHashMap createImgwan(ParamMap paramMap) {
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
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteImgwan", paramMap);
			// 생성 처리
			resultCount = commonDao.insert(SQLNAMESPACE, "insertImgwan", paramMap);
			resultCount = commonDao.update(SQLNAMESPACE, "updateImgwan", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "임관대상자 생성이 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "임관대상자 생성에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("createImgwan error!");
		}

		return resultMap;
	}
	
	//  임관성적반영 전 체크 
	public ReturnHashMap checkImgwanseongjeok(ParamMap paramMap) {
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
			
			// 작성된 병과신청 내역이 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkImgwanseongjeokCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "1");
				resultMap.put("resultMsg" , "이미 " + paramMap.get("s_year") + "년도"  + paramMap.get("gwajeongGbNm") + " 과정 임관성적이 있습니다.\n삭제 후 다시 반영하시겠습니까?");
				return resultMap;
			} else {
				resultMap.put("resultCode", "1");
				resultMap.put("resultMsg" , paramMap.get("s_year") + "년도"  + paramMap.get("gwajeongGbNm") + " 과정 임관성적을 반영하시겠습니까?");
				return resultMap;
			}
			
		} catch (Exception e) {
			log.info("checkImgwanseongjeok error!");
		}

		return resultMap;
	}
	
	//  임관성적반영 
	public ReturnHashMap createImgwanseongjeok(ParamMap paramMap) {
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
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteImgwanseongjeok", paramMap);
			// 반영 처리
			resultCount = commonDao.insert(SQLNAMESPACE, "insertImgwanseongjeok", paramMap);
			resultCount = commonDao.update(SQLNAMESPACE, "updateImgwanseongjeok", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "임관성적 반영이 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "임관성적 반영에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("createImgwanseongjeok error!");
		}

		return resultMap;
	}
	
	//  임관종합평가 반영 전 체크 
	public ReturnHashMap checkImgwanRst(ParamMap paramMap) {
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
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkIpChasuCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" ,paramMap.get("s_year") + " 년도 임관종합평가 계획이 등록되지 않았습니다.");
				return resultMap;
			}
			
			// 이관된 자료가 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkIpChasuDetailsCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" ,paramMap.get("s_year") + " 년도 미확정된 임관종합평가 내역이 존재합니다.");
				return resultMap;
			}
			
			// 작성된 병과신청 내역이 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkImgwanRstCount", paramMap);
			if (resultCount <= 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" ,paramMap.get("s_year") + " 년도 임관종합평가 결과가 존재하지 않습니다.");
				return resultMap;
			} else {
				resultMap.put("resultCode", "1");
				resultMap.put("resultMsg" , paramMap.get("s_year") + "년도"  + paramMap.get("gwajeongGbNm") + " 과정 임관종합평가를 반영하시겠습니까?");
				return resultMap;
			}
			
		} catch (Exception e) {
			log.info("checkImgwanRst error!");
		}

		return resultMap;
	}
	
	//  임관종합평가 반영 
	public ReturnHashMap createImgwanRst(ParamMap paramMap) {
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
			
			

			// 반영 처리
			resultCount = commonDao.update(SQLNAMESPACE, "updateImgwandaesang", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "임관성적 반영이 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "임관성적 반영에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("createImgwanRst error!");
		}

		return resultMap;
	}
	
	// 임관대상자 저장
	public ReturnHashMap savePeopleMng(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();
		System.out.println(paramMapList);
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
			resultCount = commonDao.update(SQLNAMESPACE, "saveImgwandaesang", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("savePeopleMng error!");
		}

		return resultMap;
	}
}

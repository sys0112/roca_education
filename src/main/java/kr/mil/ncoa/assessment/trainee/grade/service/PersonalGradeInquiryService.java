package kr.mil.ncoa.assessment.trainee.grade.service;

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
@Service("assessmentPersonalGradeInquiryService")
public class PersonalGradeInquiryService {
		
	@Autowired
	private CommonDao commonDao;
	
	private final String SQLNAMESPACE = "assessment.trainee.grade.personalGradeInquiry.";
	
	
	// 공지사항 리스트 가져오기
	public ReturnHashMap selectPersonalGradeInquiryList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		try {
			// 사용자 IP
			paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
			// 사용자 ID
			String userId = SessionUtil.getUserId();
			String userNm = SessionUtil.getUsernm();

			System.out.println("✅ 사용자 ID: " + userId);
			System.out.println("✅ 사용자 이름: " + userNm);
			System.out.println("✅ paramMap zzz 이름: " + paramMap);

			paramMap.put("inputId", userId);
			paramMap.put("updateId", userId);
			paramMap.put("userNm", userNm);

			// 수정 URI
			paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());
			
			
		} catch (Exception e) {
			log.info("deleteAnnouncement error!");
		}
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectPersonalGradeInquiryList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	//이의제기 처리
	public ReturnHashMap manageSincheong(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;
		int updateCount = 0;
		try {
			// 사용자 IP
			String updateIp = EgovHttpRequestHelper.getRequestIp();
	        // 사용자 ID
	        String inputId = SessionUtil.getUserId();
	        String updateId = SessionUtil.getUserId();
	        // 수정 URI
	        String updatePg = EgovHttpRequestHelper.getRequestURI();

	        
			System.out.println("이의제기2: " + paramMap);

	        // ParamMap에 값 추가
	        paramMap.put("updateIp", updateIp);
	        paramMap.put("inputId", inputId);
	        paramMap.put("updateId", updateId);
	        paramMap.put("updatePg", updatePg);

	        
	        Map<String, Object> flatParamMap = new HashMap<>();

	        for (String key : paramMap.keySet()) {
	            Object value = paramMap.get(key);

	            if (key.startsWith("param[") && key.endsWith("]")) {
	                // 예: param[jeongjeongGbNm] → jeongjeongGbNm
	                String flatKey = key.substring(6, key.length() - 1);
	                flatParamMap.put(flatKey, value);
	            } else {
	                // 이미 평면 형태인 경우 그대로 추가 (예: sayu 등)
	                flatParamMap.put(key, value);
	            }
	        }
	        
			// 전송 처리
			resultCount = commonDao.insert(SQLNAMESPACE, "manageSincheong", flatParamMap);
			if (resultCount > -1) {
				System.out.println("ㄴㄴㄴㅋㅋㅋ");
				// gubun 값에 따라 업데이트 쿼리 분기
				String gubun = String.valueOf(paramMap.get("param[gubun]"));
		        System.out.println("구분값 이의제기: " + gubun);
				String updateQueryId = null;

				if ("NO".equals(gubun)) {
					updateQueryId = "updateSincheongStatusA";
				} else if ("SB".equals(gubun)) {
					updateQueryId = "updateSincheongStatusB";
				} else if ("HG".equals(gubun)) {
					updateQueryId = "updateSincheongStatusC";
				} else if ("CR".equals(gubun)) {
					updateQueryId = "updateSincheongStatusD";
				}
				
			// 인서트 성공 시 업데이트 수행
			updateCount = commonDao.update(SQLNAMESPACE, updateQueryId, flatParamMap);

			if (updateCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg", "제출 및 상태 업데이트가 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-2");
				resultMap.put("resultMsg", "제출은 완료되었으나 상태 업데이트에 실패하였습니다.");
			}
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg", "제출에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("insertAnnouncement error!");
			
			// CUBRID Unique 제약 위반 또는 기타 오류를 잡아줌
		    resultMap.put("resultCode", "-9");
		    resultMap.put("resultMsg", "이의제기를 할 수 없습니다. 이미 신청된 항목일 수 있습니다.");
		}

		return resultMap;
	}
	
}

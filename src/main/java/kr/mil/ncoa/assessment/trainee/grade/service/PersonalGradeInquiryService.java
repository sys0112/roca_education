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
	
}

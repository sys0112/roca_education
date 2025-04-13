package kr.mil.ncoa.assessment.assessment.grade.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import egovframework.rte.fdl.security.userdetails.util.EgovUserDetailsHelper;
import org.springframework.stereotype.Service;

import egovframework.com.cmm.util.EgovHttpRequestHelper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.dao.CommonDao;
import kr.mil.ncoa.common.util.SessionUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service("assessmentStatusSubmitSubjectService")
public class StatusSubmitSubjectService {
	
	@Autowired
	private CommonDao commonDao;
	
	private final String SQLNAMESPACE = "assessment.assessment.grade.statusSubmitSubject.";
	
	// LIST1 가져오기
		public ReturnHashMap selectStatusSubmitSubjectList(ParamMap paramMap) {
			ReturnHashMap resultMap = new ReturnHashMap();
			
			try {
				// 사용자 IP
				paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
				// 사용자 ID
				paramMap.put("inputId", SessionUtil.getUserId());
				paramMap.put("updateId", SessionUtil.getUserId());
				// 수정 URI
				paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());

				
				
			} catch (Exception e) {
				log.info("deleteAnnouncement error!");
			}
			
			List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectStatusSubmitSubjectList", paramMap);

			resultMap.put("resultList", resultList);

			return resultMap;
		}
		

	// LIST2 가져오기
		public ReturnHashMap selectStatusSubmitSubjectList2(ParamMap paramMap) {
			ReturnHashMap resultMap = new ReturnHashMap();
			
			try {
				// 사용자 IP
				paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
				// 사용자 ID
				paramMap.put("inputId", SessionUtil.getUserId());
				paramMap.put("updateId", SessionUtil.getUserId());
				// 수정 URI
				paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());

				
				
			} catch (Exception e) {
				log.info("deleteAnnouncement error!");
			}
			
			List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectStatusSubmitSubjectList2", paramMap);

			resultMap.put("resultList", resultList);

			return resultMap;
		}

}

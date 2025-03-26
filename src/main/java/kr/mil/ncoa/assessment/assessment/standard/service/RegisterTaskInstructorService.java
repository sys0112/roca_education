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
	
	private final String SQLNAMESPACE = "assessment.assessment.standard.";
	
	
	// LIST1 가져오기
	public ReturnHashMap selectRegisterTaskInstructorList(ParamMap paramMap) {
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
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectRegisterTaskInstructorList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// LIST3 리스트 가져오기
	public ReturnHashMap selectRegisterTaskInstructorList2(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectRegisterTaskInstructorList2", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// LIST3 리스트 가져오기
	public ReturnHashMap selectRegisterTaskInstructorList3(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectRegisterTaskInstructorList3", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	
	// 평가과목 저장
		public ReturnHashMap saveCode(List<Map<String, Object>> paramMapList) {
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
				resultCount = commonDao.update(SQLNAMESPACE, "saveCode", paramMap);
				if (resultCount > 0) {
					resultMap.put("resultCode", "0");
					resultMap.put("resultMsg" , "저장 되었습니다.");
				} else {
					resultMap.put("resultCode", "-1");
					resultMap.put("resultMsg" , "저장에 실패하였습니다.");
				}
			} catch (Exception e) {
				log.info("saveCode error!");
			}

			return resultMap;
		}
	

}

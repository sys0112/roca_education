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
@Service("assessmentRegisterSubjectService")
public class RegisterSubjectService {
	@Autowired
	private CommonDao commonDao;
	
	private final String SQLNAMESPACE = "assessment.assessment.standard.";
	
	
	// 공지사항 리스트 가져오기
	public ReturnHashMap selectRegisterSubjectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectRegisterSubjectList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 공지사항 리스트 가져오기
	public ReturnHashMap selectRegisterSubjectList2(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectRegisterSubjectList2", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 업무 삭제
	public ReturnHashMap deleteRegisterSubject(ParamMap paramMap) {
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
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteRegisterSubject", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteAnnouncement error!");
		}

		return resultMap;
	}
	
	//전송
	public ReturnHashMap sendRegisterSubject(ParamMap paramMap) {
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
			resultCount = commonDao.insert(SQLNAMESPACE, "insertRegisterSubject", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "등록 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "등록에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("insertAnnouncement error!");
		}

		return resultMap;
	}
	
	
	

}
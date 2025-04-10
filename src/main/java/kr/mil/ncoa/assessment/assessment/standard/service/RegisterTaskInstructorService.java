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
}

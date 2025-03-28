package kr.mil.ncoa.assessment.assessment.standard.service;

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
@Service("assessmentInstructorMngService")
public class assessmentInstructorMngService {
	
	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "assessment.assessment.standard.assessmentInstructorMng.";

	// 과정별 평가과목 리스트 가져오기
	public ReturnHashMap selectSubjectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSubjectList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 대대별 담당교관 리스트 가져오기
	public ReturnHashMap selectDamdanglList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectDamdanglList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 교육대대 셀렉트 박스 리스트 가져오기
	public ReturnHashMap selectSodaeCdlList(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSodaeCdlList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
}

package kr.mil.ncoa.commissioned.commissioned.school.service;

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
@Service("commissionedSchoolInqueryResultService")
public class SchoolInqueryResultService {
	
	@Autowired
	private CommonDao commonDao;
	
	private final String SQLNAMESPACE = "commissioned.commissioned.school.inqueryResult.";
	
	public ReturnHashMap saveResultMng(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		commonDao.update(SQLNAMESPACE, "saveResultMng", paramMap);
		
		return resultMap;
	}

	// 리스트 조회
	public ReturnHashMap selectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectList", paramMap);
		resultMap.put("resultList", resultList);

		return resultMap;
		
	}

	public ReturnHashMap selectJekbList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectJekbList", paramMap);
		resultMap.put("resultList", resultList);
		
		return resultMap;
	}

	public ReturnHashMap selectState(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectState", paramMap);
		resultMap.put("resultList", resultList);
		
		return resultMap;
	}

	public ReturnHashMap selectWriteOpinionRange(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectWriteOpinionRange", paramMap);
		resultMap.put("resultList", resultList);
		
		return resultMap;
	}
}

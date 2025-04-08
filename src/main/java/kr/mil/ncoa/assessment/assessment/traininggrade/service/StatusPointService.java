package kr.mil.ncoa.assessment.assessment.traininggrade.service;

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
@Service("traininggradeStatusPointService")
public class StatusPointService {
	@Autowired
	private CommonDao commonDao;
	
	private final String SQLNAMESPACE = "assessment.assessment.traininggrade.statusPoint.";
	
	// 공지사항 리스트 가져오기
	public ReturnHashMap selectStatusPointTitle(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectStatusPointTitle", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	public ReturnHashMap selectSb01List(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSb01List", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}	
	
	

}
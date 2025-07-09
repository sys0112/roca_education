package kr.mil.ncoa.commissioned.commissioned.comprehensive.service;

import java.util.ArrayList;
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
@Service("commissionedResultRntcMngService")
public class ResultRntcMngService {
	
	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "commissioned.commissioned.comprehensive.resultRntcMng.";
	
	// 
	public ReturnHashMap selectHakgundanList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectHakgundanList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	public ReturnHashMap selectHakgundanList2() {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectHakgundanList2");

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 대대,학군단별 리스트 가져오기 
	public ReturnHashMap selectSubjectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSubjectList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 대대,학군단별 리스트 가져오기 
	public ReturnHashMap selectGwonyeokDaesangList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectGwonyeokDaesangList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
		
	// 대대,학군단별 리스트 가져오기 
	public ReturnHashMap selectImResultList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectImResultList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
}

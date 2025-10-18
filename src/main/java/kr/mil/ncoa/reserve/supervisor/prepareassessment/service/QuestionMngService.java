package kr.mil.ncoa.reserve.supervisor.prepareassessment.service;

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
@Service("reserveQuestionMngService")
public class QuestionMngService {
	@Autowired
	private CommonDao commonDao;
	
	private final String SQLNAMESPACE = "reserve.supervisor.prepareassessment.questionMng.";

	// 숙소편성 배정처리 리스트1 가져오기  
	public ReturnHashMap selectGwamokList(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectGwamokList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 숙소편성 배정처리 리스트1 가져오기  
	public ReturnHashMap selectList1(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectList1", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 숙소편성 배정처리 리스트1 가져오기  
	public ReturnHashMap selectList2(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectList2", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 숙소편성 배정처리 리스트1 가져오기  
	public ReturnHashMap selectList3(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectList3", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 숙소편성 배정처리 리스트1 가져오기  
	public ReturnHashMap selectMdList2(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectMdList2", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 숙소편성 배정처리 리스트1 가져오기  
	public ReturnHashMap selectMdList3(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectMdList3", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
}

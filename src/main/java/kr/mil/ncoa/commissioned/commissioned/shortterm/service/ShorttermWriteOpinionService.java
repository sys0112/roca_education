package kr.mil.ncoa.commissioned.commissioned.shortterm.service;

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
@Service("commissionedShorttermWriteOpinionService")
public class ShorttermWriteOpinionService {

	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "commissioned.commissioned.shortterm.writeOpinion.";
	// 리스트 조회
	public ReturnHashMap selectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectList", paramMap);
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
	public ReturnHashMap selectWriteOpinionDate(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectWriteOpinionDate", paramMap);
		resultMap.put("resultList", resultList);
		return resultMap;
	}
	public ReturnHashMap selectDeleteItem(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectDeleteItem", paramMap);
		resultMap.put("resultList", resultList);
		return resultMap;
	}
	
	public ReturnHashMap batchApply(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();
		commonDao.update(SQLNAMESPACE, "batchApply", paramMapList);
		return resultMap;
	}
}

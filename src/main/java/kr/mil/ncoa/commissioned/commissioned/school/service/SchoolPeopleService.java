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
@Service("commissionedSchoolPeopleService")
public class SchoolPeopleService {
	
	@Autowired
	private CommonDao commonDao;
	
	private final String SQLNAMESPACE = "commissioned.commissioned.school.people.";
	// 리스트 조회
	public ReturnHashMap selectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectList", paramMap);

		resultMap.put("resultList", resultList);
	
		return resultMap;	
	}
	public ReturnHashMap selectSangtae(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSangtae", paramMap);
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
	public ReturnHashMap selectDeleteJejuleItem(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectDeleteJejuleItem", paramMap);
		resultMap.put("resultList", resultList);
		return resultMap;
	}
	public ReturnHashMap selectBatchApplyWriteOpinion(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectBatchApplyWriteOpinion", paramMap);
		resultMap.put("resultList", resultList);
		return resultMap;
	}
	public ReturnHashMap selectUpdateJejule(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectUpdateJejule", paramMap);
		resultMap.put("resultList", resultList);
		return resultMap;
	}
	
	public ReturnHashMap batchApply(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		commonDao.update(SQLNAMESPACE, "batchApply", paramMap);
		return resultMap;
	}
}

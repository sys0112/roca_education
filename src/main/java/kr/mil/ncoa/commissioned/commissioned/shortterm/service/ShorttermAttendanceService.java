package kr.mil.ncoa.commissioned.commissioned.shortterm.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.com.cmm.util.EgovHttpRequestHelper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.dao.CommonDao;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service("commissionedShorttermAttendanceService")
public class ShorttermAttendanceService {
	
	@Autowired
	private CommonDao commonDao;
	
	private final String SQLNAMESPACE = "commissioned.commissioned.shortterm.attendance.";
	
	// 리스트 조회
	public ReturnHashMap selectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectList", paramMap);
		resultMap.put("resultList", resultList);
	
		return resultMap;	
	}

	// 저장
	public ReturnHashMap saveResultMng(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		commonDao.update(SQLNAMESPACE, "saveResultMng", paramMapList);
		
		return resultMap;
	}

	// 중복 체크
	public ReturnHashMap checkDuplicate(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSaveResultMng", paramMap);
		resultMap.put("resultList", resultList);
		
		return resultMap;
	}

	// 배치 저장
	public ReturnHashMap batchApply(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();
		commonDao.update(SQLNAMESPACE, "batchApply", paramMapList);
		
		return resultMap;
	}

	// 통지번호 배정
	public ReturnHashMap assignNoticeNumber(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectAssignNoticeNumber", paramMapList);
		resultMap.put("resultList", resultList);
		
		return resultMap;
	}
}

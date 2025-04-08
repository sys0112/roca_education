package kr.mil.ncoa.commissioned.commissioned.comprehensive.service;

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
@Service("commissionedPlanMngService")
public class PlanMngService {
	
	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "commissioned.commissioned.comprehensive.planMng.";
	
	// 임관종합평가 계획 리스트 가져오기
	public ReturnHashMap selectIpChasuList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectIpChasuList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 첨부파일 리스트 가져오기
	public ReturnHashMap selectFileList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectFileList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 차수별 임관종합평가 리스트 가져오기
	public ReturnHashMap selectIpIljeongList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectIpIljeongList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

}

package kr.mil.ncoa.reserve.supervisor.assessment.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.dao.CommonDao;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service("reserveSumMngService")
public class SumMngService {
	
	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "reserve.supervisor.assessment.sumMng.";
	
	// 편성반 셀렉트 박스 리스트 가져오기  
	public ReturnHashMap selectPsBanList(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectPsBanList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	public ReturnHashMap selectHunryeonList(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectHunryeonList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 과정별 평가과목 리스트 가져오기
	public ReturnHashMap selectJeomsulList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectJeomsulList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

}

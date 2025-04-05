package kr.mil.ncoa.commissioned.commissioned.department.service;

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
@Service("commissionedResultMngService")
public class ResultMngService {
	
	@Autowired
	private CommonDao commonDao;
	
	private final String SQLNAMESPACE = "commissioned.commissioned.department.resultMng.";
	
	// 병과병 인원 리스트 가져오기
	public ReturnHashMap selectByeonggwaList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectByeonggwaList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
		
	}
	
	// 병과분류 리스트 가져오기
	public ReturnHashMap selectByeonggwaSincheongList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectByeonggwaSincheongList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
		
	}

}

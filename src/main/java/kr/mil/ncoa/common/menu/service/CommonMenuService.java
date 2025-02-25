package kr.mil.ncoa.common.menu.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.dao.CommonDao;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

@Service("CommonMenuService")
public class CommonMenuService {

	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "common.menu.";

	// 사용가능 Top Menu 가져오기
	public ReturnHashMap selectMenuTop(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectMenuTop", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// Left Menu 가져오기
	public ReturnHashMap selectMenuLeft(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectMenuLeft", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

}

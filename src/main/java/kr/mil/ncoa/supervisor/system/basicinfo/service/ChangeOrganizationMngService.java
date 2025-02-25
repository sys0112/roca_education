package kr.mil.ncoa.supervisor.system.basicinfo.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.dao.CommonDao;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

@Service("supervisorChangeOrganizationMngService")
public class ChangeOrganizationMngService {

	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "supervisor.system.basicinfo.changeOrganizationMng.";

	// 부서 리스트 가져오기
	public ReturnHashMap selectBuseoList(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectBuseoList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 부서 하위리스트 가져오기
	public ReturnHashMap selectBuseoDetailList(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectBuseoDetailList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 부서 변경이력 가져오기
	public ReturnHashMap selectChangeBuseoList(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectChangeBuseoList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
}

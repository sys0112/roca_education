package kr.mil.ncoa.supervisor.system.log.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.dao.CommonDao;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

@Service("supervisorPrintLogService")
public class PrintLogService {

	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "supervisor.system.log.printLog.";

	// 로그인 이력 리스트 가져오기
	public ReturnHashMap selectPrintLogList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectPrintLogList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
}

package kr.mil.ncoa.supervisor.system.log.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.dao.CommonDao;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

@Service("supervisorChangeUserAuthLogService")
public class ChangeUserAuthLogService {

	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "supervisor.system.log.changeUserAuthLog.";

	// 사용자권한변경 이력 리스트 가져오기
	public ReturnHashMap selectChangeUserAuthLogList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectChangeUserAuthLogList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 사용자 프로그램 리스트 가져오기
	public ReturnHashMap selectUserProgramList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectUserProgramList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
}

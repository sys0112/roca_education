package kr.mil.ncoa.supervisor.system.menu.service;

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
@Service("supervisorProgramMngService")
public class ProgramMngService {

	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "supervisor.system.menu.programMng.";

	// 프로그램 리스트 가져오기
	public ReturnHashMap selectProgramList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectProgramList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 상세업무 리스트 가져오기
	public ReturnHashMap selectEopmuGbList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectEopmuGbList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 역할 리스트 가져오기
	public ReturnHashMap selectRoleList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectRoleList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 프로그램ID 체크
	public ReturnHashMap checkProgram(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;
		
		try {
			if ("1".equals(paramMap.get("menuLevel").toString())) {
				// 프로그램ID 상위(0레벨) 메뉴 개수 확인
				resultCount = commonDao.selectOne(SQLNAMESPACE, "selectProgramLevel0", paramMap);			
				if (resultCount == 0) {
					resultMap.put("resultCode"  , "-10");
					resultMap.put("resultMsg"   , "상위(0레벨) 메뉴를 먼저 등록해 주십시오.");
					return resultMap;
				}
			}

			if ("2".equals(paramMap.get("menuLevel").toString())) {
				// 프로그램ID 상위(1레벨) 메뉴 개수 확인
				resultCount = commonDao.selectOne(SQLNAMESPACE, "selectProgramLevel1", paramMap);			
				if (resultCount == 0) {
					resultMap.put("resultCode"  , "-20");
					resultMap.put("resultMsg"   , "상위(1레벨) 메뉴를 먼저 등록해 주십시오.");
					return resultMap;
				}
			}

			// 프로그램ID 중복 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "dupCheck", paramMap);			
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "중복된 자료 입니다.");
			} else {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "정상");
			}
		} catch (Exception e) {
			log.info("checkProgram error!");
		}

		return resultMap;
	}

	// 프로그램 삭제
	public ReturnHashMap deleteProgram(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;
		
		try {
			// 사용자 IP
			paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
			// 사용자 ID
			paramMap.put("inputId", SessionUtil.getUserId());
			paramMap.put("updateId", SessionUtil.getUserId());
			// 수정 URI
			paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());
			
			// 삭제 처리
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteProgram", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteProgram error!");
		}

		return resultMap;
	}

	// 프로그램 저장
	public ReturnHashMap saveProgram(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;

		try {
			for (int i = 0; i < paramMapList.size(); i++) {
				// 사용자 IP
				paramMapList.get(i).put("updateIp", EgovHttpRequestHelper.getRequestIp());
				// 사용자 ID
				paramMapList.get(i).put("inputId", SessionUtil.getUserId());
				paramMapList.get(i).put("updateId", SessionUtil.getUserId());
				// 수정 URI
				paramMapList.get(i).put("updatePg", EgovHttpRequestHelper.getRequestURI());
			}
			
			// 저장 처리
			Map<String, Object> paramMap = new HashMap<String, Object>();
			paramMap.put("dataList", paramMapList);
			resultCount = commonDao.update(SQLNAMESPACE, "saveProgram", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveProgram error!");
		}

		return resultMap;
	}
}

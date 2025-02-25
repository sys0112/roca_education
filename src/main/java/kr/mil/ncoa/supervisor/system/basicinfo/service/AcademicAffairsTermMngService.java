package kr.mil.ncoa.supervisor.system.basicinfo.service;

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
@Service("supervisorAcademicAffairsTermMngService")
public class AcademicAffairsTermMngService {

	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "supervisor.system.basicinfo.academicAffairsTermMng.";

	// 학사력 기간 리스트 가져오기
	public ReturnHashMap selectAffairsTermList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectAffairsTermList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 학사력 유형 리스트 가져오기
	public ReturnHashMap selectHaksaryeokYuhyeongList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectHaksaryeokYuhyeongList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 학사력 유형 개수 가져오기
	public ReturnHashMap selectHaksaryeokCnt(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int count = commonDao.selectOne(SQLNAMESPACE, "selectHaksaryeokCnt", paramMap);
		if (count == 0) {
			resultMap.put("resultCode"  , "-1");
			resultMap.put("resultMsg"   , "학사력 유형이 없습니다. \n학사력 관리에서 추가 후 이용해 주십시오.");
			return resultMap;
		}

		resultMap.put("resultCode", "0");
		resultMap.put("resultMsg" , "정상");

		return resultMap;
	}

	// 학사력기간 삭제
	public ReturnHashMap deleteAffairsTerm(ParamMap paramMap) {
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
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteAffairsTerm", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteAffairsCode error!");
		}

		return resultMap;
	}

	// 학사력코드 저장
	public ReturnHashMap saveAffairsTerm(List<Map<String, Object>> paramMapList) {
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
			resultCount = commonDao.update(SQLNAMESPACE, "saveAffairsTerm", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveAffairsCode error!");
		}

		return resultMap;
	}
}

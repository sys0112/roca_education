package kr.mil.ncoa.assessment.assessment.standard.service;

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
@Service("assessmentTraineeMngService")
public class TraineeMngService {
	
	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "assessment.assessment.standard.traineeMng.";
	
	// 학군단 셀렉트 박스 리스트 가져오기
	public ReturnHashMap selectHakgundanList(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectHakgundanList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 과목별 교육생 리스트 가져오기
	public ReturnHashMap selectSubjectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSubjectList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 과목별 교육생 리스트 가져오기
	public ReturnHashMap selectSugangList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSugangList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 과목별 교육생 리스트 생성
	public ReturnHashMap sendSugang(List<Map<String, Object>> paramMapList) {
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
			resultCount = commonDao.insert(SQLNAMESPACE, "sendSugang", paramMap);
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteSugang", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "일괄생성이 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "일괄생성에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveRegisterTask error!");
		}

		return resultMap;
	}
}

package kr.mil.ncoa.assessment.cadet.traininggrade.service;

import java.util.ArrayList;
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
@Service("assessmentPointMngService")
public class PointMngService {
	
	@Autowired
	private CommonDao commonDao;
	
	private final String SQLNAMESPACE = "assessment.cadet.traininggrade.pointMng.";
	
	// 공지사항 리스트 가져오기
	public ReturnHashMap selectSubjectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSubjectList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	public ReturnHashMap pointMngOpen(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;

		try {
				//Map<String, Object> tempToAdd = new HashMap<>();
				//List<String> keysToRemove = new ArrayList<>();
				Map<String, Object> toAdd = new HashMap<>();
				for (Map.Entry<String, Object> entry : paramMap.entrySet()) {
					String key = entry.getKey();
					if (key.startsWith("param[")) {
						String newKey = key.substring(6, key.length() - 1); // "param[s_year]" → "s_year"
						toAdd.put(newKey, entry.getValue());
					}
				}
				
				paramMap.putAll(toAdd);
				// 사용자 IP
				paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
				// 사용자 ID
				paramMap.put("inputId", SessionUtil.getUserId());
				paramMap.put("updateId", SessionUtil.getUserId());
				// 수정 URI
				paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());
				
				System.out.println(paramMap);
			resultCount = commonDao.insert(SQLNAMESPACE, "pointMngOpen", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "1");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.error("saveScoringMng error!", e); // 예외 내용을 포함한 로그 출력
		}

		return resultMap;
	}	

}

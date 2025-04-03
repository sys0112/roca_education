package kr.mil.ncoa.commissioned.commissioned.completion.service;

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
@Service("commissionedProcessingService")
public class ProcessingService {
	
	@Autowired
	private CommonDao commonDao;
	
	private final String SQLNAMESPACE = "commissioned.commissioned.completion.processing.";
	
	// 평가과목 리스트 가져오기 checkSuryo
	public ReturnHashMap selectSuryoList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSuryoList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
		
	}
	
	//  수료처리 전 체크 
	public ReturnHashMap checkSuryo(ParamMap paramMap) {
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
			
			// 이관된 자료가 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkByeondongCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "이미 임관결과가 반영되었습니다.");
				return resultMap;
			}
			
			// 작성된 병과신청 내역이 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkNotByeondongCount", paramMap);
			
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "임관결과가 반영되지 않은 후보생이 있습니다.");
				return resultMap;
			} else {
				resultMap.put("resultCode", "1");
				resultMap.put("resultMsg" , paramMap.get("s_year") + "년도"  + paramMap.get("gwajeongGbNm") + " 과정 수료결과를 반영하시겠습니까?");
				return resultMap;
			}
			
		} catch (Exception e) {
			log.info("checkSuryo error!" + e);
		}

		return resultMap;
	}
	
	//  수료처리
	public ReturnHashMap saveSuryo(ParamMap paramMap) {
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
			
			// 부서코드
			List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectBuseoCd", paramMap);
			paramMap.put("buseoCd", resultList.get(0).get("buseoCd"));
			String sDate = paramMap.getAsString("s_date").replaceAll("-", "");
			paramMap.put("s_date", sDate);
			// 학적 변동 반영
			resultCount = commonDao.insert(SQLNAMESPACE, "insertByeondong", paramMap);
			// 학적부 반영
			resultCount = commonDao.update(SQLNAMESPACE, "updateByeondong", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "수료처리가 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "수료처리에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveSuryo error!");
		}

		return resultMap;
	}
}

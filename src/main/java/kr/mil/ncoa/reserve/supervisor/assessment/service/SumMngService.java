package kr.mil.ncoa.reserve.supervisor.assessment.service;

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
@Service("reserveSumMngService")
public class SumMngService {
	
	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "reserve.supervisor.assessment.sumMng.";
	
	// 편성반 셀렉트 박스 리스트 가져오기  
	public ReturnHashMap selectPsBanList(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectPsBanList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	public ReturnHashMap selectHunryeonList(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectHunryeonList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	//  임관성적반영 전 체크 
	public ReturnHashMap selectBaejeom(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultBaejeom = 0;
		
		resultBaejeom = commonDao.selectOne(SQLNAMESPACE, "selectBaejeom", paramMap);
		
		return resultMap;
	}
	
	// 과정별 평가과목 리스트 가져오기 
	public ReturnHashMap selectJeomsulList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		int resultBaejeom = 0;
		
		resultBaejeom = commonDao.selectOne(SQLNAMESPACE, "selectBaejeom", paramMap);
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectJeomsulList", paramMap);
		resultMap.put("BAEJEOM", resultBaejeom);
		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 평가과목 저장
	public ReturnHashMap saveSumMng(List<Map<String, Object>> paramMapList) {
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
			resultCount = commonDao.update(SQLNAMESPACE, "saveSumMng", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveSumMng error!");
		}

		return resultMap;
	}
	
	//  대상자 생성 전 체크 
	public ReturnHashMap checkSeongjeok(ParamMap paramMap) {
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
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkSeongjeokCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "이미 성적집계된 내역이 있습니다.\n삭제 후 재집계하시겠습니까?");
				return resultMap;
			} else {
				resultMap.put("resultCode", "1");
				resultMap.put("resultMsg" , "최종 교육성적을 집계하시겠습니까?");
				return resultMap;
			}
			
		} catch (Exception e) {
			log.info("checkSeongjeok error!");
		}

		return resultMap;
	}
	
	//  성적집계 
	public ReturnHashMap totSeongjeok(ParamMap paramMap) {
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
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteSeongjeok", paramMap);
			// 복사 처리
			resultCount = commonDao.update(SQLNAMESPACE, "totSeongjeok", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "과목성적 집계가 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "과목성적집계를 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("totSeongjeok error!");
		}

		return resultMap;
	}
}

package kr.mil.ncoa.reserve.supervisor.support.service;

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
@Service("reserveChargeService")
public class ChargeService {
	
	@Autowired
	private CommonDao commonDao;
	
	private final String SQLNAMESPACE = "reserve.supervisor.support.charge.";
	
	
	// 편성반 셀렉트 박스 리스트 가져오기  
	public ReturnHashMap selectChargeList(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectChargeList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
		
	// 편성반 셀렉트 박스 리스트 가져오기  
	public ReturnHashMap selectPsBanList(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectPsBanList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 건물코드 셀렉트 박스 리스트 가져오기  
	public ReturnHashMap selectSGeonmulCdList(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSGeonmulCdList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 은행 및 계좌 리스트 가져오기  
	public ReturnHashMap getAccountInfo(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "getAccountInfo", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	//관리비 계좌변경
    public ReturnHashMap saveGwanri(List<Map<String, Object>> paramMapList) {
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
			
			//int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "sinsangCntCheck", paramMap);

			// check 값 추가 (cnt > 0 이면 1, 아니면 0)
			//paramMap.put("check", cnt > 0 ? 1 : 0);

			
			System.out.println("qwqw paramMap4: " + paramMap);
			
			resultCount = commonDao.update(SQLNAMESPACE, "saveGwanri", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveRegisterTask error!");
		}

		return resultMap;
	}

}

package kr.mil.ncoa.support.support.manual.service;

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
@Service("supportApplyBorrowManualService")
public class ApplyBorrowManualService {

	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "support.support.manual.applyBorrowManual.";

	// 교범 대여현황 리스트 가져오기
	public ReturnHashMap selectBorrowList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectBorrowList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 교범대여신청서 삭제
	public ReturnHashMap deleteBorrow(ParamMap paramMap) {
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
			
			// 대여상태 확인
			String result = commonDao.selectOne(SQLNAMESPACE, "checkStatus", paramMap);
			if (!result.equals("01")) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "결재가 진행중인 문서이므로 삭제할 수 없습니다.");
				return resultMap;
			}

			// 삭제 처리
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteBorrow", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteBorrow error!");
		}

		return resultMap;
	}

	// 대여 정보 가져오기(popup)
	public ReturnHashMap selectBorrowInfo(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		EgovMap result = commonDao.selectOne(SQLNAMESPACE, "selectBorrowInfo", paramMap);

		resultMap.put("resultDetail", result);

		return resultMap;
	}
	
	// 교범 정보 가져오기(popup)
	public ReturnHashMap selectManualInfo(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		EgovMap result = commonDao.selectOne(SQLNAMESPACE, "selectManualInfo", paramMap);

		resultMap.put("resultDetail", result);

		return resultMap;
	}
	
	// 연체 정보 리스트 가져오기(popup)
	public ReturnHashMap selectLateInfoList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectLateInfoList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 교범대여 제한 체크
	public ReturnHashMap checkLimit(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;
		
		try {
			// 교범대여 제한자인지 체크
			EgovMap result = commonDao.selectOne(SQLNAMESPACE, "checkLimit", paramMap);			
			if (Integer.parseInt(result.get("cnt").toString()) > 0) {
				// 제한코드명 확인
				String name = commonDao.selectOne(SQLNAMESPACE, "selectLimitName", result);
				resultMap.put("resultCode"  , "-1");
				resultMap.put("resultMsg"   , "누적연체로 인하여 [" + name + "] 상태입니다.");
				return resultMap;
			}
			
			// 교범대여 연체내역 개수 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkLateCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode"  , "-1");
				resultMap.put("resultMsg"   , "연체내역이 있으므로 대여신청할 수 없습니다.");
				return resultMap;
			} else {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "정상");
			}
		} catch (Exception e) {
			log.info("checkLimit error!");
		}

		return resultMap;
	}
	
	
	// 교범 대여 신청서 저장
	public ReturnHashMap saveBorrow(List<Map<String, Object>> paramMapList) {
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
				
				// 교범 중복신청 체크
				resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount", paramMapList.get(i));
				if (resultCount > 0) {
					resultMap.put("resultCode", "-1");
					resultMap.put("resultMsg" , "이미 신청한 교범입니다. 기존 신청내역을 확인하십시오.");
					return resultMap;
				}
			}
			
			// 저장 처리
			Map<String, Object> paramMap = new HashMap<String, Object>();
			paramMap.put("dataList", paramMapList);
			resultCount = commonDao.update(SQLNAMESPACE, "saveBorrow", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveBorrow error!");
		}

		return resultMap;
	}
}

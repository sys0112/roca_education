package kr.mil.ncoa.education.support.manual.service;
 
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
@Service("educationApproveBorrowManualService")
public class ApproveBorrowManualService {

	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "education.support.manual.approveBorrowManual.";

	// 교범 대여신청현황 리스트 가져오기
	public ReturnHashMap selectApplyBorrowList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectApplyBorrowList", paramMap);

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

	// 승인/반려 일괄처리
	public ReturnHashMap saveBatch(List<Map<String, Object>> paramMapList) {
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
			resultCount = commonDao.update(SQLNAMESPACE, "saveBatch", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "처리 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "처리에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveBatch error!");
		}

		return resultMap;
	}
}

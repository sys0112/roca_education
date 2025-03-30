package kr.mil.ncoa.reserve.supervisor.academic.service;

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
@Service("reserveOrderMngService")
public class OrderMngService {

	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "reserve.supervisor.academic.orderMng.";

	// 교육과정별 기수 리스트 가져오기
	public ReturnHashMap selectOrderList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectOrderList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 교육과정별 기수 삭제전 체크사항
	public ReturnHashMap checkBeforeDelete(ParamMap paramMap) {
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
			
			// 수기성적내역 존해 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount1", paramMap);			
			if (resultCount > 0) {
				resultMap.put("resultCode"  , "-1");
				resultMap.put("resultMsg"   , "이미 입력된 수기성적내역이 존재합니다.");
				return resultMap;
			}
			
			// 학습활동평가 존해 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount2", paramMap);			
			if (resultCount > 0) {
				resultMap.put("resultCode"  , "-1");
				resultMap.put("resultMsg"   , "이미 입력된 학습활동평가 내역이 존재합니다.");
				return resultMap;
			}
			
			// 종합평가 응시 내역 존해 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount3", paramMap);			
			if (resultCount > 0) {
				resultMap.put("resultCode"  , "-1");
				resultMap.put("resultMsg"   , "종합평가 응시 내역이 존재합니다.");
				return resultMap;
			}
			
			// 입교처리된 교육생 존해 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount4", paramMap);			
			if (resultCount > 0) {
				resultMap.put("resultCode"  , "-1");
				resultMap.put("resultMsg"   , "입교처리된 교육생이 존재하므로 삭제할 수 없습니다.");
				return resultMap;
			}
			
			// 기수별 교육생 등록 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount5", paramMap);			
			if (resultCount > 0) {
				resultMap.put("resultCode"  , "-10");
				resultMap.put("resultMsg"   , "기수별 교육생이 등록되어있습니다.\n그래도 삭제하시겠습니까?(교육생 정보도 함께 삭제됩니다.)");
				return resultMap;
			}
		} catch (Exception e) {
			log.info("checkBeforeDelte error!");
		}

		resultMap.put("resultCode"  , "0");
		resultMap.put("resultMsg"   , "정상");
		return resultMap;
	}
	
	// 교육과정별 기수 삭제
	public ReturnHashMap deleteOrder(ParamMap paramMap) {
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
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteOrder", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteOrder error!");
		}

		return resultMap;
	}

	// 교육과정별 기수 저장
	public ReturnHashMap saveOrder(List<Map<String, Object>> paramMapList) {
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
			resultCount = commonDao.update(SQLNAMESPACE, "saveOrder", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveBusiness error!");
		}

		return resultMap;
	}
}

package kr.mil.ncoa.commissioned.commissioned.comprehensive.service;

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
@Service("commissionedSubjectMngService")
public class SubjectMngService {
	
	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "commissioned.commissioned.comprehensive.subjectMng.";
	
	// 학군단 셀렉트 박스 리스트 가져오기
	public ReturnHashMap selectIpChasuList(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectIpChasuList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 평가과목 리스트 가져오기
	public ReturnHashMap selectIpGwamokList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectIpGwamokList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 평가과목 저장
	public ReturnHashMap saveSubjectMng(List<Map<String, Object>> paramMapList) {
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
				// 사용자 IP
				paramMapList.get(i).put("inputIp", EgovHttpRequestHelper.getRequestIp());
			}
			
			// 저장 처리
			Map<String, Object> paramMap = new HashMap<String, Object>();
			paramMap.put("dataList", paramMapList);
			resultCount = commonDao.update(SQLNAMESPACE, "saveSubjectMng", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveSubjectMng error!");
		}

		return resultMap;
	}
	
	//  평가과목 삭제 전 체크 
	public ReturnHashMap checkSubjectMng(ParamMap paramMap) {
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
			
			// 임평차수 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkIpChasuCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" ,"[삭제불가] 해당 임평차수는 이미 확정되었습니다.");
				return resultMap;
			}
			
			// 해당과목 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkIpGwamokRstCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" ,"[삭제불가] 이미 해당과목에 결과가 입력되어있습니다.");
				return resultMap;
			}
			
			// 임평대상자가 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkIpDaesangCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" ,"[삭제불가] 이미 해당과목에 임평대상자가 생성되어있습니다.");
				return resultMap;
			}
			
			// 과제 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkIpGwajeCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" ,"과제를 먼저 삭제한 후 처리하세요.");
				return resultMap;
			} else {
				resultMap.put("resultCode", "1");
				resultMap.put("resultMsg" ,"평가과목 ["  + paramMap.get("pgHangmokNm") + "] 을(를) 삭제하시겠습니까?");
				return resultMap;
			}
			
		} catch (Exception e) {
			log.info("checkSubjectMng error!");
		}

		return resultMap;
	}
	
	// 평가과목 삭제
	public ReturnHashMap deleteSubjectMng(ParamMap paramMap) {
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
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteSubjectMng", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제가 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteSubjectMng error!");
		}

		return resultMap;
	}
}

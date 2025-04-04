package kr.mil.ncoa.cadet.personal.information.service;
 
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
@Service("cadetBasicinfoMngService")
public class BasicinfoMngService {

	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "cadet.personal.information.basicinfoMng.";

	// 후보생 리스트 가져오기
	public ReturnHashMap selectCadetList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectCadetList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 후보생 삭제
	public ReturnHashMap deleteCadet(ParamMap paramMap) {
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
			
			// 훈련대상자 생성 체크
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount1", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "훈련대상자로 생성된 학생은 삭제 할 수 없습니다.");
				return resultMap;
			}

			// 수강정보 생성 체크
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount2", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "수강정보가 생성된 학생은 삭제 할 수 없습니다.");
				return resultMap;
			}

			// 성적정보 생성 체크
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount3", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , ".");
				return resultMap;
			}
			
			// 삭제 처리
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteCadet", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteCadet error!");
		}

		return resultMap;
	}

	// 후보생 저장
	public ReturnHashMap saveCadet(List<Map<String, Object>> paramMapList) {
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
				
				// 신규(C)인 경우
				if ("C".equals(paramMapList.get(i).get("stat"))) {
					// 신규 학번 가져오기
					paramMapList.get(i).put("newHakbeon", commonDao.selectOne(SQLNAMESPACE, "selectNewHakbeon", paramMapList.get(i)));
					
					// 신규 후보생번호 가져오기
					if ("111".equals(paramMapList.get(i).get("gwajeongGb"))) {
						// 학군사관
						paramMapList.get(i).put("newSagwanNo", commonDao.selectOne(SQLNAMESPACE, "selectNewSagwanNo111", paramMapList.get(i)));
					} else {
						// 학군사관 이외
						paramMapList.get(i).put("newSagwanNo", commonDao.selectOne(SQLNAMESPACE, "selectNewSagwanNo", paramMapList.get(i)));
					}
					
					// 주민번호 중복 체크
					resultCount = commonDao.selectOne(SQLNAMESPACE, "checkJuminNo", paramMapList.get(i));
					if (resultCount > 0) {
						resultMap.put("resultCode", "-1");
						resultMap.put("resultMsg" , "동일 주민번호가 등록되어있습니다.[" + paramMapList.get(i).get("juminNo") + "]");
						return resultMap;
					}
					
					// 후보생 입력
					resultCount = commonDao.insert(SQLNAMESPACE, "insertCadet", paramMapList.get(i));
					if (resultCount < 1) {
						resultMap.put("resultCode", "-1");
						resultMap.put("resultMsg" , "저장에 실패하였습니다");
						return resultMap;
					}
				} else {	// 수정인 경우
					if (!paramMapList.get(i).get("sagwanNo").equals(paramMapList.get(i).get("sagwanNoOrg"))) {
						// 후보생번호 변경된 경우 후보생번호 존재 체크
						resultCount = commonDao.selectOne(SQLNAMESPACE, "checkExist", paramMapList.get(i));
						if (resultCount > 0) {
							resultMap.put("resultCode", "-1");
							resultMap.put("resultMsg" , "이미 존재하는 후보생번호입니다.[" + paramMapList.get(i).get("sagwanNo") + "]");
							return resultMap;
						}
					}
					
					// 후보생 수정
					resultCount = commonDao.update(SQLNAMESPACE, "updateCadet", paramMapList.get(i));
					if (resultCount < 1) {
						resultMap.put("resultCode", "-1");
						resultMap.put("resultMsg" , "저장에 실패하였습니다");
						return resultMap;
					}
				}
			}
		} catch (Exception e) {
			log.info("saveCadet error!");
		}

		resultMap.put("resultCode", "0");
		resultMap.put("resultMsg" , "저장 되었습니다");
		
		return resultMap;
	}
}

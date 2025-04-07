package kr.mil.ncoa.education.education.training.service;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.poi.openxml4j.opc.OPCPackage;
import org.apache.poi.xssf.usermodel.XSSFRow;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import egovframework.com.cmm.util.EgovHttpRequestHelper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.dao.CommonDao;
import kr.mil.ncoa.common.util.SessionUtil;
import kr.mil.ncoa.common.util.StringUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service("educationRegisterEnlistTrainingService")
public class RegisterEnlistTrainingService {

	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "education.education.training.registerEnlistTraining.";

	// 후보생별 훈련일정 리스트 가져오기
	public ReturnHashMap selectTrainingList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectTrainingList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 훈련일정별 인원 집계 리스트 가져오기
	public ReturnHashMap selectTotalList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectTotalList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 훈련대상자 입력기간 여부 가져오기
	public ReturnHashMap selectAllowInput(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		EgovMap result = commonDao.selectOne(SQLNAMESPACE, "selectAllowInput", paramMap);

		resultMap.put("resultDetail", result);

		return resultMap;
	}
	
	// 대상자 삭제
	public ReturnHashMap deletePerson(List<Map<String, Object>> paramMapList) {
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
				
				// 입교 처리된 대상자인지 체크
				resultCount = commonDao.selectOne(SQLNAMESPACE, "checkEnter", paramMapList.get(i));
				if (resultCount > 0) {
					resultMap.put("resultCode", "-1");
					resultMap.put("resultMsg" , "[" + paramMapList.get(i).get("kname") + "] 이미 입교처리된 후보생이므로 삭제하실 수 없습니다.");
					return resultMap;
				}
			}
			
			// 삭제 처리
			Map<String, Object> paramMap = new HashMap<String, Object>();
			paramMap.put("dataList", paramMapList);
			resultCount = commonDao.update(SQLNAMESPACE, "deletePerson", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deletePerson error!");
		}

		return resultMap;
	}

	// 대상자 저장
	public ReturnHashMap savePerson(List<Map<String, Object>> paramMapList) {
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
			resultCount = commonDao.update(SQLNAMESPACE, "savePerson", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("savePerson error!");
		}

		return resultMap;
	}
	
}

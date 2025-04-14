package kr.mil.ncoa.common.service;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import egovframework.com.cmm.service.EgovFileMngUtil;
import egovframework.com.cmm.util.EgovHttpRequestHelper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.dao.CommonDao;
import kr.mil.ncoa.common.util.SessionUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service("CommonService")
public class CommonService {

	@Autowired
	private CommonDao commonDao;
	
	@Resource(name = "EgovFileMngUtil")
	private EgovFileMngUtil fileUtil;

	private final String SQLNAMESPACE = "common.";

	// 공통코드 리스트 가져오기
	public ReturnHashMap selectCommonCodeList(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectCommonCodeList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 대대 리스트 가져오기
	public ReturnHashMap selectNdaeCodeList(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectNdaeCodeList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 사용자 리스트 가져오기
	public ReturnHashMap selectUserList(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectUserList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 교육장비/교보재 리스트 가져오기
	public ReturnHashMap selectEducationalEquipmentList(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectEducationalEquipmentList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 훈련별 개설과목 리스트 가져오기
	public ReturnHashMap selectTrainingSubjectList(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectTrainingSubjectList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 교범 리스트 가져오기
	public ReturnHashMap selectManualList(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectManualList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 후보생 리스트 가져오기
	public ReturnHashMap selectCadetList(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectCadetList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 학군단 리스트 가져오기
	public ReturnHashMap selectRntcList(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectRntcList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 분리학군단 리스트 가져오기
	public ReturnHashMap selectRntcSubList(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectRntcSubList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 현재 훈련정보 가져오기
	public ReturnHashMap selectTrainingSchedule(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		EgovMap result = commonDao.selectOne(SQLNAMESPACE, "selectTrainingSchedule", paramMap);

		resultMap.put("result", result);

		return resultMap;
	}

	// 학군단 현재 훈련정보 가져오기
	public ReturnHashMap selectTrainingScheduleRntc(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		EgovMap result = commonDao.selectOne(SQLNAMESPACE, "selectTrainingScheduleRntc", paramMap);

		resultMap.put("result", result);

		return resultMap;
	}

	// 대대 리스트 가져오기
	public ReturnHashMap selectDaedaeList(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectDaedaeList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 중대 리스트 가져오기
	public ReturnHashMap selectJungdaeList(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectJungdaeList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 대대 리스트 가져오기(대대 검색 팝업창)(소대 선택용)
	public ReturnHashMap selectSodaeList(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSodaeList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 엑셀 내려받기 용도 저장 
	public ReturnHashMap saveExcelPurpose(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;

		try {
			// 사용자 IP
			paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
			// 사용자 ID
			paramMap.put("inputId", SessionUtil.getUserId());
			paramMap.put("updateId", SessionUtil.getUserId());
			// 수정 URI
			paramMap.put("updatePg", paramMap.get("menuPath").toString());

			resultCount = commonDao.insert(SQLNAMESPACE, "saveExcelPurpose", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "엑셀 사용용도 저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveExcelPurpose error!");
		}
			
		return resultMap;
	}
	
	// 메뉴 접속로그 저장
	public ReturnHashMap insertLogMenu(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;

		try {
			// 사용자 IP
			paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
			// 사용자 ID
			paramMap.put("inputId", SessionUtil.getUserId());
			paramMap.put("updateId", SessionUtil.getUserId());
			// 수정 URI
			paramMap.put("updatePg", paramMap.get("menuPath").toString());

			resultCount = commonDao.insert(SQLNAMESPACE, "insertLogMenu", paramMap);
		} catch (Exception e) {
			log.info("insertLogMenu error!");
		}
			
		return resultMap;
	}

	// 파일 업로드
	public ReturnHashMap uploadFile(MultipartFile file, String subPath, String fileId) {
		ReturnHashMap resultMap = new ReturnHashMap();
	
		try {
			resultMap = fileUtil.uploadFile(file, subPath, fileId);
		} catch (Exception e) {
			log.info("uploadFile error!");
		}
				
		return resultMap;
	}
}

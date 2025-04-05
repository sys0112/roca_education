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
@Service("educationEnrollCourseService")
public class EnrollCourseService {

	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "education.education.training.enrollCourse.";

	// 훈련일정 리스트 가져오기
	public ReturnHashMap selectTrainingList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectTrainingList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 훈련대상자 리스트 가져오기
	public ReturnHashMap selectPersonList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectPersonList", paramMap);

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
				resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount", paramMapList.get(i));
				if (resultCount > 0) {
					resultMap.put("resultCode", "-1");
					resultMap.put("resultMsg" , "[" + paramMapList.get(i).get("kname") + "] 이미 입교처리된 후보생이므로 삭제할 수 없습니다.");
					return resultMap;
				}
			}
			
			// 삭제 처리
			Map<String, Object> paramMap = new HashMap<String, Object>();
			paramMap.put("dataList", paramMapList);
			resultCount = commonDao.update(SQLNAMESPACE, "deletePerson", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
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
				
				// 신규(C)인 경우 체크
				if ("C".equals(paramMapList.get(i).get("stat"))) {
					// 입교 처리된 대상자인지 체크
					resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount", paramMapList.get(i));
					if (resultCount > 0) {
						resultMap.put("resultCode", "-1");
						resultMap.put("resultMsg" , "[" + paramMapList.get(i).get("kname") + "] 이미 등록된 후보생입니다.");
						return resultMap;
					}
					
					// 학군단 체크
					String result = commonDao.selectOne(SQLNAMESPACE, "checkRntc", paramMapList.get(i));
					if (!result.equals(paramMapList.get(i).get("s_hakgundanCd"))) {
						resultMap.put("resultCode", "-1");
						resultMap.put("resultMsg" , "[" + paramMapList.get(i).get("kname") + "] " + paramMapList.get(i).get("s_hakgundanNm") + " 소속 후보생이 아닙니다.");
						return resultMap;
					}					
				}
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
	
	// 엑셀 업로드
	public ReturnHashMap uploadExcel(Map<String, Object> paramMap, MultipartFile excelFile) {
		ReturnHashMap resultMap = new ReturnHashMap();

		int resultCount = 0;

		List<EgovMap> dataList = new ArrayList<EgovMap>();
		
		try {
			OPCPackage opcPackage = OPCPackage.open(excelFile.getInputStream());
			XSSFWorkbook workbook = new XSSFWorkbook(opcPackage);
			XSSFSheet worksheet = workbook.getSheetAt(0);
			
			for (int i=1; i<worksheet.getPhysicalNumberOfRows(); i++) {
				XSSFRow row = worksheet.getRow(i);
				EgovMap rowData = new EgovMap();
				
				rowData.put("sagwanNo" , row.getCell(0) != null ? row.getCell(0).toString() : "");	// 후보생번호
				rowData.put("dsIpgyoYn", row.getCell(1) != null ? row.getCell(1).toString() : "");	// 입교여부(입교:Y/미입교:N)
				rowData.put("dsSayu"   , row.getCell(2) != null ? row.getCell(2).toString() : "");	// 미입교사유
				
				// 후보생번호 확인
				String hakbeon = commonDao.selectOne(SQLNAMESPACE, "selectHakbeon", rowData);
				if (StringUtil.isEmpty(hakbeon)) {
					resultMap.put("resultCode", "-1");
					resultMap.put("resultMsg" , "후보생번호를 확인해 주십시오. (" + rowData.get("sagwanNo") + ")");
					workbook.close();
					return resultMap;
				}
				
				// 등록된 대상자인지 체크
				paramMap.put("hakbeon", hakbeon);
				resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount2", paramMap);
				if (resultCount > 0) {
					resultMap.put("resultCode", "-1");
					resultMap.put("resultMsg" , "이미 등록된 후보생이 있습니다. (" + rowData.get("sagwanNo") + ")");
					workbook.close();
					return resultMap;
				}
				
				rowData.put("hakbeon", hakbeon);	// 학번 추가
				dataList.add(rowData);
			}
			
			paramMap.put("dataList", dataList);
			
			// 사용자 IP
			paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
			// 사용자 ID
			paramMap.put("inputId", SessionUtil.getUserId());
			paramMap.put("updateId", SessionUtil.getUserId());
			// 수정 URI
			paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());
			
			// 저장 처리
			resultCount = commonDao.update(SQLNAMESPACE, "uploadExcel", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "업로드 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
			
			workbook.close();
		} catch (Exception e) {
			log.info("uploadExcel error!");
		}
		
		return resultMap;
	}
	
	// 일괄생성
	public ReturnHashMap saveBatch(ParamMap paramMap) {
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
			
			// 입교처리된 대상자 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCountBatch", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "이미 입교처리된 대상자가 있습니다.");
				return resultMap;
			}

			// 일괄생성 처리
			resultCount = commonDao.update(SQLNAMESPACE, "saveBatch", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "훈련대상자 일괄생성이 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "훈련대상자 일괄생성에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveBatch error!");
		}

		return resultMap;
	}
}

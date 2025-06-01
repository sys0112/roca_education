package kr.mil.ncoa.cadet.education.training.service;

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
import egovframework.rte.fdl.excel.util.EgovExcelUtil;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.dao.CommonDao;
import kr.mil.ncoa.common.util.SessionUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service("cadetEnrollCourseService")
public class EnrollCourseService {

	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "cadet.education.training.enrollCourse.";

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
				
				// 신규(C)인 경우 체크
				if ("C".equals(paramMapList.get(i).get("stat"))) {
					// 이미 등로된 후보생인지 체크
					resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount", paramMapList.get(i));
					if (resultCount > 0) {
						resultMap.put("resultCode", "-1");
						resultMap.put("resultMsg" , "[" + paramMapList.get(i).get("kname") + "] 이미 등록된 후보생입니다.");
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
				
				rowData.put("yeonbeon" 			, row.getCell( 0) != null ? EgovExcelUtil.getValue(row.getCell( 0)) : "");	// 연번
				rowData.put("buyeoGunbeon"		, row.getCell( 1) != null ? EgovExcelUtil.getValue(row.getCell( 1)) : "");	// 부여군번
				rowData.put("imgwanGb"   		, row.getCell( 2) != null ? EgovExcelUtil.getValue(row.getCell( 2)) : "");	// 임관구분
				rowData.put("seonbalGisu" 		, row.getCell( 3) != null ? EgovExcelUtil.getValue(row.getCell( 3)) : "");	// 선발기수
				rowData.put("suheomNo"			, row.getCell( 4) != null ? EgovExcelUtil.getValue(row.getCell( 4)) : "");	// 수험번호
				rowData.put("gwonyeokNm"   		, row.getCell( 5) != null ? EgovExcelUtil.getValue(row.getCell( 5)) : "");	// 권역
				rowData.put("mojipBudae" 		, row.getCell( 6) != null ? EgovExcelUtil.getValue(row.getCell( 6)) : "");	// 모집부대
				rowData.put("kname"				, row.getCell( 7) != null ? EgovExcelUtil.getValue(row.getCell( 7)) : "");	// 성명
				rowData.put("sexCd"   			, row.getCell( 8) != null ? EgovExcelUtil.getValue(row.getCell( 8)) : "");	// 성별(남:1/여:2)
				rowData.put("cname" 			, row.getCell( 9) != null ? EgovExcelUtil.getValue(row.getCell( 9)) : "");	// 한자
				rowData.put("juminNo"			, row.getCell(10) != null ? EgovExcelUtil.getValue(row.getCell(10)) : "");	// 주민번호
				rowData.put("seonbalByeonggwa"  , row.getCell(11) != null ? EgovExcelUtil.getValue(row.getCell(11)) : "");	// 선발병과(병과특기부호)
				rowData.put("sinjang" 			, row.getCell(12) != null ? EgovExcelUtil.getValue(row.getCell(12)) : "");	// 신장
				rowData.put("chejung"			, row.getCell(13) != null ? EgovExcelUtil.getValue(row.getCell(13)) : "");	// 체중
				rowData.put("hyeolaekType"   	, row.getCell(14) != null ? EgovExcelUtil.getValue(row.getCell(14)) : "");	// 혈액형(A/AB/B/O)
				rowData.put("gyoyukdae" 		, row.getCell(15) != null ? EgovExcelUtil.getValue(row.getCell(15)) : "");	// 교육대
				rowData.put("jungdae"			, row.getCell(16) != null ? EgovExcelUtil.getValue(row.getCell(16)) : "");	// 중대
				rowData.put("sodae"   			, row.getCell(17) != null ? EgovExcelUtil.getValue(row.getCell(17)) : "");	// 소대
				rowData.put("gyobeon" 			, row.getCell(18) != null ? EgovExcelUtil.getValue(row.getCell(18)) : "");	// 교번
				rowData.put("toegyoDt"			, row.getCell(19) != null ? EgovExcelUtil.getValue(row.getCell(19)) : "");	// 퇴교일자
				rowData.put("toegyoType"   		, row.getCell(20) != null ? EgovExcelUtil.getValue(row.getCell(20)) : "");	// 퇴교항목
				rowData.put("toegyoSayu" 		, row.getCell(21) != null ? EgovExcelUtil.getValue(row.getCell(21)) : "");	// 퇴교사유
				rowData.put("toegyoGeungeo"		, row.getCell(22) != null ? EgovExcelUtil.getValue(row.getCell(22)) : "");	// 퇴교근거
				rowData.put("ipyeongDt"   		, row.getCell(23) != null ? EgovExcelUtil.getValue(row.getCell(23)) : "");	// 입영일자
				rowData.put("ipyeongBudae" 		, row.getCell(24) != null ? EgovExcelUtil.getValue(row.getCell(24)) : "");	// 입영부대
				rowData.put("yebiyeokYn"		, row.getCell(25) != null ? EgovExcelUtil.getValue(row.getCell(25)) : "");	// 예비역여부
				rowData.put("gunGb"   			, row.getCell(26) != null ? EgovExcelUtil.getValue(row.getCell(26)) : "");	// 군별(육군:1/해군:2/공군:3/해병대:4)
				rowData.put("gyegeupNm" 		, row.getCell(27) != null ? EgovExcelUtil.getValue(row.getCell(27)) : "");	// 계급
				rowData.put("gunbeon"			, row.getCell(28) != null ? EgovExcelUtil.getValue(row.getCell(28)) : "");	// 군번
				rowData.put("byeonggwaNm"   	, row.getCell(29) != null ? EgovExcelUtil.getValue(row.getCell(29)) : "");	// 병과
				rowData.put("ipdaeDt" 			, row.getCell(30) != null ? EgovExcelUtil.getValue(row.getCell(30)) : "");	// 입대일(임관일)
				rowData.put("jeonyeokDt"		, row.getCell(31) != null ? EgovExcelUtil.getValue(row.getCell(31)) : "");	// 전역일
				rowData.put("gogyoNm"   		, row.getCell(32) != null ? EgovExcelUtil.getValue(row.getCell(32)) : "");	// 고등학교
				rowData.put("gogyoHakgwaNm" 	, row.getCell(33) != null ? EgovExcelUtil.getValue(row.getCell(33)) : "");	// 고교학과
				rowData.put("daehakNm"			, row.getCell(34) != null ? EgovExcelUtil.getValue(row.getCell(34)) : "");	// 대학교
				rowData.put("daehakHakgwaNm"   	, row.getCell(35) != null ? EgovExcelUtil.getValue(row.getCell(35)) : "");	// 학과
				rowData.put("lastHakryeok" 		, row.getCell(36) != null ? EgovExcelUtil.getValue(row.getCell(36)) : "");	// 최종학력
				rowData.put("jagyeokNm"			, row.getCell(37) != null ? EgovExcelUtil.getValue(row.getCell(37)) : "");	// 자격증
				rowData.put("bankNm"   			, row.getCell(38) != null ? EgovExcelUtil.getValue(row.getCell(38)) : "");	// 은행명
				rowData.put("gyejwaNo" 			, row.getCell(39) != null ? EgovExcelUtil.getValue(row.getCell(39)) : "");	// 계좌번호
				rowData.put("jibeonJuso"		, row.getCell(40) != null ? EgovExcelUtil.getValue(row.getCell(40)) : "");	// 지번주소
				rowData.put("postNo"   			, row.getCell(41) != null ? EgovExcelUtil.getValue(row.getCell(41)) : "");	// 우편번호
				rowData.put("juso1" 			, row.getCell(42) != null ? EgovExcelUtil.getValue(row.getCell(42)) : "");	// 도로명기본주소
				rowData.put("juso2"				, row.getCell(43) != null ? EgovExcelUtil.getValue(row.getCell(43)) : "");	// 도로명상세주소
				rowData.put("bisangTel"   		, row.getCell(44) != null ? EgovExcelUtil.getValue(row.getCell(44)) : "");	// 비상연락처
				rowData.put("tel" 				, row.getCell(45) != null ? EgovExcelUtil.getValue(row.getCell(45)) : "");	// 본인연락처
				rowData.put("gunGasanSuhyeGigan", row.getCell(46) != null ? EgovExcelUtil.getValue(row.getCell(46)) : "");	// 군가산수혜기간
				
				// 등록된 대상자인지 체크
				paramMap.put("yeonbeon", rowData.get("yeonbeon"));
				resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount2", paramMap);
				if (resultCount > 0) {
					resultMap.put("resultCode", "-1");
					resultMap.put("resultMsg" , "이미 등록된 후보생이 있습니다. (" + rowData.get("kname") + ")");
					workbook.close();
					return resultMap;
				}
				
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

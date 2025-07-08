package kr.mil.ncoa.commissioned.commissioned.comprehensive.service;

import java.io.File;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.apache.poi.openxml4j.opc.OPCPackage;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.xssf.usermodel.XSSFRow;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.util.HtmlUtils;

import egovframework.com.cmm.service.EgovFileMngService;
import egovframework.rte.fdl.excel.util.EgovExcelUtil;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovHttpRequestHelper;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.dao.CommonDao;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.util.FileHelper;
import kr.mil.ncoa.common.util.SessionUtil;
import kr.mil.ncoa.common.util.StringUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service("commissionedResultSubjectMngService")
public class ResultSubjectMngService {
	
	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "commissioned.commissioned.comprehensive.resultSubjectMng.";
	
	//
	public ReturnHashMap selectHangmokCdList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectHangmokCdList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 대대,학군단별 리스트 가져오기 
	public ReturnHashMap selectSubjectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSubjectList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 과목별 교육생 리스트 가져오기 
	public ReturnHashMap selectPyeonggaList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectPyeonggaList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	public ReturnHashMap selectPyeonggaResultList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		log.debug("dataList : {}", paramMap);
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectPyeonggaResultList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	//  세부과제 삭제 전 체크 
	public ReturnHashMap checkHwakjeongCount(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;
		int resultCount2 = 0;
		
		try {
			// 사용자 IP
			paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
			paramMap.put("inputIp", EgovHttpRequestHelper.getRequestIp());
			// 사용자 ID
			paramMap.put("inputId", SessionUtil.getUserId());
			paramMap.put("updateId", SessionUtil.getUserId());
			// 수정 URI
			paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());
			
			// 임관종합평가 과목내역이 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkImChasuCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" ,"해당 임평차수는 이미 확정되었습니다.");
				return resultMap;
			}
			// 임관종합평가 과목내역이 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkHwakjeongCount", paramMap);
			resultCount2 = commonDao.selectOne(SQLNAMESPACE, "checkHwakjeongCount2", paramMap);
			if (resultCount > 0 && resultCount2 <= 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" ,paramMap.get("s_pyeonggaGbNm") + "가 전체 확정 완료된 과목입니다.");
				return resultMap;
			}
			
			// 임관종합평가 과목내역이 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkDaesangCount", paramMap);
			if (resultCount <= 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" ,paramMap.get("pgHangmokNm") + "과목 임관종합평가 대상자가 없습니다.");
				return resultMap;
			}
			
			// 임관종합평가 과목내역이 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkPanjeongCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" ,"판정결과가 입력되지 않은 내역이 존재합니다.");
				return resultMap;
			} else {
				resultMap.put("resultCode", "1");
				resultMap.put("resultMsg" ,"[" + paramMap.get("pgHangmokNm") + "]과목의 " + paramMap.get("s_pyeonggaGbNm") + "결과를 확정하시겠습니까?");
				return resultMap;
			}
			
		} catch (Exception e) {
			log.info("checkHwakjeongCount error!");
		}

		return resultMap;
	}
	
	// 과목별 교육생 리스트 생성
	public ReturnHashMap updateHwakjeong(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;
		String v_next_chk = null;
		try {
			// 사용자 IP
			paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
			paramMap.put("inputIp", EgovHttpRequestHelper.getRequestIp());
			// 사용자 ID
			paramMap.put("inputId", SessionUtil.getUserId());
			paramMap.put("updateId", SessionUtil.getUserId());
			// 수정 URI
			paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());
			
			// 저장 처리 
			v_next_chk = commonDao.selectOne(SQLNAMESPACE, "selectMinList", paramMap);
			paramMap.put("v_next_chk", v_next_chk);
			resultCount = commonDao.update(SQLNAMESPACE, "hwakjeongYn", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "확정이 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "확정에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("updateHwakjeong error!");
		}

		return resultMap;
	}
	
	//  세부과제 삭제 전 체크 
	public ReturnHashMap checkCancelCount(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;
		
		try {
			// 사용자 IP
			paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
			paramMap.put("inputIp", EgovHttpRequestHelper.getRequestIp());
			// 사용자 ID
			paramMap.put("inputId", SessionUtil.getUserId());
			paramMap.put("updateId", SessionUtil.getUserId());
			// 수정 URI
			paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());
			
			// 임관종합평가 과목내역이 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkImChasuCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" ,"해당 임평차수는 이미 확정되었습니다.");
				return resultMap;
			}
			// 임관종합평가 과목내역이 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkHwakjeongCount", paramMap);
			if (resultCount <= 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" ,paramMap.get("s_pyeonggaGbNm") + "가 전체 확정 완료된 과목입니다.");
				return resultMap;
			}
			
			// 임관종합평가 과목내역이 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkHwakjeongCount2", paramMap);
			if (resultCount <= 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" ,"이후 평가가 진행된 내역이 있습니다.");
				return resultMap;
			} else {
				resultMap.put("resultCode", "1");
				resultMap.put("resultMsg" ,"[" + paramMap.get("pgHangmokNm") + "]과목의 " + paramMap.get("s_pyeonggaGbNm") + " 결과를 확정취소하시겠습니까?");
				return resultMap;
			}
			
			
		} catch (Exception e) {
			log.info("checkCancelCount error!");
		}

		return resultMap;
	}
	
	// 과목별 교육생 리스트 생성
	public ReturnHashMap HwakjeongCalcel(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;
		try {
			
			// 저장 처리 
			resultCount = commonDao.update(SQLNAMESPACE, "updateHwakjeongCancel", paramMap);
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteHwakjeongCancel", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "확정취소가 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "확정취소에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("HwakjeongCalcel error!");
		}

		return resultMap;
	}
	
	// 엑셀 업로드
	public ReturnHashMap uploadExcel(Map<String, Object> paramMap, MultipartFile excelFile) {
		ReturnHashMap resultMap = new ReturnHashMap();

		int resultCount = 0;
		String hakbeon = null;

		try {
			OPCPackage opcPackage = OPCPackage.open(excelFile.getInputStream());
			XSSFWorkbook workbook = new XSSFWorkbook(opcPackage);
			XSSFSheet worksheet = workbook.getSheetAt(0);
			// 사용자 IP
			paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
			paramMap.put("inputIp", EgovHttpRequestHelper.getRequestIp());
			// 사용자 ID
			paramMap.put("inputId", SessionUtil.getUserId());
			paramMap.put("updateId", SessionUtil.getUserId());
			// 수정 URI
			paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());
			for (int i=1; i<worksheet.getPhysicalNumberOfRows(); i++) {
				XSSFRow row = worksheet.getRow(i);
				EgovMap rowData = new EgovMap();
				rowData.put("No"		, row.getCell( 0) != null ? EgovExcelUtil.getValue(row.getCell( 1)) : "");
				rowData.put("gyobeon"		, row.getCell( 1) != null ? EgovExcelUtil.getValue(row.getCell( 1)) : "");	// 부여군번
				rowData.put("hakgundanNm"   		, row.getCell( 2) != null ? EgovExcelUtil.getValue(row.getCell( 2)) : "");	// 임관구분
				rowData.put("sagwanNo" 		, row.getCell( 3) != null ? EgovExcelUtil.getValue(row.getCell( 3)) : "");	// 선발기수
				rowData.put("kname"			, row.getCell( 4) != null ? EgovExcelUtil.getValue(row.getCell( 4)) : "");	// 수험번호
				rowData.put("sexNm"   		, row.getCell( 5) != null ? EgovExcelUtil.getValue(row.getCell( 5)) : "");	// 권역
				rowData.put("age" 		, row.getCell( 6) != null ? EgovExcelUtil.getValue(row.getCell( 6)) : "");	// 모집부대
				rowData.put("gisu"				, row.getCell( 7) != null ? EgovExcelUtil.getValue(row.getCell( 7)) : "");	// 성명
				rowData.put("jeomsu"   			, row.getCell( 8) != null ? EgovExcelUtil.getValue(row.getCell( 8)) : "");	// 성별(남:1/여:2)
				rowData.put("panjeongGb" 			, row.getCell( 9) != null ? EgovExcelUtil.getValue(row.getCell( 9)) : "");	// 한자
				rowData.put("bigo"			, row.getCell(10) != null ? EgovExcelUtil.getValue(row.getCell(10)) : "");	// 주민번호
				if(rowData.get("sagwanNo") == null || rowData.get("sagwanNo").toString().trim().isEmpty()) {
					resultMap.put("resultCode", "-1");
					resultMap.put("resultMsg" , "엑셀업로드 파일을 확인하십시오.기수가 미입력된 정보가 있습니다.");
					return resultMap;
				}
				// 등록된 대상자인지 체크
				if(rowData.get("panjeongGb") == "합") {
					rowData.put("panjeongGb", "Y");
				} else if (rowData.get("panjeongGb") == "불") {
					rowData.put("panjeongGb", "N");
				} else if (rowData.get("panjeongGb") == "미") {
					rowData.put("panjeongGb", "X");
				} 
				log.debug("panjeongGb : {}", rowData.get("panjeongGb"));
				String panjeongGb = String.valueOf(rowData.get("panjeongGb"));
				if ("Y".equals(panjeongGb) || "N".equals(panjeongGb) || "X".equals(panjeongGb)) {
					paramMap.put("sagwanNo", rowData.get("sagwanNo"));
					hakbeon = commonDao.selectOne(SQLNAMESPACE, "selectHakbeonList", paramMap);
					
					paramMap.put("hakbeon", hakbeon);
					resultCount = commonDao.selectOne(SQLNAMESPACE, "checkGwamokCount", paramMap);
					
					paramMap.put("panjeongGb", rowData.get("panjeongGb"));
					paramMap.put("bigo", rowData.get("bigo"));
					paramMap.put("jeomsu", rowData.get("jeomsu"));
					// 저장 처리
					log.debug("dataList : {}", paramMap);
					if (resultCount > 0) {
						resultCount = commonDao.update(SQLNAMESPACE, "updateUploadExcel", paramMap);
					} else {
						resultCount = commonDao.update(SQLNAMESPACE, "insertUploadExcel", paramMap);
					}
				} else {
					resultMap.put("resultCode", "-1");
					resultMap.put("resultMsg" , "엑셀업로드 파일을 확인하십시오.판정방법 값이 올바르지 않습니다.");
					return resultMap;
				}
				
			}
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
	
	// 평가과목별 과제 저장  
	public ReturnHashMap saveGwamok(ParamMap paramMap, List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;

		try {
			for (int i = 0; i < paramMapList.size(); i++) {
				// 사용자 IP
				paramMapList.get(i).put("updateIp", EgovHttpRequestHelper.getRequestIp());
				paramMapList.get(i).put("inputIp", EgovHttpRequestHelper.getRequestIp());
				// 사용자 ID
				paramMapList.get(i).put("inputId", SessionUtil.getUserId());
				paramMapList.get(i).put("updateId", SessionUtil.getUserId());
				// 수정 URI
				paramMapList.get(i).put("updatePg", EgovHttpRequestHelper.getRequestURI());
			}
			
			// 저장 처리
			log.debug("dataList : {}", paramMap);
			log.debug("paramMapList : {}", paramMapList);
			paramMap.put("dataList", paramMapList);
			resultCount = commonDao.update(SQLNAMESPACE, "saveGwamok", paramMap);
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

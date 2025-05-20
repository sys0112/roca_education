package kr.mil.ncoa.assessment.trainee.grade.service;

import java.io.InputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.poi.openxml4j.opc.OPCPackage;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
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
import kr.mil.ncoa.common.util.StringUtil;
import kr.mil.ncoa.common.vo.ReturnHashMap;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service("assessmentGradeRegistationService")
public class GradeRegistationService {

	@Autowired
	private CommonDao commonDao;
	
	private final String SQLNAMESPACE = "assessment.trainee.grade.gradeRegistation.";
	
	// 엑셀 업로드
	public ReturnHashMap uploadExcel(MultipartFile excelFile) {
		ReturnHashMap resultMap = new ReturnHashMap();

		System.out.println("1111111111111111111111");
		try (InputStream is = excelFile.getInputStream()) {
	        Workbook workbook = new XSSFWorkbook(is);
	       
	        Sheet sheet = workbook.getSheetAt(0);
	        System.out.println("22222222222222222222222");
	        if (sheet == null) {
	            resultMap.put("resultCode", "-1");
	            resultMap.put("resultMsg", "엑셀 시트가 존재하지 않습니다.");
	            return resultMap;
	        }
	        Row headerRow = sheet.getRow(0);
	        if (headerRow == null) {
	            resultMap.put("resultCode", "-1");
	            resultMap.put("resultMsg", "엑셀의 첫 번째 행(헤더)이 비어 있습니다.");
	            return resultMap;
	        }
	        int cellCount = headerRow.getPhysicalNumberOfCells();

	        List<EgovMap> dataList = new ArrayList<>();

	        for (int i = 1; i <= sheet.getLastRowNum(); i++) {
	            Row row = sheet.getRow(i);
	            if (row == null) continue;

	            EgovMap rowMap = new EgovMap();
	            for (int j = 0; j < cellCount; j++) {
	                String key = EgovExcelUtil.getValue(headerRow.getCell(j));
	                String value = EgovExcelUtil.getValue(row.getCell(j));
	                rowMap.put(key, value);
	            }
	            dataList.add(rowMap);
	        }

	        resultMap.put("resultCode", "0");
	        resultMap.put("resultMsg", "엑셀 업로드 성공");
	        resultMap.put("dataList", dataList);

	    } catch (Exception e) {
	    	e.printStackTrace();
	        resultMap.put("resultCode", "-1");
	        resultMap.put("resultMsg", "엑셀 파싱 실패: " + e.getMessage());
	    }
		
		return resultMap;
	}
	
	// 평가과목별 과제 저장 
	public ReturnHashMap saveExcelData(List<Map<String, Object>> paramMapList) {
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
			resultCount = commonDao.update(SQLNAMESPACE, "saveExcelData", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "성적이 정상적으로 저장되었습니다. 개인 성적 조회 메뉴에서 확인해 주세요.");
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

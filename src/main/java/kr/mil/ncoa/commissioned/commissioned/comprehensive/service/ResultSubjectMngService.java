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
}

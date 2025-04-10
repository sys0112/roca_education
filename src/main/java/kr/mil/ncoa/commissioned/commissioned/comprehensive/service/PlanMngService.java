package kr.mil.ncoa.commissioned.commissioned.comprehensive.service;

import java.io.File;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.util.HtmlUtils;

import egovframework.com.cmm.service.EgovFileMngService;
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
@Service("commissionedPlanMngService")
public class PlanMngService {
	
	@Autowired
	private CommonDao commonDao;
	
	@Resource(name = "EgovFileMngService")
    private EgovFileMngService fileMngService;

	private final String SQLNAMESPACE = "commissioned.commissioned.comprehensive.planMng.";
	
	// 임관종합평가 계획 리스트 가져오기
	public ReturnHashMap selectIpChasuList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectIpChasuList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 차수별 임관종합평가 리스트 가져오기 
	public ReturnHashMap selectIpIljeongList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectIpIljeongList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 임관종합평가 저장 
	public ReturnHashMap savePlanMng(ParamMap paramMap, List<Map<String, Object>> paramMapList) {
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
			
			// 파일ID 있는 경우  임시폴더의 파일 체크하여 파일 이동
			String fileId = paramMap.get("fileId").toString();
			if (StringUtil.isNotEmpty(fileId)) {
	            FileVO fileVO = new FileVO();
	            fileVO.setAtchFileId(fileId);
	            List<FileVO> fileList = fileMngService.selectFileInfs(fileVO);
	            FileVO newFileVO = fileList.get(0);
	            File file_temp = new File(newFileVO.getFileStreCours() + newFileVO.getStreFileNm());
	            File file = new File(newFileVO.getFileStreCours().replace("/temp/", "/") + newFileVO.getStreFileNm());
	            FileHelper.move(file_temp, file);
	            // 임시폴더의 1일 이상 경과한 파일 삭제
	            FileHelper.deleteFileDays(newFileVO.getFileStreCours(), 1);
			}
			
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
			paramMap.put("dataList", paramMapList);
			resultCount = commonDao.update(SQLNAMESPACE, "savePlanMng", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("savePlanMng error!");
		}

		return resultMap;
	}
	
	// 평가구분 삭제
	public ReturnHashMap deletePyeongga(ParamMap paramMap) {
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
			resultCount = commonDao.delete(SQLNAMESPACE, "deletePyeongga", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deletePyeongga error!");
		}

		return resultMap;
	}
	//  임관종합평가 삭제 전 체크 
	public ReturnHashMap checkPlanMng(ParamMap paramMap) {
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
			
			// 임관종합평가 결과가 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkIpGwamokRstCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" ,"[삭제불가] 이미 임관종합평가 결과가 입력되었습니다.");
				return resultMap;
			}
			
			// 임관종합평가 대상자가 생성 되어 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkIpDaesangCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" ,"[삭제불가] 이미 임관종합평가 대상자가 생성되었습니다.");
				return resultMap;
			}
			
			// 임관종합평가 과목내역이 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkIpGwamokCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" ,"[삭제불가] 임관종합평가 과목내역이 존재합니다.");
				return resultMap;
			} else {
				resultMap.put("resultCode", "1");
				resultMap.put("resultMsg" ,"선택한 임관종합평가 계획을 삭제하시겠습니까?");
				return resultMap;
			}
			
		} catch (Exception e) {
			log.info("checkPlanMng error!");
		}

		return resultMap;
	}
	
	// 임관종합평가 삭제
	public ReturnHashMap deletePlanMng(ParamMap paramMap) {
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
			resultCount = commonDao.delete(SQLNAMESPACE, "deletePlanMng", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "임관종합평가 계획 삭제가 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "임관종합평가 계획 삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deletePlanMng error!");
		}

		return resultMap;
	}
}

package kr.mil.ncoa.supervisor.system.basicinfo.service;

import java.io.File;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.com.cmm.service.EgovFileMngService;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovHttpRequestHelper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.dao.CommonDao;
import kr.mil.ncoa.common.util.FileHelper;
import kr.mil.ncoa.common.util.SessionUtil;
import kr.mil.ncoa.common.util.StringUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service("supervisorOfficialSealMngService")
public class OfficialSealMngService {

	@Autowired
	private CommonDao commonDao;

    @Resource(name = "EgovFileMngService")
    private EgovFileMngService fileMngService;

    private final String SQLNAMESPACE = "supervisor.system.basicinfo.officialSealMng.";

	// 직인 리스트 가져오기
	public ReturnHashMap selectJikinList(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectJikinList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 직인코드 삭제
	public ReturnHashMap deleteJikin(ParamMap paramMap) {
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
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteJikin", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteJikin error!");
		}

		return resultMap;
	}

	// 직인코드 저장
	public ReturnHashMap saveJikin(List<Map<String, Object>> paramMapList) {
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
				
				// 신규(C)인 경우 임시폴더의 파일 체크하여 파일 이동
				if ("C".equals(paramMapList.get(i).get("stat"))) {
					// 직인 파일ID 있는 경우
					String jikinFileId = paramMapList.get(i).get("jikinFileId").toString();
					if (StringUtil.isNotEmpty(jikinFileId)) {
			            FileVO fileVO = new FileVO();
			            fileVO.setAtchFileId(jikinFileId);
			            List<FileVO> fileList = fileMngService.selectFileInfs(fileVO);
			            FileVO newFileVO = fileList.get(0);
			            File file_temp = new File(newFileVO.getFileStreCours() + newFileVO.getStreFileNm());
			            File file = new File(newFileVO.getFileStreCours().replace("/temp/", "/") + newFileVO.getStreFileNm());
			            FileHelper.move(file_temp, file);
			            // 임시폴더의 1일 이상 경과한 파일 삭제
			            FileHelper.deleteFileDays(newFileVO.getFileStreCours(), 1);
					}
					
					// 영문직인 파일ID 있는 경우
					String ejikinFileId = paramMapList.get(i).get("ejikinFileId").toString();
					if (StringUtil.isNotEmpty(ejikinFileId)) {
			            FileVO fileVO = new FileVO();
			            fileVO.setAtchFileId(ejikinFileId);
			            List<FileVO> fileList = fileMngService.selectFileInfs(fileVO);
			            FileVO newFileVO = fileList.get(0);
			            File file_temp = new File(newFileVO.getFileStreCours() + newFileVO.getStreFileNm());
			            File file = new File(newFileVO.getFileStreCours().replace("/temp/", "/") + newFileVO.getStreFileNm());
			            FileHelper.move(file_temp, file);
			            // 임시폴더의 1일 이상 경과한 파일 삭제
			            FileHelper.deleteFileDays(newFileVO.getFileStreCours(), 1);
					}
				} else {	// 수정인 경우
					// 직인 파일ID 변경되었으면 임시폴더의 파일 실제 폴더로 이동
					String jikinFileId = paramMapList.get(i).get("jikinFileId").toString();
					String orgJikinFileId = paramMapList.get(i).get("orgJikinFileId").toString();
					if (StringUtil.isNotEmpty(jikinFileId) && (!jikinFileId.equals(orgJikinFileId))) {
			            FileVO fileVO = new FileVO();
			            fileVO.setAtchFileId(jikinFileId);
			            List<FileVO> fileList = fileMngService.selectFileInfs(fileVO);
			            FileVO newFileVO = fileList.get(0);
			            File file_temp = new File(newFileVO.getFileStreCours() + newFileVO.getStreFileNm());
			            File file = new File(newFileVO.getFileStreCours().replace("/temp/", "/") + newFileVO.getStreFileNm());
			            FileHelper.move(file_temp, file);
			            // 임시폴더의 1일 이상 경과한 파일 삭제
			            FileHelper.deleteFileDays(newFileVO.getFileStreCours(), 1);
					}
					
					// 영문직인 파일ID 변경되었으면 임시폴더의 파일 실제 폴더로 이동
					String ejikinFileId = paramMapList.get(i).get("ejikinFileId").toString();
					String orgEjikinFileId = paramMapList.get(i).get("orgEjikinFileId").toString();
					if (StringUtil.isNotEmpty(ejikinFileId) && (!ejikinFileId.equals(orgEjikinFileId))) {
			            FileVO fileVO = new FileVO();
			            fileVO.setAtchFileId(ejikinFileId);
			            List<FileVO> fileList = fileMngService.selectFileInfs(fileVO);
			            FileVO newFileVO = fileList.get(0);
			            File file_temp = new File(newFileVO.getFileStreCours() + newFileVO.getStreFileNm());
			            File file = new File(newFileVO.getFileStreCours().replace("/temp/", "/") + newFileVO.getStreFileNm());
			            FileHelper.move(file_temp, file);
			            // 임시폴더의 1일 이상 경과한 파일 삭제
			            FileHelper.deleteFileDays(newFileVO.getFileStreCours(), 1);
					}
				}
			}
			
			// 저장 처리
			Map<String, Object> paramMap = new HashMap<String, Object>();
			paramMap.put("dataList", paramMapList);
			resultCount = commonDao.update(SQLNAMESPACE, "saveJikin", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveJikin error!");
		}

		return resultMap;
	}

}

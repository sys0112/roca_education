package kr.mil.ncoa.education.education.education.service;

import java.io.File;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.util.HtmlUtils;

import egovframework.com.cmm.service.EgovFileMngService;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovHttpRequestHelper;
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
@Service("educationEducationBoardService")
public class EducationBoardService {

	@Autowired
	private CommonDao commonDao;

    @Resource(name = "EgovFileMngService")
    private EgovFileMngService fileMngService;

	private final String SQLNAMESPACE = "education.education.education.educationBoard.";

	// 교육게시판 정보 가져오기
	public ReturnHashMap selectBoardInfo(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		EgovMap resultDetail = commonDao.selectOne(SQLNAMESPACE, "selectBoardInfo", paramMap);

		resultMap.put("boardGb", resultDetail.get("boardGb"));
		resultMap.put("buseoSetYn", resultDetail.get("buseoSetYn"));
		resultMap.put("title", resultDetail.get("title"));

		return resultMap;
	}

	// 교육게시판 게시글 리스트 가져오기
	public ReturnHashMap selectBoardList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectBoardList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 교육게시판 게시글 상세내용 가져오기
	@SuppressWarnings("unchecked")
	public ReturnHashMap selectBoardDetail(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		EgovMap resultDetail = commonDao.selectOne(SQLNAMESPACE, "selectBoardDetail", paramMap);

		// 내용 unescape
		String naeyong = resultDetail.get("naeyong").toString();
		if (StringUtil.isNotEmpty(naeyong)) {
			// 컬럼명: naeyong + boardGb
			resultDetail.put("naeyong" + resultDetail.get("boardGb").toString(), HtmlUtils.htmlUnescape(naeyong));		
		}

		resultMap.put("resultDetail", CommonUtil.convertMapToJson(resultDetail));

		return resultMap;
	}

	// 교육게시판 게시글 저장
	public ReturnHashMap saveBoard(List<Map<String, Object>> paramMapList) {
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
				
				// 파일ID 있는 경우  임시폴더의 파일 체크하여 파일 이동
				String fileId = paramMapList.get(i).get("fileId").toString();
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
			}
			
			// 저장 처리
			Map<String, Object> paramMap = new HashMap<String, Object>();
			paramMap.put("dataList", paramMapList);
			resultCount = commonDao.update(SQLNAMESPACE, "saveBoard", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveBoard error!");
		}

		return resultMap;
	}

	// 교육게시판 게시글 삭제
	public ReturnHashMap deleteBoard(ParamMap paramMap) {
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
			
			// 삭제 권한 확인
			paramMap.put("userId", SessionUtil.getUserId());
			int count = commonDao.selectOne(SQLNAMESPACE, "checkDeleteAuth", paramMap);			
			if (count == 0 && !paramMap.get("userId").equals(paramMap.get("jakseongId"))) {
				resultMap.put("resultCode"  , "-1");
				resultMap.put("resultMsg"   , "삭제할 권한이 없습니다.");
				return resultMap;
			}
			
			// 삭제 처리
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteBoard", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteBoard error!");
		}

		return resultMap;
	}

}

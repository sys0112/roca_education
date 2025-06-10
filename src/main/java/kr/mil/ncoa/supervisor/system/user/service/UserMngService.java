package kr.mil.ncoa.supervisor.system.user.service;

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
@Service("supervisorUserMngService")
public class UserMngService {

	@Autowired
	private CommonDao commonDao;
	
    @Resource(name = "EgovFileMngService")
    private EgovFileMngService fileMngService;

	private final String SQLNAMESPACE = "supervisor.system.user.userMng.";

	// 사용자 리스트 가져오기
	public ReturnHashMap selectUserList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectUserList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 비밀번호 초기화
	public ReturnHashMap initPassword(ParamMap paramMap) {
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
			resultCount = commonDao.delete(SQLNAMESPACE, "initPassword", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "초기화 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "초기화에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("initPassword error!");
		}

		return resultMap;
	}

	// 사용자 삭제
	public ReturnHashMap deleteUser(ParamMap paramMap) {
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
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteUser", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteUser error!");
		}

		return resultMap;
	}

	// 사용자 저장
	public ReturnHashMap saveUser(List<Map<String, Object>> paramMapList) {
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
					// 사용자ID 중복 체크
					resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount", paramMapList.get(i));
					if (resultCount > 0) {
						resultMap.put("resultCode", "-1");
						resultMap.put("resultMsg" , "[" + paramMapList.get(i).get("userId") + "] 이미 사용중인 아이디입니다.");
						return resultMap;
					}

					// 사인 파일ID 있는 경우
					if (paramMapList.get(i).get("userSignFileId") != null) {
						String userSignFileId = paramMapList.get(i).get("userSignFileId").toString();
			            FileVO fileVO = new FileVO();
			            fileVO.setAtchFileId(userSignFileId);
			            List<FileVO> fileList = fileMngService.selectFileInfs(fileVO);
			            FileVO newFileVO = fileList.get(0);
			            File file_temp = new File(newFileVO.getFileStreCours() + newFileVO.getStreFileNm());
			            File file = new File(newFileVO.getFileStreCours().replace("/temp/", "/") + newFileVO.getStreFileNm());
			            FileHelper.move(file_temp, file);
			            // 임시폴더의 1일 이상 경과한 파일 삭제
			            FileHelper.deleteFileDays(newFileVO.getFileStreCours(), 1);
					}
				} else {	// 수정인 경우
					// 사인 파일ID 변경되었으면 임시폴더의 파일 실제 폴더로 이동
					String userSignFileId = paramMapList.get(i).get("userSignFileId").toString();
					String orgUserSignFileId = paramMapList.get(i).get("orgUserSignFileId").toString();
					if (StringUtil.isNotEmpty(userSignFileId) && (!userSignFileId.equals(orgUserSignFileId))) {
			            FileVO fileVO = new FileVO();
			            fileVO.setAtchFileId(userSignFileId);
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
			resultCount = commonDao.update(SQLNAMESPACE, "saveUser", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			System.err.println(e.getMessage());
			log.info("saveUser error!");
		}

		return resultMap;
	}
	
	// 사용자 권한취소
	public ReturnHashMap revokeUser(ParamMap paramMap) {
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
			
			// 권한취소 처리
			resultCount = commonDao.delete(SQLNAMESPACE, "revokeUser", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "권한취소 및 전출처리 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "권한취소 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("revokeUser error!");
		}

		return resultMap;
	}

	// 사용자 휴면해제
	public ReturnHashMap clearUser(ParamMap paramMap) {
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
			
			// 권한취소 처리
			resultCount = commonDao.delete(SQLNAMESPACE, "clearUser", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "휴면계정 해제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "휴면계정 해제 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("clearUser error!");
		}

		return resultMap;
	}

	// 사인 삭제
	public ReturnHashMap deleteUserSign(ParamMap paramMap) {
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
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteUserSign", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "사인 이미지 삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "사인 이미지 삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteUserSign error!");
		}

		return resultMap;
	}

	// 비밀번호 변경
	public ReturnHashMap changePassword(ParamMap paramMap) {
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
			
			// 비밀번호 변경
			resultCount = commonDao.delete(SQLNAMESPACE, "changePassword", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "비밀번호가 변경 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "비밀번호 변경에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("changePassword error!");
		}

		return resultMap;
	}
	
	// 사용자 정보 가져오기
	public ReturnHashMap selectUserInfo(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		EgovMap result = commonDao.selectOne(SQLNAMESPACE, "selectUserInfo", paramMap);

		resultMap.put("resultDetail", result);

		return resultMap;
	}
	
	// 사용자 정보 저장
	public ReturnHashMap saveUserInfo(ParamMap paramMap) {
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
			
			// 사용자 정보 저장
			resultCount = commonDao.delete(SQLNAMESPACE, "saveUserInfo", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveUserInfo error!");
		}

		return resultMap;
	}
	
}
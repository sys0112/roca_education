package kr.mil.ncoa.supervisor.system.user.web;

import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestPart;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;

import egovframework.com.cmm.util.EgovUserDetailsHelper;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;
import kr.mil.ncoa.supervisor.system.user.service.UserMngService;

@Controller
public class UserMngController {

	@Resource(name = "supervisorUserMngService")
	private UserMngService userMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	static final String FILE_PATH = "userSign/";

	// 사용자 관리 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/supervisor/system/user/userMng.do"})
	public String userMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			model.addAttribute("loginMessage", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return "login/sessionExpired";
		}
		
		// 메뉴 접속로그 저장
		commonService.insertLogMenu(paramMap);

		// 메뉴정보
		model.addAttribute("menuInfo", CommonUtil.convertMapToJson( paramMap.getMap() ));

		// 사용자구분 리스트 가져오기(CS130)
		paramMap.put("daeCd", "CS130");
		ReturnHashMap userGbMap = commonService.selectCommonCodeList(paramMap);
		if (userGbMap != null && userGbMap.containsKey("resultList")) {
			model.addAttribute("userGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) userGbMap.get("resultList") ));
		}

		// 성별코드 리스트 가져오기(CS180)
		paramMap.put("daeCd", "CS180");
		ReturnHashMap sexCdMap = commonService.selectCommonCodeList(paramMap);
		if (sexCdMap != null && sexCdMap.containsKey("resultList")) {
			model.addAttribute("sexCdList", CommonUtil.convertListToJson( (List<Map<String, Object>>) sexCdMap.get("resultList") ));
		}

		// 재직상태 리스트 가져오기(CS080)
		paramMap.put("daeCd", "CS080");
		ReturnHashMap jaejikGbMap = commonService.selectCommonCodeList(paramMap);
		if (jaejikGbMap != null && jaejikGbMap.containsKey("resultList")) {
			model.addAttribute("jaejikGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) jaejikGbMap.get("resultList") ));
		}

		// 계급코드 리스트 가져오기(CS020)
		paramMap.put("daeCd", "CS020");
		ReturnHashMap gyegeupCdMap = commonService.selectCommonCodeList(paramMap);
		if (gyegeupCdMap != null && gyegeupCdMap.containsKey("resultList")) {
			model.addAttribute("gyegeupCdList", CommonUtil.convertListToJson( (List<Map<String, Object>>) gyegeupCdMap.get("resultList") ));
		}

		return "supervisor/system/user/userMng";
	}
	
	// 사용자 리스트 가져오기
	@RequestMapping(value ="/supervisor/system/user/userMng/selectUserList.do")
	public @ResponseBody ReturnHashMap selectUserList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = userMngService.selectUserList(paramMap);
		
		return resultMap;
	}
	
	// 비밀번호 초기화
	@RequestMapping(value ="/supervisor/system/user/userMng/initPassword.do")
	public @ResponseBody ReturnHashMap initPassword(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = userMngService.initPassword(paramMap);
		
		return resultMap;
	}

	// 사용자 삭제
	@RequestMapping(value ="/supervisor/system/user/userMng/deleteUser.do")
	public @ResponseBody ReturnHashMap deleteUser(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = userMngService.deleteUser(paramMap);
		
		return resultMap;
	}

	// 사용자 저장
	@RequestMapping(value ="/supervisor/system/user/userMng/saveUser.do")
	public @ResponseBody ReturnHashMap saveUser(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = userMngService.saveUser(paramMapList);

		return resultMap;
	}
	
	// 사용자 권한취소
	@RequestMapping(value ="/supervisor/system/user/userMng/revokeUser.do")
	public @ResponseBody ReturnHashMap revokeUser(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = userMngService.revokeUser(paramMap);
		
		return resultMap;
	}

	// 사용자 휴면해제
	@RequestMapping(value ="/supervisor/system/user/userMng/clearUser.do")
	public @ResponseBody ReturnHashMap clearUser(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = userMngService.clearUser(paramMap);
		
		return resultMap;
	}

	// 파일 업로드
	@PostMapping(value ="/supervisor/system/user/userMng/uploadFile.do")
	public @ResponseBody ReturnHashMap uploadFile(@RequestPart(value = "jsonData") Map<String, Object> paramMap,
                                                  @RequestPart(value = "file", required = false) MultipartFile file) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = commonService.uploadFile(file, FILE_PATH, paramMap.get("fileId").toString());

		return resultMap;
	}

	// 사인 삭제
	@RequestMapping(value ="/supervisor/system/user/userMng/deleteUserSign.do")
	public @ResponseBody ReturnHashMap deleteUserSign(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = userMngService.deleteUserSign(paramMap);
		
		return resultMap;
	}

	// 비밀번호 변경
	@RequestMapping(value ="/supervisor/system/user/userMng/changePassword.do")
	public @ResponseBody ReturnHashMap changePassword(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = userMngService.changePassword(paramMap);
		
		return resultMap;
	}
	
	// 사용자 정보 가져오기
	@RequestMapping(value ="/supervisor/system/user/userMng/selectUserInfo.do")
	public @ResponseBody ReturnHashMap selectUserInfo(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = userMngService.selectUserInfo(paramMap);
		
		return resultMap;
	}
	
	// 사용자 정보 저장
	@RequestMapping(value ="/supervisor/system/user/userMng/saveUserInfo.do")
	public @ResponseBody ReturnHashMap saveUserInfo(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = userMngService.saveUserInfo(paramMap);
		
		return resultMap;
	}
	
}

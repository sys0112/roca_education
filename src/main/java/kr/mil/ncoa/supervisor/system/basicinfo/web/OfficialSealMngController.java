package kr.mil.ncoa.supervisor.system.basicinfo.web;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RequestPart;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;

import egovframework.com.cmm.util.EgovUserDetailsHelper;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;
import kr.mil.ncoa.supervisor.system.basicinfo.service.OfficialSealMngService;

@Controller
public class OfficialSealMngController {

	@Resource(name = "supervisorOfficialSealMngService")
	private OfficialSealMngService officialSealMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	static final String FILE_PATH = "officialSeal/";

	// 직인관리 화면
	@RequestMapping(value = {"/supervisor/system/basicinfo/officialSealMng.do"})
	public String officialSealMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			model.addAttribute("loginMessage", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return "login/sessionExpired";
		}

		// 메뉴정보
		model.addAttribute("menuInfo", CommonUtil.convertMapToJson( paramMap.getMap() ));
		
		return "supervisor/system/basicinfo/officialSealMng";
	}
	
	// 직인리스트 가져오기
	@RequestMapping(value ="/supervisor/system/basicinfo/officialSealMng/selectJikinList.do")
	public @ResponseBody ReturnHashMap selectJikinList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = officialSealMngService.selectJikinList(paramMap);
		
		return resultMap;
	}
	
	// 직인코드 삭제
	@RequestMapping(value ="/supervisor/system/basicinfo/officialSealMng/deleteJikin.do")
	public @ResponseBody ReturnHashMap deleteJikin(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = officialSealMngService.deleteJikin(paramMap);
		
		return resultMap;
	}

	// 직인코드 저장
	@RequestMapping(value ="/supervisor/system/basicinfo/officialSealMng/saveJikin.do")
	public @ResponseBody ReturnHashMap saveJikin(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = officialSealMngService.saveJikin(paramMapList);

		return resultMap;
	}
	
	// 파일 업로드
	@PostMapping(value ="/supervisor/system/basicinfo/officialSealMng/uploadFile.do")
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
	
}

package kr.mil.ncoa.support.support.ground.web;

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
import kr.mil.ncoa.support.support.ground.service.RepairGroundService;

@Controller
public class RepairGroundController {

	@Resource(name = "supportRepairGroundService")
	private RepairGroundService repairGroundService;

	@Resource(name = "CommonService")
	private CommonService commonService;
	
	static final String FILE_PATH = "repairGround/";

	// 훈련장보수건의 화면
	@RequestMapping(value = {"/support/support/ground/repairGround.do"})
	public String repairGround(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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

		return "/support/support/ground/repairGround";
	}
	
	// 훈련장보수건의 리스트 가져오기
	@RequestMapping(value ="/support/support/ground/selectRepairGroundList.do")
	public @ResponseBody ReturnHashMap selectRepairGroundList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = repairGroundService.selectRepairGroundList(paramMap);
		
		return resultMap;
	}
	
	// 훈련장보수건의 상세내용 가져오기
	@RequestMapping(value ="/support/support/ground/selectRepairGroundDetail.do")
	public @ResponseBody ReturnHashMap selectRepairGroundDetail(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = repairGroundService.selectRepairGroundDetail(paramMap);
		
		return resultMap;
	}
	
	// 훈련장보수건의 게시글 저장
	@RequestMapping(value ="/support/support/ground/saveRepairGround.do")
	public @ResponseBody ReturnHashMap saveRepairGround(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = repairGroundService.saveRepairGround(paramMapList);

		return resultMap;
	}

	// 훈련장보수건의 게시글 삭제
	@RequestMapping(value ="/support/support/ground/deleteRepairGround.do")
	public @ResponseBody ReturnHashMap deleteRepairGround(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = repairGroundService.deleteRepairGround(paramMap);
		
		return resultMap;
	}

	// 파일 업로드
	@PostMapping(value ="/support/support/ground/uploadFile.do")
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

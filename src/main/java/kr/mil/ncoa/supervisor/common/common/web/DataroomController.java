package kr.mil.ncoa.supervisor.common.common.web;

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
import kr.mil.ncoa.supervisor.common.common.service.DataroomService;

@Controller
public class DataroomController {

	@Resource(name = "supervisorDataroomService")
	private DataroomService dataroomService;

	@Resource(name = "CommonService")
	private CommonService commonService;
	
	static final String FILE_PATH = "dataroom/";

	// 자료실 화면
	@RequestMapping(value = {"/supervisor/common/common/dataroom.do"})
	public String dataroom(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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

		return "/supervisor/common/common/dataroom";
	}
	
	// 자료실 리스트 가져오기
	@RequestMapping(value ="/supervisor/common/common/dataroom/selectDataroomList.do")
	public @ResponseBody ReturnHashMap selectDataroomList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = dataroomService.selectDataroomList(paramMap);
		
		return resultMap;
	}
	
	// 자료실 상세내용 가져오기
	@RequestMapping(value ="/supervisor/common/common/dataroom/selectDataroomDetail.do")
	public @ResponseBody ReturnHashMap selectDataroomDetail(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = dataroomService.selectDataroomDetail(paramMap);
		
		return resultMap;
	}
	
	// 자료실 게시글 저장
	@RequestMapping(value ="/supervisor/common/common/dataroom/saveDataroom.do")
	public @ResponseBody ReturnHashMap saveDataroom(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = dataroomService.saveDataroom(paramMapList);

		return resultMap;
	}

	// 자료실 게시글 삭제
	@RequestMapping(value ="/supervisor/common/common/dataroom/deleteDataroom.do")
	public @ResponseBody ReturnHashMap deleteDataroom(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = dataroomService.deleteDataroom(paramMap);
		
		return resultMap;
	}

	// 파일 업로드
	@PostMapping(value ="/supervisor/common/common/dataroom/uploadFile.do")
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

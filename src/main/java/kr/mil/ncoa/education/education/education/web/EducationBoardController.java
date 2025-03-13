package kr.mil.ncoa.education.education.education.web;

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
import kr.mil.ncoa.education.education.education.service.EducationBoardService;
import kr.mil.ncoa.supervisor.common.common.service.DataroomService;

@Controller
public class EducationBoardController {

	@Resource(name = "educationEducationBoardService")
	private EducationBoardService educationBoardService;

	@Resource(name = "CommonService")
	private CommonService commonService;
	
	static final String FILE_PATH = "educationBoard";

	// 교육게시판 화면
	@RequestMapping(value = {"/education/education/education/educationBoard.do"})
	public String dataroom(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
		ReturnHashMap resultMap = new ReturnHashMap();
		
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
		
		// 게시판정보 가져오기
		resultMap = educationBoardService.selectBoardInfo(paramMap);
		model.addAttribute("boardInfo", resultMap);

		return "/education/education/education/educationBoard";
	}
	
	// 교육게시판 게시글 리스트 가져오기
	@RequestMapping(value ="/education/education/education/educationBoard/selectBoardList.do")
	public @ResponseBody ReturnHashMap selectBoardList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = educationBoardService.selectBoardList(paramMap);
		
		return resultMap;
	}
	
	// 교육게시판 게시글 상세내용 가져오기
	@RequestMapping(value ="/education/education/education/educationBoard/selectBoardDetail.do")
	public @ResponseBody ReturnHashMap selectBoardDetail(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = educationBoardService.selectBoardDetail(paramMap);
		
		return resultMap;
	}
	
	// 교육게시판 게시글 저장
	@RequestMapping(value ="/education/education/education/educationBoard/saveBoard.do")
	public @ResponseBody ReturnHashMap saveBoard(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = educationBoardService.saveBoard(paramMapList);

		return resultMap;
	}

	// 교육게시판 게시글 삭제
	@RequestMapping(value ="/education/education/education/educationBoard/deleteBoard.do")
	public @ResponseBody ReturnHashMap deleteBoard(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = educationBoardService.deleteBoard(paramMap);
		
		return resultMap;
	}

	// 파일 업로드
	@PostMapping(value ="/education/education/education/educationBoard/uploadFile.do")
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
		
		// 파일저장 폴더: FILE_PATH + boardGb
		resultMap = commonService.uploadFile(file, FILE_PATH + paramMap.get("boardGb").toString() + "/", paramMap.get("fileId").toString());

		return resultMap;
	}
	
}

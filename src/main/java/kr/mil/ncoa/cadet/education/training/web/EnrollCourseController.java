package kr.mil.ncoa.cadet.education.training.web;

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
import kr.mil.ncoa.cadet.education.training.service.EnrollCourseService;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

@Controller
public class EnrollCourseController {

	@Resource(name = "cadetEnrollCourseService")
	private EnrollCourseService enrollCourseService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 과정별 대상자 등록 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/cadet/education/training/enrollCourse.do"})
	public String enrollCourse(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
		
		// 현재 훈련정보
		model.addAttribute("TrainingSchedule", CommonUtil.convertMapToJson( commonService.selectTrainingSchedule(paramMap) ).get("result"));
		
		// 성별 리스트 가져오기(CS180)
		paramMap.put("daeCd", "CS180");
		ReturnHashMap sexCdMap = commonService.selectCommonCodeList(paramMap);
		if (sexCdMap != null && sexCdMap.containsKey("resultList")) {
			model.addAttribute("sexCdList", CommonUtil.convertListToJson( (List<Map<String, Object>>) sexCdMap.get("resultList") ));
		}

		// 선발병과 리스트 가져오기(GC005)
		paramMap.put("daeCd", "GC005");
		ReturnHashMap seonbalByeonggwaMap = commonService.selectCommonCodeList(paramMap);
		if (seonbalByeonggwaMap != null && seonbalByeonggwaMap.containsKey("resultList")) {
			model.addAttribute("seonbalByeonggwaList", CommonUtil.convertListToJson( (List<Map<String, Object>>) seonbalByeonggwaMap.get("resultList") ));
		}

		// 혈액형 리스트 가져오기(CS250)
		paramMap.put("daeCd", "CS250");
		ReturnHashMap hyeolaekTypeMap = commonService.selectCommonCodeList(paramMap);
		if (hyeolaekTypeMap != null && hyeolaekTypeMap.containsKey("resultList")) {
			model.addAttribute("hyeolaekTypeList", CommonUtil.convertListToJson( (List<Map<String, Object>>) hyeolaekTypeMap.get("resultList") ));
		}

		// 군별 리스트 가져오기(CS390)
		paramMap.put("daeCd", "CS390");
		ReturnHashMap gunGbMap = commonService.selectCommonCodeList(paramMap);
		if (gunGbMap != null && gunGbMap.containsKey("resultList")) {
			model.addAttribute("gunGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) gunGbMap.get("resultList") ));
		}

		return "/cadet/education/training/enrollCourse";
	}

	// 훈련일정 리스트 가져오기
	@RequestMapping(value ="/cadet/education/training/enrollCourse/selectTrainingList.do")
	public @ResponseBody ReturnHashMap selectTrainingList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = enrollCourseService.selectTrainingList(paramMap);
		
		return resultMap;
	}

	// 훈련대상자 리스트 가져오기
	@RequestMapping(value ="/cadet/education/training/enrollCourse/selectPersonList.do")
	public @ResponseBody ReturnHashMap selectPersonList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = enrollCourseService.selectPersonList(paramMap);
		
		return resultMap;
	}

	// 훈련대상자 입력기간 여부 가져오기
	@RequestMapping(value ="/cadet/education/training/enrollCourse/selectAllowInput.do")
	public @ResponseBody ReturnHashMap selectAllowInput(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = enrollCourseService.selectAllowInput(paramMap);
		
		return resultMap;
	}

	// 대상자 삭제
	@RequestMapping(value ="/cadet/education/training/enrollCourse/deletePerson.do")
	public @ResponseBody ReturnHashMap deletePerson(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = enrollCourseService.deletePerson(paramMapList);
		
		return resultMap;
	}

	// 대상자 저장
	@RequestMapping(value ="/cadet/education/training/enrollCourse/savePerson.do")
	public @ResponseBody ReturnHashMap saveManual(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = enrollCourseService.savePerson(paramMapList);

		return resultMap;
	}
	
	// 엑셀 업로드
	@PostMapping(value ="/cadet/education/training/enrollCourse/uploadExcel.do")
	public @ResponseBody ReturnHashMap uploadExcel(@RequestPart(value = "jsonData") Map<String, Object> paramMap,
			                                       @RequestPart(value = "file", required = false) MultipartFile file) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = enrollCourseService.uploadExcel(paramMap, file);

		return resultMap;
	}
	
	// 일괄생성
	@RequestMapping(value ="/cadet/education/training/enrollCourse/saveBatch.do")
	public @ResponseBody ReturnHashMap saveBatch(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = enrollCourseService.saveBatch(paramMap);
		
		return resultMap;
	}
}

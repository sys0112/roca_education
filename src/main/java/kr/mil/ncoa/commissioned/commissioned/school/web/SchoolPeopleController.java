package kr.mil.ncoa.commissioned.commissioned.school.web;

import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.com.cmm.util.EgovUserDetailsHelper;

import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;
import kr.mil.ncoa.commissioned.commissioned.school.service.SchoolPeopleService;

@Controller
public class SchoolPeopleController {
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	@Resource(name = "commissionedSchoolPeopleService")
	private SchoolPeopleService schoolPeopleService;
	
	// 학군사관 적부심의 
	@RequestMapping(value ="/commissioned/commissioned/school/schoolPeople.do")
	public String schoolPeople(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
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
		
        return "commissioned/commissioned/school/schoolPeople";
    }

	// 리스트 조회
	@RequestMapping(value ="/commissioned/commissioned/school/schoolPeople/selectList.do")
	public @ResponseBody ReturnHashMap selectList(ParamMap paramMap) {
		System.out.println("전달되는 paramMap: " + paramMap);
		ReturnHashMap resultMap = new ReturnHashMap();
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = schoolPeopleService.selectList(paramMap);
		
		return resultMap;
	}
	// 의견서 작성기간범위 조회
	@RequestMapping(value ="/commissioned/commissioned/school/schoolPeople/selectWriteOpinionRange.do")
	public @ResponseBody ReturnHashMap selectWriteOpinionRange(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		// resultMap = schoolPeople.selectWriteOpinionList(paramMapList);
		return resultMap;
	}

	// 의견서 작성기간 조회
	@RequestMapping(value ="/commissioned/commissioned/school/schoolPeople/selectWriteOpinionDate.do")
	public @ResponseBody ReturnHashMap selectWriteOpinionDate(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		// resultMap = schoolPeople.selectWriteOpinionList(paramMapList);
		return resultMap;
	}
	
	// 삭제 자료조회
	@RequestMapping(value ="/commissioned/commissioned/school/schoolPeople/selectDeleteItem.do")
	public @ResponseBody ReturnHashMap selectDeleteItem(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		// resultMap = schoolPeople.selectWriteOpinionList(paramMapList);
		return resultMap;
	}

	// 삭제 제출내역 조회
	@RequestMapping(value ="/commissioned/commissioned/school/schoolPeople/selectDeleteJejuleItem.do")
	public @ResponseBody ReturnHashMap selectDeleteJejuleItem(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		// resultMap = schoolPeople.selectWriteOpinionList(paramMapList);
		return resultMap;
	}
	
	// 일괄적용 의견서 작성 조회
	@RequestMapping(value ="/commissioned/commissioned/school/schoolPeople/selectBatchApplyWriteOpinion.do")
	public @ResponseBody ReturnHashMap selectBatchApplyWriteOpinion(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");	
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		// resultMap = schoolPeople.selectWriteOpinionList(paramMapList);
		return resultMap;
	}
	
	//일괄적용 제출 조회
	@RequestMapping(value ="/commissioned/commissioned/school/schoolPeople/selectUpdateJejule.do")
	public @ResponseBody ReturnHashMap selectUpdateJejule(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");	
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		// resultMap = schoolPeople.selectWriteOpinionList(paramMapList);
		return resultMap;
	}

	//일괄적용
	@RequestMapping(value ="/commissioned/commissioned/school/schoolPeople/batchApply.do")
	public @ResponseBody ReturnHashMap batchApply(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");	
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		// resultMap = schoolPeople.selectWriteOpinionList(paramMapList);
		return resultMap;
	}
}

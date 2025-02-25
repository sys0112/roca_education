package kr.mil.ncoa.supervisor.system.basicinfo.web;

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
import kr.mil.ncoa.supervisor.system.basicinfo.service.AcademicAffairsTermMngService;

@Controller
public class AcademicAffairsTermMngController {

	@Resource(name = "supervisorAcademicAffairsTermMngService")
	private AcademicAffairsTermMngService academicAffairsTermMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 학사력 달력관리 화면
	@RequestMapping(value = {"/supervisor/system/basicinfo/academicAffairsTermMng.do"})
	public String academicAffairsTermMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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

		return "supervisor/system/basicinfo/academicAffairsTermMng";
	}
	
	// 학사력기간 리스트 가져오기
	@RequestMapping(value ="/supervisor/system/basicinfo/academicAffairsTermMng/selectAffairsTermList.do")
	public @ResponseBody ReturnHashMap selectAffairsTermList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = academicAffairsTermMngService.selectAffairsTermList(paramMap);
		
		return resultMap;
	}

	// 학사력유형 개수 가져오기
	@RequestMapping(value ="/supervisor/system/basicinfo/academicAffairsTermMng/checkHaksaryeokCnt.do")
	public @ResponseBody ReturnHashMap selectHaksaryeokCnt(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = academicAffairsTermMngService.selectHaksaryeokCnt(paramMap);
		
		return resultMap;
	}

	// 학사력유형 리스트 가져오기
	@RequestMapping(value ="/supervisor/system/basicinfo/academicAffairsTermMng/selectHaksaryeokYuhyeongList.do")
	public @ResponseBody ReturnHashMap selectHaksaryeokYuhyeongList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = academicAffairsTermMngService.selectHaksaryeokYuhyeongList(paramMap);
		
		return resultMap;
	}

	// 학사력기간 삭제
	@RequestMapping(value ="/supervisor/system/basicinfo/academicAffairsTermMng/deleteAffairsTerm.do")
	public @ResponseBody ReturnHashMap deleteAffairsTerm(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = academicAffairsTermMngService.deleteAffairsTerm(paramMap);
		
		return resultMap;
	}

	// 학사력기간 저장
	@RequestMapping(value ="/supervisor/system/basicinfo/academicAffairsTermMng/saveAffairsTerm.do")
	public @ResponseBody ReturnHashMap saveAffairsTerm(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = academicAffairsTermMngService.saveAffairsTerm(paramMapList);

		return resultMap;
	}
}

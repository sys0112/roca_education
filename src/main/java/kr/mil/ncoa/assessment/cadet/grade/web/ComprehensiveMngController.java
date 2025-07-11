package kr.mil.ncoa.assessment.cadet.grade.web;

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
import kr.mil.ncoa.assessment.cadet.grade.service.ComprehensiveMngService;

@Controller
public class ComprehensiveMngController {

	@Resource(name = "assessmentComprehensiveMngService")
	private ComprehensiveMngService ComprehensiveMngService;
	
	@Resource(name = "CommonService")
	private CommonService commonService;

	// 공통코드관리 화면
	@RequestMapping(value = {"/assessment/cadet/grade/comprehensiveMng.do"})
	public String comprehensiveMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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

		return "assessment/cadet/grade/comprehensiveMng";
	}
	
	// 임관종합평가 과목 리스트 가져오기
	@RequestMapping(value ="/assessment/cadet/grade/comprehensiveMng/selectCodeList1.do")
	public @ResponseBody ReturnHashMap selectCodeList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = ComprehensiveMngService.selectCodeList(paramMap);
		
		return resultMap;
	}
	
	// 임관종합평가 과목 리스트 가져오기
	@RequestMapping(value ="/assessment/cadet/grade/comprehensiveMng/selectCodeList2.do")
	public @ResponseBody ReturnHashMap selectCodeList2(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = ComprehensiveMngService.selectCodeList2(paramMap);
		
		return resultMap;
	}
	
	// 대대별 평가대상 리스트 가져오기
	@RequestMapping(value ="/assessment/cadet/grade/comprehensiveMng/selectCodeList3.do")
	public @ResponseBody ReturnHashMap selectDetailCodeList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = ComprehensiveMngService.selectCodeList3(paramMap);
		
		return resultMap;
	}
	
	// 과목 셀렉트 박스 생성
	@RequestMapping(value ="/assessment/cadet/grade/makeGunsaModal/selectGwamokList.do")
	public @ResponseBody ReturnHashMap selectGwamokList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = ComprehensiveMngService.selectGwamokList(paramMap);
		
		return resultMap;
	}
	
	// 임관대상 상태 체크 확인
	@RequestMapping(value ="/assessment/cadet/grade/comprehensiveMng/daesangjaCheck.do")
	public @ResponseBody ReturnHashMap daesangjaCheck(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = ComprehensiveMngService.daesangjaCheck(paramMap);
		
		return resultMap;
	}

	// 훈련과제 셀렉트 박스 생성
	@RequestMapping(value ="/assessment/cadet/grade/makeGunsaModal/selectSebuGwajeList.do")
	public @ResponseBody ReturnHashMap selectSebuGwajeList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = ComprehensiveMngService.selectSebuGwajeList(paramMap);
		
		return resultMap;
	}

	// 대상자 생성 제출
	@RequestMapping(value ="/assessment/cadet/grade/comprehensiveMng/imgwanJechul.do")
	public @ResponseBody ReturnHashMap imgwanJechul(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = ComprehensiveMngService.imgwanJechul(paramMap);
		
		return resultMap;
	}
	
	// 임관 대상자 확정
	@RequestMapping(value ="/assessment/cadet/grade/comprehensiveMng/addHwakJeong1.do")
	public @ResponseBody ReturnHashMap addHwakJeong1(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = ComprehensiveMngService.addHwakJeong1(paramMap);
		
		return resultMap;
	}
	
	// 임관 대상자 확정 취소
	@RequestMapping(value ="/assessment/cadet/grade/comprehensiveMng/deleteHwakJeong1.do")
	public @ResponseBody ReturnHashMap deleteHwakJeong1(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = ComprehensiveMngService.deleteHwakJeong1(paramMap);
		
		return resultMap;
	}
	// 대분류코드 삭제
	@RequestMapping(value ="/assessment/cadet/grade/comprehensiveMng/deleteCode.do")
	public @ResponseBody ReturnHashMap deleteCode(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = ComprehensiveMngService.deleteCode(paramMap);
		
		return resultMap;
	}

	// 대분류코드 저장
	@RequestMapping(value ="/assessment/cadet/grade/comprehensiveMng/saveCode.do")
	public @ResponseBody ReturnHashMap saveCode(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = ComprehensiveMngService.saveCode(paramMapList);

		return resultMap;
	}

	// 소분류코드 삭제
	@RequestMapping(value ="/assessment/cadet/grade/comprehensiveMng/deleteDetailCode.do")
	public @ResponseBody ReturnHashMap deleteDetailCode(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = ComprehensiveMngService.deleteDetailCode(paramMap);
		
		return resultMap;
	}

	// 소분류코드 저장
	@RequestMapping(value ="/assessment/cadet/grade/comprehensiveMng/saveDetailCode.do")
	public @ResponseBody ReturnHashMap saveDetailCode(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = ComprehensiveMngService.saveDetailCode(paramMapList);

		return resultMap;
	}
	
}

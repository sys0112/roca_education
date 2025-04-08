package kr.mil.ncoa.commissioned.commissioned.commissioned.web;

import java.util.HashMap;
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
import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.commissioned.commissioned.commissioned.service.PeopleMngedService;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

@Controller
public class PeopleMngedController {
	
	@Resource(name = "commissionedPeopleMngedService")
	private PeopleMngedService peopleMngedService;
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	// 임관지원 연명부 화면 
	@SuppressWarnings("unchecked")
	@RequestMapping(value ="/commissioned/commissioned/commissioned/peopleMng.do")
	public String PeopleMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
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
		
		// 권역구분 리스트 가져오기(RA010)
		paramMap.put("daeCd", "RA010");
		paramMap.put("sayongYn", "Y");
		ReturnHashMap gwonyeokGbMap = commonService.selectCommonCodeList(paramMap);
		if (gwonyeokGbMap != null && gwonyeokGbMap.containsKey("resultList")) {
			model.addAttribute("gwonyeokGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) gwonyeokGbMap.get("resultList") ));
		}
		
		// 최종임관여부 리스트 가져오기(DC060)
		paramMap.put("daeCd", "DC060");
		paramMap.put("sayongYn", "Y");
		paramMap.put("item02", "Y");
		ReturnHashMap gyeolgwaGbMap = commonService.selectCommonCodeList(paramMap);
		if (gyeolgwaGbMap != null && gyeolgwaGbMap.containsKey("resultList")) {
			model.addAttribute("gyeolgwaGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) gyeolgwaGbMap.get("resultList") ));
		}
		
        return "commissioned/commissioned/commissioned/peopleMnged";
    }
	
	// 임관성적 리스트 가져오기
	@RequestMapping(value ="/commissioned/commissioned/commissioned/peopleMng/selectImgwanList.do")
	public @ResponseBody ReturnHashMap selectImgwanList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = peopleMngedService.selectImgwanList(paramMap);
		
		return resultMap;
	}
	
	// 대상자 생성 전 체크 
	@RequestMapping(value ="/commissioned/commissioned/commissioned/peopleMng/checkImgwan.do")
	public @ResponseBody ReturnHashMap checkImgwan(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = peopleMngedService.checkImgwan(paramMap);
		
		return resultMap;
	}
	
	// 대상자 생성 
	@RequestMapping(value ="/commissioned/commissioned/commissioned/peopleMng/createImgwan.do")
	public @ResponseBody ReturnHashMap createImgwan(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = peopleMngedService.createImgwan(paramMap);
		
		return resultMap;
	}
	
	// 임관성적반영 전 체크 
	@RequestMapping(value ="/commissioned/commissioned/commissioned/peopleMng/checkImgwanseongjeok.do")
	public @ResponseBody ReturnHashMap checkImgwanseongjeok(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = peopleMngedService.checkImgwanseongjeok(paramMap);
		
		return resultMap;
	}
	
	// 임관성적반영
	@RequestMapping(value ="/commissioned/commissioned/commissioned/peopleMng/createImgwanseongjeok.do")
	public @ResponseBody ReturnHashMap createImgwanseongjeok(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = peopleMngedService.createImgwanseongjeok(paramMap);
		
		return resultMap;
	}
	
	// 임관종합평가 반영 전 체크 
	@RequestMapping(value ="/commissioned/commissioned/commissioned/peopleMng/checkImgwanRst.do")
	public @ResponseBody ReturnHashMap checkImgwanRst(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = peopleMngedService.checkImgwanRst(paramMap);
		
		return resultMap;
	}
	
	// 임관종합평가 반영 
	@RequestMapping(value ="/commissioned/commissioned/commissioned/peopleMng/createImgwanRst.do")
	public @ResponseBody ReturnHashMap createImgwanRst(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = peopleMngedService.createImgwanRst(paramMap);
		
		return resultMap;
	}
	
	// 임관대상자 저장
	@RequestMapping(value ="/commissioned/commissioned/commissioned/peopleMng/savePeopleMng.do")
	public @ResponseBody ReturnHashMap savePeopleMng(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}

		resultMap = peopleMngedService.savePeopleMng(paramMapList);

		return resultMap;
	}
}

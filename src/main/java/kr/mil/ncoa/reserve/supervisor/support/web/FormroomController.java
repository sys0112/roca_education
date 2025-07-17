package kr.mil.ncoa.reserve.supervisor.support.web;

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
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;
import kr.mil.ncoa.reserve.supervisor.support.service.*;

@Controller
public class FormroomController {
	@Resource(name = "reserveFormroomService")
	private FormroomService FormroomService;
	
	@Resource(name = "reserveChargeService")
	private ChargeService ChargeService;
	
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	// 요금정산 화면 
	@SuppressWarnings("unchecked")
	@RequestMapping(value ="/reserve/supervisor/support/formroom.do")
	public String commissionedList(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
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
		
		// 판정구분 리스트 가져오기(RA010)
//		paramMap.put("daeCd", "MA110");
//		paramMap.put("sayongYn", "Y");
		ReturnHashMap geonmulGbMap = ChargeService.selectSGeonmulCdList(paramMap);
		if (geonmulGbMap != null && geonmulGbMap.containsKey("resultList")) {
			model.addAttribute("geonmulGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) geonmulGbMap.get("resultList") ));
		}
		
        return "reserve/supervisor/support/formroom";
    }
	
	// 숙소배정 폼 리스트 가져오기 
	@RequestMapping(value ="/reserve/supervisor/support/formroom/selectForm1.do")
	public @ResponseBody ReturnHashMap selectForm1(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = FormroomService.selectForm1(paramMap);
		
		return resultMap;
	}
}

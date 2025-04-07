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
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

import kr.mil.ncoa.commissioned.commissioned.commissioned.service.GradeMngService;

@Controller
public class GradeMngController {
	
	@Resource(name = "commissionedGradeMngService")
	private GradeMngService gradeMngService;
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	// 임관성적관리 화면 
	@SuppressWarnings("unchecked")
	@RequestMapping(value ="/commissioned/commissioned/commissioned/gradeMng.do")
	public String registerTask(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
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
		
		// 권역구분 리스트 가져오기(AA040)
		paramMap.put("daeCd", "RA010");
		paramMap.put("sayongYn", "Y");
		ReturnHashMap gwonyeokGbMap = commonService.selectCommonCodeList(paramMap);
		if (gwonyeokGbMap != null && gwonyeokGbMap.containsKey("resultList")) {
			model.addAttribute("gwonyeokGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) gwonyeokGbMap.get("resultList") ));
		}
		
        return "commissioned/commissioned/commissioned/gradeMng";
    }
	
	// 임관성적 리스트 가져오기
	@RequestMapping(value ="/commissioned/commissioned/commissioned/gradeMng/selectImgwanList.do")
	public @ResponseBody ReturnHashMap selectSubjectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = gradeMngService.selectImgwanList(paramMap);
		
		return resultMap;
	}

}

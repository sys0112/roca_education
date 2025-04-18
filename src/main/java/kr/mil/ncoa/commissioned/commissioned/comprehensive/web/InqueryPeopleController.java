package kr.mil.ncoa.commissioned.commissioned.comprehensive.web;

import java.util.ArrayList;
import java.util.HashMap;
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

import kr.mil.ncoa.commissioned.commissioned.comprehensive.service.SubjectMngService;

@Controller
public class InqueryPeopleController {

	@Resource(name = "CommonService")
	private CommonService commonService;
	
	//평가과목 관리 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/commissioned/commissioned/comprehensive/inqueryPeople.do"})
	public String registerChecklist(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
		
		// 판정방법 리스트 가져오기(CS180)
		paramMap.put("daeCd", "CS180");
		paramMap.put("sayongYn", "Y");
		ReturnHashMap sSexCdListMap = commonService.selectCommonCodeList(paramMap);
		System.out.println("sSexCdListMap : " + sSexCdListMap.toString());
		if (sSexCdListMap != null && sSexCdListMap.containsKey("resultList")) {
			List<Map<String, Object>> resultList = (List<Map<String, Object>>) sSexCdListMap.get("resultList");

			// "전체" 항목 추가
			Map<String, Object> allOption = new HashMap<>();
			allOption.put("code", "");
			allOption.put("name", "전체");
			allOption.put("shortName", "전체");
			resultList.add(0, allOption); // 맨 앞에 삽입

			// 다시 model에 셋팅
			model.addAttribute("s_sexCdList", CommonUtil.convertListToJson(resultList));
		}
		
		return "/commissioned/commissioned/comprehensive/inqueryPeople";
	}
}

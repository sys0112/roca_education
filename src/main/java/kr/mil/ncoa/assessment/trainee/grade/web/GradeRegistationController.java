package kr.mil.ncoa.assessment.trainee.grade.web;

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
import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

@Controller
public class GradeRegistationController {
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	// 성적등록 화면
	@RequestMapping(value ="/assessment/trainee/grade/gradeRegistation.do")
	public String GradeRegistation(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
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
        
        return "assessment/trainee/grade/gradeRegistation";
    }
	
	// 엑셀 업로드
	@PostMapping(value ="/assessment/trainee/grade/gradeRegistation/uploadExcel.do")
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
		for (Map.Entry<String, Object> entry : paramMap.entrySet()) {
		    System.out.println(" - " + entry.getKey() + " = " + entry.getValue());
		}
		//resultMap = enrollCourseService.uploadExcel(paramMap, file);

		return resultMap;
	}
}

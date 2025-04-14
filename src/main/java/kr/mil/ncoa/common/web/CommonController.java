package kr.mil.ncoa.common.web;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.com.cmm.service.EgovFileMngService;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

@Controller
public class CommonController {

	@Resource(name = "CommonService")
	private CommonService commonService;

    @Resource(name = "EgovFileMngService")
    private EgovFileMngService fileService;

	// 공통코드 리스트 가져오기
	@RequestMapping(value ="/common/selectCommonCodeList.do")
	public @ResponseBody ReturnHashMap selectCommonCodeList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = commonService.selectCommonCodeList(paramMap);
		
		return resultMap;
	}
	
	// 대대 리스트 가져오기
	@RequestMapping(value ="/common/selectNdaeCodeList.do")
	public @ResponseBody ReturnHashMap selectNdaeCodeList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = commonService.selectNdaeCodeList(paramMap);
		
		return resultMap;
	}

	// 사용자 리스트 가져오기
	@RequestMapping(value ="/common/selectUserList.do")
	public @ResponseBody ReturnHashMap selectUserList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = commonService.selectUserList(paramMap);
		
		return resultMap;
	}

	// 교육장비/교보재 리스트 가져오기
	@RequestMapping(value ="/common/selectEducationalEquipmentList.do")
	public @ResponseBody ReturnHashMap selectEducationalEquipmentList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = commonService.selectEducationalEquipmentList(paramMap);
		
		return resultMap;
	}

	// 훈련별 개설과목 리스트 가져오기
	@RequestMapping(value ="/common/selectTrainingSubjectList.do")
	public @ResponseBody ReturnHashMap selectTrainingSubjectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = commonService.selectTrainingSubjectList(paramMap);
		
		return resultMap;
	}

	// 교범 리스트 가져오기
	@RequestMapping(value ="/common/selectManualList.do")
	public @ResponseBody ReturnHashMap selectManualList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = commonService.selectManualList(paramMap);
		
		return resultMap;
	}

	// 후보생 리스트 가져오기
	@RequestMapping(value ="/common/selectCadetList.do")
	public @ResponseBody ReturnHashMap selectCadetList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = commonService.selectCadetList(paramMap);
		
		return resultMap;
	}

	// 학군단 리스트 가져오기
	@RequestMapping(value ="/common/selectRntcList.do")
	public @ResponseBody ReturnHashMap selectRntcList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = commonService.selectRntcList(paramMap);
		
		return resultMap;
	}

	// 분리학군단 리스트 가져오기
	@RequestMapping(value ="/common/selectRntcSubList.do")
	public @ResponseBody ReturnHashMap selectRntcSubList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = commonService.selectRntcSubList(paramMap);
		
		return resultMap;
	}

	// 현재 훈련정보 가져오기
	@RequestMapping(value ="/common/selectTrainingSchedule.do")
	public @ResponseBody ReturnHashMap selectTrainingSchedule(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = commonService.selectTrainingSchedule(paramMap);
		
		return resultMap;
	}

	// 학군단 현재 훈련정보 가져오기
	@RequestMapping(value ="/common/selectTrainingScheduleRntc.do")
	public @ResponseBody ReturnHashMap selectTrainingScheduleRntc(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = commonService.selectTrainingScheduleRntc(paramMap);
		
		return resultMap;
	}

	// 대대 리스트 가져오기
	@RequestMapping(value ="/common/selectDaedaeList.do")
	public @ResponseBody ReturnHashMap selectDaedaeList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = commonService.selectDaedaeList(paramMap);
		
		return resultMap;
	}

	// 중대 리스트 가져오기
	@RequestMapping(value ="/common/selectJungdaeList.do")
	public @ResponseBody ReturnHashMap selectJungdaeList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = commonService.selectJungdaeList(paramMap);
		
		return resultMap;
	}

	// 대대 리스트 가져오기(대대 검색 팝업창)(소대 선택용)
	@RequestMapping(value ="/common/selectSodaeList.do")
	public @ResponseBody ReturnHashMap selectSodaeList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = commonService.selectSodaeList(paramMap);
		
		return resultMap;
	}

	// 엑셀 사용용도 저장
	@RequestMapping(value ="/common/saveExcelPurpose.do")
	public @ResponseBody ReturnHashMap saveExcelPurpose(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = commonService.saveExcelPurpose(paramMap);
		
		return resultMap;
	}

	// 첨부파일 리스트 가져오기
	@RequestMapping(value ="/common/selectFileList.do")
	public @ResponseBody ReturnHashMap selectFileList(ParamMap paramMap) throws Exception {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		FileVO fvo = new FileVO();
		fvo.setAtchFileId(paramMap.get("fileId").toString());
		List<FileVO> resultList = fileService.selectFileInfs(fvo);

		resultMap.put("resultList", resultList);
		
		return resultMap;
	}

}

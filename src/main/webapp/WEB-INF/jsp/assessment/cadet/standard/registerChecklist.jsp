<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<%-- 오늘날짜 yyyy-MM-dd --%>
<c:set var="now" value="<%=new java.util.Date() %>"/>
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd"/>
</c:set>

<div class="page-content" id="assessmentRegisterChecklist" style="padding: 0.25rem 3px 3px 3px">
	<!--breadcrumb-->
	<div class="page-breadcrumb d-none d-sm-flex align-items-center mb-1">
		<div class="">
			<nav aria-label="breadcrumb">
				<ol class="breadcrumb mb-0 p-0">
					<li class="breadcrumb-item" style="font-size: 14px;"><i class="bx bx-home-alt"></i></li>
					<li class="breadcrumb-item" style="font-size: 14px;">${menuInfo.menuNm1}</li>
					<li class="breadcrumb-item" style="font-size: 14px;">${menuInfo.menuNm2}</li>
					<li class="breadcrumb-item" style="font-size: 14px;">${menuInfo.menuNm3}</li>
					<li class="breadcrumb-item" style="font-size: 14px;">${menuInfo.menuNm}</li>
				</ol>
			</nav>
		</div>
	</div>
	<!--end breadcrumb-->

	<!-- 검색 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center">
				<div class="col-sm-1">
					<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="기수 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_hunryeonGb" id="s_hunryeonGb" title="교육대 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_jungdaeCd" id="s_jungdaeCd" title="중대 선택"></select>
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnExcel01"><i class="bx bx-spreadsheet"></i>엑셀</button>									
				</div>
			</div>
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-4">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">과정별 평가과목</div>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12 d-flex" id="assessmentRegisterChecklist-myContainer01">
							<div id="assessmentRegisterChecklist-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-8">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">세부과제 목록</div>
						</div>
						<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="row">
							<div class="col-sm-12" id="assessmentRegisterChecklist-myContainer02">
								<div id="assessmentRegisterChecklist-myGrid02" class="slick-container alpine-theme"></div>
							</div>
						</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">세부과제 상세내역</div>
						</div>
						<div class="col-sm-6 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd02"><i class="bx bx-book-add"></i>신규</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>저장</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete02"><i class="bx bx-eraser"></i>삭제</button>									
						</div>
					</div>
					<!-- 그리드와 동기화할 폼 영역 -->
					<div class="row align-items-center" id="detailArea">
						<form class="col-sm-12" name="detailForm" id="detailForm">
							<input type="hidden" name="id" id="id" />
							<input type="hidden" name="stat" id="stat" />
							<!-- SQL 모든 컬럼 존재해야 함 -->
							<input type="hidden" name="nyeondo" id="nyeondo" />
							<input type="hidden" name="gwajeongGb" id="gwajeongGb" />
							<input type="hidden" name="chasu" id="chasu" />
							<input type="hidden" name="gwamokCd" id="gwamokCd" />
							<input type="hidden" name="gwajeCd" id="gwajeCd" />
							<input type="hidden" name="jungdaeCd" id="jungdaeCd" />
							<table class="table table-bordered border-secondary-subtle text-center align-middle">
								<tr>
									<td class="table-primary">세부과제코드</td>
									<td>
										<input type="text" class="form-control form-control-sm num-only text-center" name="sebuGwajeCd" id="sebuGwajeCd" readonly />
									</td>
									<td class="table-primary">*과제번호</td>
									<td>
										<input class="form-control form-control-sm" name="sebuGwajeNo" id="sebuGwajeNo" onChange="assessmentRegisterChecklist.detailFormChange(this);" />
									</td>
									<td class="table-primary">교육시간</td>
									<td>
										<input type="text" class="form-control form-control-sm num-only text-center" name="gyoyukTime" id="gyoyukTime" onChange="assessmentRegisterChecklist.detailFormChange(this);" />
									</td>
								</tr>
								<tr>
									<td class="table-primary">*세부과제명</td>
									<td colspan="3">
										<input type="text" class="form-control form-control-sm" name="sebuGwajeNm" id="sebuGwajeNm" onChange="assessmentRegisterChecklist.detailFormChange(this);" />
									</td>
									<td class="table-primary">*평가배점</td>
									<td>
										<input type="text" class="form-control form-control-sm num-dot text-end" name="baejeom" id="baejeom" onChange="assessmentRegisterChecklist.detailFormChange(this);" />
									</td>
								</tr>
								<tr>
									<td class="table-primary">과제특성</td>
									<td colspan="5" class="text-start">
										<c:forEach var="item" items="${gwajeTeukseongList}">
										<input type="checkbox" class="form-check-input" name="gwajeTeukseong" id="gwajeTeukseong${item.code}" value="${item.code}" onChange="assessmentRegisterChecklist.detailFormChange(this);" />
										<label class="form-check-label" for="gwajeTeukseong${item.code}">${item.name}&nbsp;&nbsp;</label>
										</c:forEach>
									</td>
								</tr>
								<tr>
									<td class="table-primary">*입력방법</td>
									<td>
										<select class="form-select form-select-sm" name="inputMethod" id="inputMethod" onChange="assessmentRegisterChecklist.detailFormChange(this);"></select>
									</td>
									<td class="table-primary">*평가방법</td>
									<td class="text-start">
										<c:forEach var="item" items="${pyeonggaMethodList}">
										<input type="radio" class="form-check-input" name="pyeonggaMethod" id="pyeonggaMethod${item.code}" value="${item.code}" onChange="assessmentRegisterChecklist.detailFormChange(this);" />
										<label class="form-check-label" for="pyeonggaMethod${item.code}">${item.name}&nbsp;&nbsp;</label>
										</c:forEach>
									</td>
									<td class="table-primary">평가구분</td>
									<td>
										<select class="form-select form-select-sm" name="pyeonggaGb" id="pyeonggaGb" onChange="assessmentRegisterChecklist.detailFormChange(this);"></select>
									</td>
								</tr>
								<tr>
									<td class="table-primary">가감점사용</td>
									<td>
										<select class="form-select form-select-sm" name="gamjeomYn" id="gamjeomYn" onChange="assessmentRegisterChecklist.detailFormChange(this);">
											<option value="Y">사용</option>
											<option value="N">미사용</option>
										</select>
									</td>
									<td class="table-primary">가감점방식</td>
									<td class="text-start">
										<c:forEach var="item" items="${gamjeomTypeList}">
										<input type="radio" class="form-check-input" name="gamjeomType" id="gamjeomType${item.code}" value="${item.code}" data-shortName="${item.shortName}" onChange="assessmentRegisterChecklist.detailFormChange(this);" />
										<label class="form-check-label" for="gamjeomType${item.code}">${item.name}&nbsp;&nbsp;</label>
										</c:forEach>
									</td>
									<td class="table-primary">
										<span id="s_title"></span>
									</td>
									<td>
										<input type="text" class="form-control form-control-sm num-dot text-center" name="gamjeomJeomsu" id="gamjeomJeomsu" onChange="assessmentRegisterChecklist.detailFormChange(this);" />
									</td>
								</tr>
								<tr>
									<td class="table-primary">*평가내용</td>
									<td colspan="7">
										<textarea class="form-control form-control-sm" name="pyeonggaNaeyong" id="pyeonggaNaeyong" rows="2" onChange="assessmentRegisterChecklist.detailFormChange(this);"></textarea>
									</td>
								</tr>
								<tr>
									<td class="table-primary">평가기준<br/>(부사관후보생<br/>공개용)</td>
									<td colspan="7">
										<textarea class="form-control form-control-sm" name="pyeonggaNaeyong2" id="pyeonggaNaeyong2" rows="2" onChange="assessmentRegisterChecklist.detailFormChange(this);"></textarea>
									</td>
								</tr>
							</table>
						</form>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">평가 등급 및 기준범위</div>
						</div>
						<div class="col-sm-5 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd03"><i class="bx bx-plus"></i>행추가</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete03"><i class="bx bx-minus"></i>행삭제</button>									
						</div>
						<div class="col-sm text-end" id="rowCnt03">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="row">
							<div class="col-sm-12" id="assessmentRegisterChecklist-myContainer03">
								<div id="assessmentRegisterChecklist-myGrid03" class="slick-container alpine-theme"></div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>		
</div>

<script>
/* jshint esversion : 6 */
//==================================================
// DOMContentLoaded
//==================================================
$(document).ready(function() {
	//---------------------------------------------------
	// 메뉴정보 설정
	//---------------------------------------------------
	assessmentRegisterChecklist.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#assessmentRegisterChecklist').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentRegisterChecklist').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#assessmentRegisterChecklist').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentRegisterChecklist').find("#s_gwajeongGb").val()
			});
    	}
	});
	// 교육대
    $('#assessmentRegisterChecklist').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "교육대 선택"
	});

	//---------------------------------------------------
	// Form select 설정
	//---------------------------------------------------
	// 입력방법
    $('#assessmentRegisterChecklist').find('#detailForm').find('#inputMethod').setCommonCodeList({
         daeCd       : 'AA030'
        ,sayongYn    : 'Y'
	});
	// 평가구분
    $('#assessmentRegisterChecklist').find('#detailForm').find('#pyeonggaGb').setCommonCodeList({
         daeCd       : 'AA050'
        ,sayongYn    : 'Y'
	});
	
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	assessmentRegisterChecklist.pyeonggaMethodList = ${pyeonggaMethodList};	// 평가방법

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentRegisterChecklist.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 연도 변경
	$('#assessmentRegisterChecklist').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentRegisterChecklist').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentRegisterChecklist').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentRegisterChecklist').find("#s_gwajeongGb").val()
		});
	});
	// 검색조건: 과정구분 변경
	$('#assessmentRegisterChecklist').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentRegisterChecklist').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentRegisterChecklist').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentRegisterChecklist').find("#s_gwajeongGb").val()
		});
	});
 	// 검색조건: 교육대 변경
    $('#assessmentRegisterChecklist').find("#s_hunryeonGb").on("change", function(e) {
		// 중대 select 설정
	    $('#assessmentRegisterChecklist').find('#s_jungdaeCd').setCommonCodeList({
	    	 daeCd       : 'EE160'
	    	,sayongYn	 : 'Y'
	        ,item01      : $('#assessmentRegisterChecklist').find("#s_hunryeonGb").val()
	        ,optionLabel : "중대 선택"
		});
	});

	// 조회
	$('#assessmentRegisterChecklist').find("#btnSelect01").on("click", function() {
		assessmentRegisterChecklist.selectList01();
	});
	// 엑셀
	$('#assessmentRegisterChecklist').find("#btnExcel01").on("click", function() {
		assessmentRegisterChecklist.excel01();
	});
	// 신규
	$('#assessmentRegisterChecklist').find("#btnAdd02").on("click", function() {
		assessmentRegisterChecklist.rowAdd02();
	});
	// 저장
	$('#assessmentRegisterChecklist').find("#btnSave02").on("click", function() {
		assessmentRegisterChecklist.dataSave02();
	});
	// 삭제
	$('#assessmentRegisterChecklist').find("#btnDelete02").on("click", function() {
		assessmentRegisterChecklist.rowDelete02();
	});
	// 행추가
	$('#assessmentRegisterChecklist').find("#btnAdd03").on("click", function() {
		assessmentRegisterChecklist.rowAdd03();
	});
	// 행삭제
	$('#assessmentRegisterChecklist').find("#btnDelete03").on("click", function() {
		assessmentRegisterChecklist.rowDelete03();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//assessmentRegisterChecklist.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var assessmentRegisterChecklist = {
	//---------------------------------------------------
	// 페이지 변수
	//---------------------------------------------------
	menuInfo : null,
	resizer01 : null,
	resizer02 : null,
	resizer03 : null,
	grid01 : null,
	grid02 : null,
	grid03 : null,
	dataView01 : null,
	dataView02 : null,
	dataView03 : null,
	data01 : {},
	data02 : {},
	data03 : {},
	columns01 : [],
	columns02 : [],
	columns03 : [],
	options01 : {
		editable: false,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	options02 : {
		editable: false,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	options03 : {
		editable: true,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	// 그리드 SelectBox 목록 저장할 변수
	pyeonggaMethodList : [],

	//---------------------------------------------------
	// Form 요소 변경사항 그리드에 반영
	//---------------------------------------------------
	formDataToGrid : function() {
		// 해당 데이터의 stat="R" 이면 "U"로 변경
		if ($('#assessmentRegisterChecklist').find('#detailForm').find('#stat').val() == "R") $('#assessmentRegisterChecklist').find('#detailForm').find('#stat').val('U');

		assessmentRegisterChecklist.dataView02.updateItem($('#assessmentRegisterChecklist').find('#detailForm').find('#id').val() , $('#assessmentRegisterChecklist').find('#detailForm').serializeFormData());
		assessmentRegisterChecklist.grid02.render();
	},
		
	//---------------------------------------------------
	// Detail Form 변경시 처리 
	//---------------------------------------------------
	detailFormChange : function(el) {
		var form = $('#assessmentRegisterChecklist').find('#detailForm')[0];
		
		// 입력방법
		if (el.name == "inputMethod") {
			assessmentRegisterChecklist.setRank();
		}
		// 평가방법
		if (el.name == "pyeonggaMethod") {
			// 상대평가(02)인 경우 입력방법 등급입력(02)으로 설정
			if (el.value == "02") $(form).find('#inputMethod').val("02");
		}
		// 가감점사용
		if (el.name == "gamjeomYn") {
			// 사용여부에 따라 가감점타입,감점점수 활성화여부 설정
			if (el.value == "Y") {
				$(form).find('input:radio[name=gamjeomType]').attr("disabled", false);
				$(form).find('#gamjeomJeomsu').attr("readonly", false);
			} else {
				$(form).find('input:radio[name=gamjeomType]').attr("disabled", true);
				$(form).find('#gamjeomJeomsu').attr("readonly", true);
			}
		}
		// 가감점방식
		if (el.name == "gamjeomType") {
			// 감점점수 타이틀 설정
			assessmentRegisterChecklist.setGamjeom();
			// 감점점수 기본값 설정
			if (el.value == "01") {
				$(form).find('#gamjeomJeomsu').val("10");
			} else {
				$(form).find('#gamjeomJeomsu').val("0");
			}
		}
		// 감점점수
		if (el.name == "gamjeomJeomsu") {
			// 가감점사용인 경우
			if ($(form).find('#gamjeomYn').val() == "Y") {
				// 가감점방식: 비율(01)
				if ($(form).find('input[name=gamjeomType]:checked').val() == "01") {
					if (parseFloat($(form).find('#gamjeomJeomsu').val()) > 10) {
						warningModal.show("확인", "가감점은 평가배점의 10%까지만 부여할 수 있습니다.");
						$("#warningModal").find(".confirm").off("click").on("click", function() {
							$(form).find('#gamjeomJeomsu').focus();
						});
						return;
					}
				} else {
					// 가감점방식: 점수(02)
					if (parseFloat($(form).find('#gamjeomJeomsu').val()) > (parseFloat($(form).find('#baejeom').val()) * 0.1)) {
						warningModal.show("확인", "가감점은 평가배점의 10%까지만 부여할 수 있습니다.");
						$("#warningModal").find(".confirm").off("click").on("click", function() {
							$(form).find('#gamjeomJeomsu').focus();
						});
						return;
					}
				}				
			}
		}
		
		// Form 요소 변경사항 그리드에 반영
		assessmentRegisterChecklist.formDataToGrid();
	},

	//---------------------------------------------------
	// 등급 설정 
	//---------------------------------------------------
	setRank : function() {
		var form = $('#assessmentRegisterChecklist').find('#detailForm');
		
		// 입력방법: 점수입력 or 값 없는 경우
		if ($(form).find('#inputMethod').val() == "01" || $(form).find('#inputMethod').val() == "") {
			// 평가 등급 및 기준범위 영역 비활성화
			$('#assessmentRegisterChecklist').find('#btnAdd03').attr("disabled", true);
			$('#assessmentRegisterChecklist').find('#btnDelete03').attr("disabled", true);
			assessmentRegisterChecklist.grid03.setOptions({ editable:false });
		} else {
			// 그리드01의 현재Row 판정방법
			var activeRow01 = assessmentRegisterChecklist.grid01.activeRow;

			if (assessmentRegisterChecklist.grid01.data.items[activeRow01].panjeongMethod == "02") {
				// 평가 등급 및 기준범위 영역 비활성화
				$('#assessmentRegisterChecklist').find('#btnAdd03').attr("disabled", true);
				$('#assessmentRegisterChecklist').find('#btnDelete03').attr("disabled", true);
				assessmentRegisterChecklist.grid03.setOptions({ editable:false });
			} else {
				// 평가 등급 및 기준범위 영역 활성화
				$('#assessmentRegisterChecklist').find('#btnAdd03').attr("disabled", false);
				$('#assessmentRegisterChecklist').find('#btnDelete03').attr("disabled", false);
				assessmentRegisterChecklist.grid03.setOptions({ editable:true });
				
				// 입력방법에 따라 그리드03 컬럼 Visible 설정
				var columns03 = [
				  	{id: "no"			,name: "No."		,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
				  	{id: "rankCd"		,name: "등급코드"		,field: "rankCd"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
				  	{id: "rankNm"		,name: "등급명"		,field: "rankNm"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
				  	{id: "gijunUp"		,name: "이상"			,field: "gijunUp"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
				  	{id: "gijunDown"	,name: "이하"			,field: "gijunDown"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
				  	{id: "rankNaeyong"	,name: "등급별 평가기준"	,field: "rankNaeyong"	,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
				  	{id: "baejeomBiyul"	,name: "배점비율"		,field: "baejeomBiyul"	,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Float	,inputFormat: "num-dot"},
				];
				if ($(form).find('#inputMethod').val() == "02") {
					// 입력방법: 등급입력(02)인 경우 '이상','이하' 컬럼 숨기기
					columns03 = [
					  	{id: "no"			,name: "No."		,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
					  	{id: "rankCd"		,name: "등급코드"		,field: "rankCd"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
					  	{id: "rankNm"		,name: "등급명"		,field: "rankNm"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
					  	{id: "rankNaeyong"	,name: "등급별 평가기준"	,field: "rankNaeyong"	,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
					  	{id: "baejeomBiyul"	,name: "배점비율"		,field: "baejeomBiyul"	,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Float	,inputFormat: "num-dot"},
					];
				}
				assessmentRegisterChecklist.grid03.setColumns(columns03);
			}
		}
	},
	
	//---------------------------------------------------
	// 감점점수 타이틀 설정 
	//---------------------------------------------------
	setGamjeom : function() {
		var form = $('#assessmentRegisterChecklist').find('#detailForm');
		
		if ($(form).find("input[name=gamjeomType]:checked")[0]) {
			$(form).find("#s_title").text($(form).find("input[name=gamjeomType]:checked")[0].dataset.shortname);
		}
	},
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		assessmentRegisterChecklist.initGrid01();
		assessmentRegisterChecklist.initGrid02();
		assessmentRegisterChecklist.initGrid03();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (assessmentRegisterChecklist.dataView01) assessmentRegisterChecklist.dataView01.destroy();
		if (assessmentRegisterChecklist.grid01) assessmentRegisterChecklist.grid01.destroy();

		assessmentRegisterChecklist.columns01 = [
		  	{id: "no"		,name: "No."	,field: "no"		,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "gwamokNm"	,name: "과목"		,field: "gwamokNm"	,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "gwajeNoNm",name: "과제명"	,field: "gwajeNoNm"	,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "baejeom"	,name: "배점"		,field: "baejeom"	,minWidth:  60	,cssClass: "text-end"	,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		assessmentRegisterChecklist.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		assessmentRegisterChecklist.grid01 = new Slick.Grid("#assessmentRegisterChecklist-myGrid01", assessmentRegisterChecklist.dataView01, assessmentRegisterChecklist.columns01, assessmentRegisterChecklist.options01);
		assessmentRegisterChecklist.grid01.setSelectionModel(new Slick.RowSelectionModel());

		assessmentRegisterChecklist.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#assessmentRegisterChecklist-myContainer01', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 30,  // defaults to 20
	        minHeight: 180,     // defaults to 180
	        minWidth: 300,      // defaults to 300

	        // you can also add some max values (none by default)
	        // maxHeight: 1000
	        // maxWidth: 2000
	    }
	    // the 2nd argument is an object and is optional
	    // you could pass fixed dimensions, you can pass both height/width or a single dimension (passing both would obviously disable the auto-resize completely)
	    // for example if we pass only the height (as shown below), it will use a fixed height but will auto-resize only the width
	    // { height: 300 }
	  	);
		assessmentRegisterChecklist.grid01.registerPlugin(assessmentRegisterChecklist.resizer01);
	  	
		// 총 건수 초기화
	    $('#assessmentRegisterChecklist').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (assessmentRegisterChecklist.createHeaderRow01) assessmentRegisterChecklist.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		assessmentRegisterChecklist.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			assessmentRegisterChecklist.grid01.updateRowCount();
			assessmentRegisterChecklist.grid01.render();
			
			// 총 건수 표시
			$('#assessmentRegisterChecklist').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		assessmentRegisterChecklist.dataView01.onRowsChanged.subscribe(function (e, args) {
			assessmentRegisterChecklist.grid01.invalidateRows(args.rows);
			assessmentRegisterChecklist.grid01.render();
		});
		
		assessmentRegisterChecklist.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    assessmentRegisterChecklist.dataView01.sort(comparer, args.sortAsc);
		});

		assessmentRegisterChecklist.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") assessmentRegisterChecklist.dataView01.items[args.row].stat = "U";
		});
		
		assessmentRegisterChecklist.grid01.onClick.subscribe(function (e, args) {
		});
		
		assessmentRegisterChecklist.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = assessmentRegisterChecklist.dataView01.getItem(args.rows[0]);
			
			// Detail Form 초기화
			$('#assessmentRegisterChecklist').find('#detailForm').clearForm();
			
	    	// 세부과제목록 조회
			setTimeout(function() {
		    	assessmentRegisterChecklist.selectList02(item);
			}, 100);
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (assessmentRegisterChecklist.dataView02) assessmentRegisterChecklist.dataView02.destroy();
		if (assessmentRegisterChecklist.grid02) assessmentRegisterChecklist.grid02.destroy();

		assessmentRegisterChecklist.columns02 = [
		  	{id: "no"				,name: "No."	,field: "no"				,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "sebuGwajeCd"		,name: "세부과제"	,field: "sebuGwajeCd"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sebuGwajeNo"		,name: "세부번호"	,field: "sebuGwajeNo"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sebuGwajeNm"		,name: "세부과제명",field: "sebuGwajeNm"		,minWidth: 400	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "pyeonggaMethod"	,name: "평가방법"	,field: "pyeonggaMethod"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,formatter: SelectFormatter	,dataSource: assessmentRegisterChecklist.pyeonggaMethodList},
		  	{id: "baejeom"			,name: "평가배점"	,field: "baejeom"			,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		assessmentRegisterChecklist.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		assessmentRegisterChecklist.grid02 = new Slick.Grid("#assessmentRegisterChecklist-myGrid02", assessmentRegisterChecklist.dataView02, assessmentRegisterChecklist.columns02, assessmentRegisterChecklist.options02);
		assessmentRegisterChecklist.grid02.setSelectionModel(new Slick.RowSelectionModel());

		var detailAreaHeight = $('#assessmentRegisterChecklist').find('#detailArea').height();
		assessmentRegisterChecklist.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#assessmentRegisterChecklist-myContainer02', // DOM element selector, can be an ID or a class name
		
		     // optionally define some padding and dimensions
		     rightPadding: 0,    // defaults to 0
		     bottomPadding: 23 + detailAreaHeight + 300,  // defaults to 20
		     minHeight: 100,     // defaults to 180
		     minWidth: 300,      // defaults to 300
		
		     // you can also add some max values (none by default)
		     // maxHeight: 1000
		     // maxWidth: 2000
		 }
		 // the 2nd argument is an object and is optional
		 // you could pass fixed dimensions, you can pass both height/width or a single dimension (passing both would obviously disable the auto-resize completely)
		 // for example if we pass only the height (as shown below), it will use a fixed height but will auto-resize only the width
		 // { height: 300 }
		);
		assessmentRegisterChecklist.grid02.registerPlugin(assessmentRegisterChecklist.resizer02);
		
		// 총 건수 초기화
	    $('#assessmentRegisterChecklist').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (assessmentRegisterChecklist.createHeaderRow02) assessmentRegisterChecklist.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		assessmentRegisterChecklist.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			assessmentRegisterChecklist.grid02.updateRowCount();
			assessmentRegisterChecklist.grid02.render();
			
			// 총 건수 표시
			$('#assessmentRegisterChecklist').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		assessmentRegisterChecklist.dataView02.onRowsChanged.subscribe(function (e, args) {
			assessmentRegisterChecklist.grid02.invalidateRows(args.rows);
			assessmentRegisterChecklist.grid02.render();
		});
		
		assessmentRegisterChecklist.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    assessmentRegisterChecklist.dataView02.sort(comparer, args.sortAsc);
		});

		assessmentRegisterChecklist.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") assessmentRegisterChecklist.dataView02.items[args.row].stat = "U";
		});
		
		assessmentRegisterChecklist.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = assessmentRegisterChecklist.dataView02.getItem(args.rows[0]);
			
			// 현재 Row의 상세정보 표출
			$('#assessmentRegisterChecklist').find('#detailForm').setDataToForm(item);
			
			// 평가 등급 및 기준범위 조회
			assessmentRegisterChecklist.selectList03(item);
		});
	},
	
	//---------------------------------------------------
	// grid03, dataView03 초기화 
	//---------------------------------------------------
	initGrid03 : function() {
		if (assessmentRegisterChecklist.dataView03) assessmentRegisterChecklist.dataView03.destroy();
		if (assessmentRegisterChecklist.grid03) assessmentRegisterChecklist.grid03.destroy();

		assessmentRegisterChecklist.columns03 = [
		  	{id: "no"			,name: "No."		,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "rankCd"		,name: "등급코드"		,field: "rankCd"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "rankNm"		,name: "등급명"		,field: "rankNm"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "gijunUp"		,name: "이상"			,field: "gijunUp"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "gijunDown"	,name: "이하"			,field: "gijunDown"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "rankNaeyong"	,name: "등급별 평가기준"	,field: "rankNaeyong"	,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "baejeomBiyul"	,name: "배점비율"		,field: "baejeomBiyul"	,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Float	,inputFormat: "num-dot"},
		];

		// instantiate SlickGrid and SlickDataView
		assessmentRegisterChecklist.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
		assessmentRegisterChecklist.grid03 = new Slick.Grid("#assessmentRegisterChecklist-myGrid03", assessmentRegisterChecklist.dataView03, assessmentRegisterChecklist.columns03, assessmentRegisterChecklist.options03);
		assessmentRegisterChecklist.grid03.setSelectionModel(new Slick.RowSelectionModel());

		var detailAreaHeight = $('#assessmentRegisterChecklist').find('#detailArea').height();
		assessmentRegisterChecklist.resizer03 = new Slick.Plugins.Resizer({
		 	container: '#assessmentRegisterChecklist-myContainer03', // DOM element selector, can be an ID or a class name
		
		     // optionally define some padding and dimensions
		     rightPadding: 0,    // defaults to 0
		     bottomPadding: 30,  // defaults to 20
		     minHeight: 100,     // defaults to 180
		     minWidth: 300,      // defaults to 300
		
		     // you can also add some max values (none by default)
		     // maxHeight: 1000
		     // maxWidth: 2000
		 }
		 // the 2nd argument is an object and is optional
		 // you could pass fixed dimensions, you can pass both height/width or a single dimension (passing both would obviously disable the auto-resize completely)
		 // for example if we pass only the height (as shown below), it will use a fixed height but will auto-resize only the width
		 // { height: 300 }
		);
		assessmentRegisterChecklist.grid03.registerPlugin(assessmentRegisterChecklist.resizer03);
		
		// 총 건수 초기화
	    $('#assessmentRegisterChecklist').find('#rowCnt03').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (assessmentRegisterChecklist.createHeaderRow03) assessmentRegisterChecklist.createHeaderRow03();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		assessmentRegisterChecklist.dataView03.onRowsOrCountChanged.subscribe(function (e, args) {
			assessmentRegisterChecklist.grid03.updateRowCount();
			assessmentRegisterChecklist.grid03.render();
			
			// 총 건수 표시
			$('#assessmentRegisterChecklist').find('#rowCnt03').text("총 " + args.itemCount + " 건");
		});
		
		assessmentRegisterChecklist.dataView03.onRowsChanged.subscribe(function (e, args) {
			assessmentRegisterChecklist.grid03.invalidateRows(args.rows);
			assessmentRegisterChecklist.grid03.render();
		});
		
		assessmentRegisterChecklist.grid03.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    assessmentRegisterChecklist.dataView03.sort(comparer, args.sortAsc);
		});

		assessmentRegisterChecklist.grid03.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") assessmentRegisterChecklist.dataView03.items[args.row].stat = "U";
		});
		
		assessmentRegisterChecklist.grid03.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = assessmentRegisterChecklist.dataView03.getItem(args.rows[0]);
		});
	},

	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		// 교육대 확인
		if ($("#assessmentRegisterChecklist").find("#s_hunryeonGb").val() ==  "") {
			warningModal.show("확인", "교육대를 선택해 주십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#assessmentRegisterChecklist').find('#s_hunryeonGb').focus();
			});
			return;
		}
		// 중대 확인
		if ($("#assessmentRegisterChecklist").find("#s_jungdaeCd").val() ==  "") {
			warningModal.show("확인", "중대를 선택해 주십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#assessmentRegisterChecklist').find('#s_jungdaeCd').focus();
			});
			return;
		}
		
		var ajaxOption = {
				url : contextRoot + "/assessment/cadet/standard/registerChecklist/selectSubjectList.do",
				data : {
					s_year			: $('#assessmentRegisterChecklist').find("#s_year").val(),
					s_gwajeongGb	: $('#assessmentRegisterChecklist').find("#s_gwajeongGb").val(),
					s_hunryeonChasu	: $('#assessmentRegisterChecklist').find("#s_hunryeonChasu").val(),
					s_hunryeonGb	: $('#assessmentRegisterChecklist').find("#s_hunryeonGb").val(),
					s_jungdaeCd		: $('#assessmentRegisterChecklist').find("#s_jungdaeCd").val(),
					adminYn			: "${LoginUserVO.assessmentAdminYn}",
					userId			: "${LoginUserVO.userId}",
				},
				success : assessmentRegisterChecklist.selectListCallback01
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		assessmentRegisterChecklist.initGrid01();
		
		assessmentRegisterChecklist.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < assessmentRegisterChecklist.data01.length; i++){
			assessmentRegisterChecklist.data01[i].stat 	= "R";
			assessmentRegisterChecklist.data01[i].id 	= "id_" + i;
			assessmentRegisterChecklist.data01[i].no 	= i + 1;
			assessmentRegisterChecklist.data01[i].sort 	= (assessmentRegisterChecklist.data01[i].sort) ? assessmentRegisterChecklist.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		assessmentRegisterChecklist.dataView01.beginUpdate();
		assessmentRegisterChecklist.dataView01.setItems(assessmentRegisterChecklist.data01);
		assessmentRegisterChecklist.dataView01.endUpdate();
		
		assessmentRegisterChecklist.grid01.setFocus();
		assessmentRegisterChecklist.grid01.invalidate();
		
		// 첫번째 Row 선택
		assessmentRegisterChecklist.grid01.setActiveCell(0, 0);
	},

	selectList02 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/assessment/cadet/standard/registerChecklist/selectSubjectDetailList.do",
				data : item,
				success : assessmentRegisterChecklist.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		assessmentRegisterChecklist.initGrid02();
		
		assessmentRegisterChecklist.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < assessmentRegisterChecklist.data02.length; i++){
			assessmentRegisterChecklist.data02[i].stat 	= "R";
			assessmentRegisterChecklist.data02[i].id 		= "id_" + i;
			assessmentRegisterChecklist.data02[i].no 		= i + 1;
			assessmentRegisterChecklist.data02[i].sort 	= (assessmentRegisterChecklist.data02[i].sort) ? assessmentRegisterChecklist.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		assessmentRegisterChecklist.dataView02.beginUpdate();
		assessmentRegisterChecklist.dataView02.setItems(assessmentRegisterChecklist.data02);
		assessmentRegisterChecklist.dataView02.endUpdate();
		
		assessmentRegisterChecklist.grid02.setFocus();
		assessmentRegisterChecklist.grid02.invalidate();
		
		// 첫번째 Row 선택
		assessmentRegisterChecklist.grid02.setActiveCell(0, 0);
	},

	selectList03 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/assessment/cadet/standard/registerChecklist/selectRankList.do",
				data : item,
				success : assessmentRegisterChecklist.selectListCallback03
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback03 : function(responseData, resultList) {
		// 그리드 초기화
		assessmentRegisterChecklist.initGrid03();
		
		assessmentRegisterChecklist.data03 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < assessmentRegisterChecklist.data03.length; i++){
			assessmentRegisterChecklist.data03[i].stat	= "R";
			assessmentRegisterChecklist.data03[i].id 	= "id_" + i;
			assessmentRegisterChecklist.data03[i].no 	= i + 1;
			assessmentRegisterChecklist.data03[i].sort 	= (assessmentRegisterChecklist.data03[i].sort) ? assessmentRegisterChecklist.data03[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		assessmentRegisterChecklist.dataView03.beginUpdate();
		assessmentRegisterChecklist.dataView03.setItems(assessmentRegisterChecklist.data03);
		assessmentRegisterChecklist.dataView03.endUpdate();
		
		assessmentRegisterChecklist.grid03.setFocus();
		assessmentRegisterChecklist.grid03.invalidate();
		
		// 등급설정 함수 호출
		assessmentRegisterChecklist.setRank();
		// 감점점수 타이틀 설정 
		assessmentRegisterChecklist.setGamjeom();
	},

	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd02 : function() {
		// 훈련명
		if ($('#assessmentRegisterChecklist').find('#s_hunryeonChasu').val() == null || $('#assessmentRegisterChecklist').find('#s_hunryeonChasu').val() === "") {
			warningModal.show("확인", "기수를 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#assessmentRegisterChecklist').find('#s_hunryeonChasu').focus();
			});
			return;
		}
		// 과정별 평가과목 리스트
		if (assessmentRegisterChecklist.grid01.data.items.length == 0) {
			warningModal.show("확인", "평가과목내역이 없습니다.");
			return;
		}
		// 세부과제 목록에 이미 추가된 row 있는지 확인
		var items = assessmentRegisterChecklist.grid02.data.items;
		var count = items.reduce((acc, curr) => {
			if (curr["stat"] == "C") {
				return (acc + 1);
			}
			return acc;
		}, 0);
		if (count > 0) {
			warningModal.show("확인", "이미 추가된 행이 있습니다.");
			return;
		}
		
		// 그리드01 현재 Row
		var activeRow01 = assessmentRegisterChecklist.grid01.activeRow;
		var item = {
			stat		: "C",
			id			: "id_" + (new Date()).getTime(),
			nyeondo		: assessmentRegisterChecklist.grid01.data.items[activeRow01].nyeondo,		// 연도
			gwajeongGb	: assessmentRegisterChecklist.grid01.data.items[activeRow01].gwajeongGb,	// 과정구분
			chasu		: assessmentRegisterChecklist.grid01.data.items[activeRow01].chasu,			// 차수
			gwamokCd	: assessmentRegisterChecklist.grid01.data.items[activeRow01].gwamokCd,		// 과목코드
			gwajeCd		: assessmentRegisterChecklist.grid01.data.items[activeRow01].gwajeCd,		// 과제코드
			sebuGwajeCd	: "자동생성",																	// 세부과제코드
			gamjeomYn	: "N",																		// 가감점사용
			jungdaeCd		: assessmentRegisterChecklist.grid01.data.items[activeRow01].jungdaeCd,		// 중대코드
		};
		assessmentRegisterChecklist.dataView02.beginUpdate();
		assessmentRegisterChecklist.dataView02.addItem(item);
		assessmentRegisterChecklist.dataView02.endUpdate();

		assessmentRegisterChecklist.grid02.setFocus();
		assessmentRegisterChecklist.grid02.invalidate();
		
		// 마지막 Row로 이동
		assessmentRegisterChecklist.grid02.scrollRowIntoView(assessmentRegisterChecklist.dataView02.items.length - 1);
		assessmentRegisterChecklist.grid02.setActiveCell(assessmentRegisterChecklist.dataView02.items.length - 1, 0);
		
		// detailForm에 값 표출
		$('#assessmentRegisterChecklist').find('#detailForm').setDataToForm(assessmentRegisterChecklist.dataView02.items[assessmentRegisterChecklist.dataView02.items.length - 1]);
		$('#assessmentRegisterChecklist').find('#detailForm').find('#sebuGwajeNm').focus();
		
		// 그리드01 판정방법에 따라 처리
		if (assessmentRegisterChecklist.grid01.data.items[activeRow01].panjeongMethod == "02") {
			// 그리드03 조회
			assessmentRegisterChecklist.selectList03(item);
			
			$('#assessmentRegisterChecklist').find('#detailForm').find('#inputMethod').val("02");
			$('#assessmentRegisterChecklist').find('#detailForm').find('#inputMethod').attr("disabled", true);
		} else {
			$('#assessmentRegisterChecklist').find('#detailForm').find('#inputMethod').attr("disabled", false);
		}
	},

	//---------------------------------------------------
	// 행 추가
	//---------------------------------------------------
	rowAdd03 : function() {
		// 그리드01 현재 Row
		var activeRow01 = assessmentRegisterChecklist.grid01.activeRow;
		var item = {
			stat			: "C",
			id				: "id_" + (new Date()).getTime(),
			nyeondo			: assessmentRegisterChecklist.grid01.data.items[activeRow01].nyeondo,		// 연도
			gwajeongGb		: assessmentRegisterChecklist.grid01.data.items[activeRow01].gwajeongGb,	// 과정구분
			chasu			: assessmentRegisterChecklist.grid01.data.items[activeRow01].chasu,			// 차수
			gwamokCd		: assessmentRegisterChecklist.grid01.data.items[activeRow01].gwamokCd,		// 과목코드
			gwajeCd			: assessmentRegisterChecklist.grid01.data.items[activeRow01].gwajeCd,		// 과제코드
			rankCd			: "자동생성",																	// 등급코드
			panjeongMethod	: assessmentRegisterChecklist.grid01.data.items[activeRow01].panjeongMethod,// 판정방법
			jungdaeCd		: assessmentRegisterChecklist.grid01.data.items[activeRow01].jungdaeCd,		// 중대코드
		};
		assessmentRegisterChecklist.dataView03.beginUpdate();
		assessmentRegisterChecklist.dataView03.addItem(item);
		assessmentRegisterChecklist.dataView03.endUpdate();

		assessmentRegisterChecklist.grid03.setFocus();
		assessmentRegisterChecklist.grid03.invalidate();
		
		// 마지막 Row로 이동
		assessmentRegisterChecklist.grid03.scrollRowIntoView(assessmentRegisterChecklist.dataView03.items.length - 1);
		assessmentRegisterChecklist.grid03.setActiveCell(assessmentRegisterChecklist.dataView03.items.length - 1, 2);
	},

	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete02 : function() {
		if (assessmentRegisterChecklist.grid02.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (assessmentRegisterChecklist.grid02.activeRow === undefined || assessmentRegisterChecklist.grid02.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			assessmentRegisterChecklist.grid02.getEditController().commitCurrentEdit();
			
			var activeRow = assessmentRegisterChecklist.grid02.activeRow;
			
			// 신규  Row이면 바로 삭제
			if (assessmentRegisterChecklist.grid02.data.items[activeRow].stat == "C") {
				assessmentRegisterChecklist.dataView02.deleteItem(assessmentRegisterChecklist.grid02.data.items[activeRow].id);
				assessmentRegisterChecklist.grid02.invalidate();

				// 활성 Row 데이터 detailForm에 값 표출
				if (activeRow == assessmentRegisterChecklist.dataView02.items.length) activeRow--;
				assessmentRegisterChecklist.grid02.scrollRowIntoView(activeRow);
				assessmentRegisterChecklist.grid02.setActiveCell(activeRow, 0);
				$('#assessmentRegisterChecklist').find('#detailForm').setDataToForm(assessmentRegisterChecklist.dataView02.items[activeRow]);
				return;
			}
			
			confirmModal.show("삭제확인", "[" + assessmentRegisterChecklist.grid02.data.items[activeRow].sebuGwajeNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/assessment/cadet/standard/registerChecklist/deleteSubjectDetail.do",
					data : assessmentRegisterChecklist.grid02.data.items[activeRow],
					success : assessmentRegisterChecklist.deleteCallback02
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback02 : function(responseData) {
		// 그리드01 현재 Row
		var activeRow01 = assessmentRegisterChecklist.grid01.activeRow;
		
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			assessmentRegisterChecklist.selectList02(assessmentRegisterChecklist.grid01.data.items[activeRow01]);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
		
	//---------------------------------------------------
	// 행 삭제
	//---------------------------------------------------
	rowDelete03 : function() {
		if (assessmentRegisterChecklist.grid03.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (assessmentRegisterChecklist.grid03.activeRow === undefined || assessmentRegisterChecklist.grid03.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			assessmentRegisterChecklist.grid03.getEditController().commitCurrentEdit();
			
			var activeRow = assessmentRegisterChecklist.grid03.activeRow;
			
			// 신규  Row이면 바로 삭제
			if (assessmentRegisterChecklist.grid03.data.items[activeRow].stat == "C") {
				assessmentRegisterChecklist.dataView03.deleteItem(assessmentRegisterChecklist.grid03.data.items[activeRow].id);
				assessmentRegisterChecklist.grid03.invalidate();
				return;
			}
			
			confirmModal.show("삭제확인", "[" + assessmentRegisterChecklist.grid03.data.items[activeRow].rankNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/assessment/cadet/standard/registerChecklist/deleteRank.do",
					data : assessmentRegisterChecklist.grid03.data.items[activeRow],
					success : assessmentRegisterChecklist.deleteCallback03
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback03 : function(responseData) {
		// 그리드02 현재 Row
		var activeRow02 = assessmentRegisterChecklist.grid02.activeRow;

		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			assessmentRegisterChecklist.selectList03(assessmentRegisterChecklist.grid02.data.items[activeRow02]);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},

	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave02 : function() {
		// Form 요소 변경사항 그리드에 반영
		assessmentRegisterChecklist.formDataToGrid();
		// 그리드03 변경사항 반영
		assessmentRegisterChecklist.grid03.getEditController().commitCurrentEdit();

		var data = [], dataDetail = [];
		if (!assessmentRegisterChecklist.checkValid02(data)) return;
		if (!assessmentRegisterChecklist.checkValid03(dataDetail)) return;
		
		if ((data.length + dataDetail.length) == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var param = data[0];							// 마스터 데이터
			param.dataList = JSON.stringify(dataDetail);	// 디테일 데이터
			var ajaxOption = {
				url : contextRoot + "/assessment/cadet/standard/registerChecklist/saveSubjectDetail.do",
				data : param,
				success : assessmentRegisterChecklist.saveCallback02
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback02 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			assessmentRegisterChecklist.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid02 : function(data) {
		// 그리드01 현재 Row
		var activeRow01 = assessmentRegisterChecklist.grid01.activeRow;
		// 그리드02 현재 Row
		var activeRow02 = assessmentRegisterChecklist.grid02.activeRow;
		var items = assessmentRegisterChecklist.grid02.data.items;
		
		if (items[activeRow02].stat == "C" || items[activeRow02].stat == "U") {
			// 과제번호
			if (items[activeRow02].sebuGwajeNo == null || items[activeRow02].sebuGwajeNo.trim() === "") {
				warningModal.show("확인", "과제번호를 입력 하십시오.");
				$("#warningModal").find(".confirm").off("click").on("click", function() {
					$('#assessmentRegisterChecklist').find('#detailForm').find('#sebuGwajeNo').focus();
				});
				return false;
			}
			// 세부과제명
			if (items[activeRow02].sebuGwajeNm == null || items[activeRow02].sebuGwajeNm.trim() === "") {
				warningModal.show("확인", "세부과제명을 입력 하십시오.");
				$("#warningModal").find(".confirm").off("click").on("click", function() {
					$('#assessmentRegisterChecklist').find('#detailForm').find('#sebuGwajeNm').focus();
				});
				return false;
			}
			// 그리드01 판정방법에 따라 처리
			if (assessmentRegisterChecklist.grid01.data.items[activeRow01].panjeongMethod == "01") {
				if (parseFloat(items[activeRow02].baejeom) <= 0) {
					warningModal.show("확인", "평가배점을 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						$('#assessmentRegisterChecklist').find('#detailForm').find('#baejeom').focus();
					});
					return false;
				}
			}
			// 입력방법
			if (items[activeRow02].inputMethod == null || items[activeRow02].inputMethod === "") {
				warningModal.show("확인", "성적 입력방법을 선택 하십시오.");
				$("#warningModal").find(".confirm").off("click").on("click", function() {
					$('#assessmentRegisterChecklist').find('#detailForm').find('#inputMethod').focus();
				});
				return false;
			}
			// 평가방법
			if (items[activeRow02].pyeonggaMethod == null || items[activeRow02].pyeonggaMethod === "") {
				warningModal.show("확인", "평가방법을 선택 하십시오.");
				$("#warningModal").find(".confirm").off("click").on("click", function() {
					$('#assessmentRegisterChecklist').find('#detailForm').find('pyeonggaMethod').focus();
				});
				return false;
			}
			// 평가방법과 입력방법 유효성 체크
			if (items[activeRow02].pyeonggaMethod == "02" && items[activeRow02].inputMethod != "02") {
				warningModal.show("확인", "상대평가일 경우 반드시 등급입력이어야 합니다.");
				$("#warningModal").find(".confirm").off("click").on("click", function() {
					$('#assessmentRegisterChecklist').find('#detailForm').find('#inputMethod').focus();
				});
				return false;
			}
			// 평가구분
			if (items[activeRow02].pyeonggaGb == null || items[activeRow02].pyeonggaGb === "") {
				warningModal.show("확인", "평가구분을 선택 하십시오.");
				$("#warningModal").find(".confirm").off("click").on("click", function() {
					$('#assessmentRegisterChecklist').find('#detailForm').find('#pyeonggaGb').focus();
				});
				return false;
			}
			// 평가내용
			if (items[activeRow02].pyeonggaNaeyong == null || items[activeRow02].pyeonggaNaeyong.trim() === "") {
				warningModal.show("확인", "평가내용을 입력 하십시오.");
				$("#warningModal").find(".confirm").off("click").on("click", function() {
					$('#assessmentRegisterChecklist').find('#detailForm').find('#pyeonggaNaeyong').focus();
				});
				return false;
			}
			// 가감점사용 'Y'인 경우 처리
			if (items[activeRow02].gamjeomYn == "Y") {
				// 가감점 방식
				if (items[activeRow02].gamjeomType == null || items[activeRow02].gamjeomType === "") {
					warningModal.show("확인", "가감점 방식을 선택 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						$('#assessmentRegisterChecklist').find('#detailForm').find('gamjeomType').focus();
					});
					return false;
				}
				// 가감점 방식: 비율
				if (items[activeRow02].gamjeomType == "01") {
					if (parseFloat(items[activeRow02].gamjeomJeomsu) <= 0) {
						warningModal.show("확인", "감점비율을 입력 하십시오.");
						$("#warningModal").find(".confirm").off("click").on("click", function() {
							$('#assessmentRegisterChecklist').find('#detailForm').find('#gamjeomJeomsu').focus();
						});
						return false;
					} else {
						if (parseFloat(items[activeRow02].gamjeomJeomsu) > 10) {
							warningModal.show("확인", "가감점은 평가배점의 10%까지만 부여할 수 있습니다.");
							$("#warningModal").find(".confirm").off("click").on("click", function() {
								$('#assessmentRegisterChecklist').find('#detailForm').find('#gamjeomJeomsu').focus();
							});
							return false;
						}
					}
				} else if(items[activeRow02].gamjeomType == "02") {
					if (parseFloat(items[activeRow02].gamjeomJeomsu) <= 0) {
						warningModal.show("확인", "가감점 기준점수를 입력 하십시오.");
						$("#warningModal").find(".confirm").off("click").on("click", function() {
							$('#assessmentRegisterChecklist').find('#detailForm').find('#gamjeomJeomsu').focus();
						});
						return false;
					} else {
						if (parseFloat(items[activeRow02].gamjeomJeomsu) > (parseFloat(items[activeRow02].baejeom) * 0.1)) {
							warningModal.show("확인", "가감점은 평가배점의 10%까지만 부여할 수 있습니다.");
							$("#warningModal").find(".confirm").off("click").on("click", function() {
								$('#assessmentRegisterChecklist').find('#detailForm').find('#gamjeomJeomsu').focus();
							});
							return false;
						}
					}
				}
			}

			data.push(items[activeRow02]);
		}
		
		return true;
	},
	checkValid03 : function(data) {
		// 그리드02 현재 Row
		var activeRow02 = assessmentRegisterChecklist.grid02.activeRow;
		var items = assessmentRegisterChecklist.grid03.data.items;
		
		// 입력방법: 점수입력 아닌 경우
		if (assessmentRegisterChecklist.grid02.data.items[activeRow02].inputMethod != "01") {
			if (items.length == 0) {
				warningModal.show("확인", "평가 등급을 반드시 입력 하십시오.");
				return false;
			}			
		}
		
		for (var i = 0; i < items.length; i++) {
			assessmentRegisterChecklist.grid03.scrollRowIntoView(items.length - 1);
			assessmentRegisterChecklist.grid03.setActiveCell(items.length - 1, 0);

			if (items[i].stat == "C" || items[i].stat == "U") {
				// 등급코드
				if (items[i].rankCd == null || items[i].rankCd.trim() === "") {
					warningModal.show("확인", "등급코드를 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						assessmentRegisterChecklist.grid03.scrollRowIntoView(i);
						assessmentRegisterChecklist.grid03.setActiveCell(i, 1);
					});
					return false;
				}
				// 등급명
				if (items[i].rankNm == null || items[i].rankNm.trim() === "") {
					warningModal.show("확인", "등급명을 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						assessmentRegisterChecklist.grid03.scrollRowIntoView(i);
						assessmentRegisterChecklist.grid03.setActiveCell(i, 2);
					});
					return false;
				}
				data.push(items[i]);
			}
		}
		
		return true;
	},
	
	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (assessmentRegisterChecklist.grid02.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			// 엑셀 저장용 포맷으로 options 변경
			var columns02 = [
			  	{id: "no"				,name: "No."	,field: "no"				,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "nyeondo"			,name: "년도"		,field: "nyeondo"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "gwajeongGbNm"		,name: "과정구분"	,field: "gwajeongGbNm"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "chasu"			,name: "차수"		,field: "chasu"				,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "sebuGwajeCd"		,name: "세부과제"	,field: "sebuGwajeCd"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "sebuGwajeNo"		,name: "세부번호"	,field: "sebuGwajeNo"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "sebuGwajeNm"		,name: "세부과제명",field: "sebuGwajeNm"		,minWidth: 400	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "pyeonggaMethodNm"	,name: "평가방법"	,field: "pyeonggaMethodNm"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "baejeom"			,name: "평가배점"	,field: "baejeom"			,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "gyoyukTime"		,name: "교육시간"	,field: "gyoyukTime"		,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "gwajeTeukseong"	,name: "과제특성"	,field: "gwajeTeukseong"	,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "pyeonggaGbNm"		,name: "평가구분"	,field: "pyeonggaGbNm"		,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "inputMethodNm"	,name: "입력방법"	,field: "inputMethodNm"		,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "gamjeomYn"		,name: "가감점사용",field: "gamjeomYn"			,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "pyeonggaNaeyong"	,name: "평가내용"	,field: "pyeonggaNaeyong"	,minWidth:  80	,cssClass: ""			,resizable: false	,sortable: false},
			];
			assessmentRegisterChecklist.grid02.setColumns(columns02);
						
			exportExcelForGrid("세부과제리스트", assessmentRegisterChecklist.grid02.getColumns(), assessmentRegisterChecklist.dataView02.getItems(), assessmentRegisterChecklist.menuInfo);
		
			// 그리드 원복
			columns02 = [
			  	{id: "no"				,name: "No."	,field: "no"				,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "sebuGwajeCd"		,name: "세부과제"	,field: "sebuGwajeCd"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "sebuGwajeNo"		,name: "세부번호"	,field: "sebuGwajeNo"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "sebuGwajeNm"		,name: "세부과제명",field: "sebuGwajeNm"		,minWidth: 400	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "pyeonggaMethod"	,name: "평가방법"	,field: "pyeonggaMethod"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,formatter: SelectFormatter	,dataSource: assessmentRegisterChecklist.pyeonggaMethodList},
			  	{id: "baejeom"			,name: "평가배점"	,field: "baejeom"			,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false},
			];
			assessmentRegisterChecklist.grid02.setColumns(columns02);
		}
	},
};
</script>

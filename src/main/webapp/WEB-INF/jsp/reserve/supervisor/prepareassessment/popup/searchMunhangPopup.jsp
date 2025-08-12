<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!-- 부서검색 모달 (buseo_p) -->
<div class="modal fade" id="searchMunhangModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
<div class="modal-dialog modal-dialog-centered modal-xl">
  <div class="modal-content question-modal">
    <div class="modal-header py-2">
      <h5 class="modal-title">문항 및 답안관리</h5>
      <div class="d-flex gap-1">
        <button class="btn btn-sm btn-outline-primary">저장</button>
        <button class="btn btn-sm btn-outline-primary">삭제</button>
        <button type="button" class="btn btn-sm btn-outline-secondary" data-bs-dismiss="modal">닫기</button>
      </div>
    </div>

    <div class="modal-body pt-2">

      <!-- 상단: 문항 입력 좌/우 -->
      <div class="row g-3">

        <!-- 좌: 문항 입력 -->
        <div class="col-lg-7">
          <div class="section-title mb-2">
            <i class="bx bx-right-arrow me-1"></i> 문항 입력
          </div>

          <form id="questionForm" class="row g-2">
            <div class="col-12">
              <label class="form-label req">출제유형</label>
              <div class="d-flex gap-3">
                <div id="chkYuhyeongContainer"></div>
              </div>
            </div>

            <div class="col-12">
              <label class="form-label req">문제</label>
              <textarea class="form-control form-control-sm" rows="3"></textarea>
            </div>

            <div class="col-12">
              <label class="form-label">문제내용</label>
              <textarea class="form-control form-control-sm" rows="3"></textarea>
            </div>

            <div class="col-12">
              <label class="form-label">비고</label>
              <textarea class="form-control form-control-sm" rows="2"></textarea>
            </div>
          </form>
        </div>

        <!-- 우: 속성 폼 -->
        <div class="col-lg-5">
          <form id="propForm" class="row g-2">
            <div class="col-12">
              <label class="form-label">문항코드</label>
              <input class="form-control form-control-sm" type="text" placeholder="(자동생성)" disabled>
            </div>
            <div class="col-12">
              <label class="form-label">평가구분</label>
              <select class="form-control form-control-sm" name="pyeonggaChk" id="pyeonggaChk"></select>
            </div>
            <div class="col-12">
              <label class="form-label">평가과목</label>
              <select class="form-control form-control-sm" name="gwamokGb" id="gwamokGb"></select>
            </div>
            <div class="col-12">
              <label class="form-label req">답안구분</label>
              <div class="d-flex gap-3">
                <label class="form-check-label"><input class="form-check-input me-1" type="radio" name="ansType" value="O">객관식</label>
                <label class="form-check-label"><input class="form-check-input me-1" type="radio" name="ansType" value="S">주관식</label>
              </div>
            </div>
            <div class="col-12">
              <label class="form-label req">난이도</label>
              <div class="d-flex gap-3">
                <label class="form-check-label"><input class="form-check-input me-1" type="radio" name="level" value="H">상</label>
                <label class="form-check-label"><input class="form-check-input me-1" type="radio" name="level" value="M" checked>중</label>
                <label class="form-check-label"><input class="form-check-input me-1" type="radio" name="level" value="L">하</label>
              </div>
            </div>
            <div class="col-12">
              <label class="form-label req">배점</label>
              <input class="form-control form-control-sm" type="number" value="0">
            </div>
            <div class="col-12">
              <label class="form-label">사용</label>
              <div class="d-flex gap-3">
                <label class="form-check-label"><input class="form-check-input me-1" type="radio" name="useY" id="useY" value="Y" checked>사용</label>
                <label class="form-check-label"><input class="form-check-input me-1" type="radio" name="useN" id="useN" value="N">미사용</label>
              </div>
            </div>
            <div class="col-12">
              <label class="form-label">문항유형</label>
              <select class="form-control form-control-sm" name="munhangType" id="munhangType"></select>
            </div>
          </form>
        </div>
      </div>

      <hr class="my-2">

      <!-- 하단: 보기 리스트 / 대상과정 -->
      <div class="row g-3">
        <!-- 보기 리스트 -->
        <div class="col-lg-7">
          <div class="d-flex justify-content-between align-items-center mb-1">
            <div class="section-title"><i class="bx bx-right-arrow me-1"></i> 보기 리스트</div>
            <div class="d-flex gap-1">
              <button class="btn btn-sm btn-outline-primary"><i class="bx bx-plus"></i> 행추가</button>
              <button class="btn btn-sm btn-outline-primary"><i class="bx bx-trash"></i> 행삭제</button>
            </div>
          </div>
          <div class="card">
            <div class="card-body p-2">
              <div id="answerGrid" class="slick-container alpine-theme" style="height:220px;"></div>
            </div>
          </div>
        </div>

        <!-- 대상과정 -->
        <div class="col-lg-5">
          <div class="d-flex justify-content-between align-items-center mb-1">
            <div class="section-title d-flex align-items-center gap-2">
              <span class="badge bg-danger-subtle text-danger border border-danger"></span> 대상과정
            </div>
            <div class="d-flex gap-1">
              <button class="btn btn-sm btn-outline-primary">전체선택</button>
              <button class="btn btn-sm btn-outline-primary">전체해제</button>
            </div>
          </div>
          <div class="card">
            <div class="card-body p-2">
              <div id="courseGrid" class="slick-container alpine-theme" style="height:220px;"></div>
            </div>
          </div>
        </div>
      </div>

      <div class="text-danger small mt-2 lh-sm">
        ※ 보기 추가/삭제는 좌측 “보기 리스트”에서 처리하세요.<br>
        ※ 대상과정 적용은 우측 목록에서 선택 후 저장하세요.
      </div>
    </div>

    <div class="modal-footer py-2">
      <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">취소</button>
    </div>
  </div>
</div>

</div>

<script>
//전역 변수 선언 위치 (여기에 추가)
/* var dataViewCommon;
var gridCommon;
var paginationCommon;
var columnsCommon;
var optionsCommon = {};  */

var dataViewCommon2;
var gridCommon2;
var paginationCommon2;
var columnsCommon2;
var optionsCommon2 = {};

$(function() {
	// 모달 팝업 열림 이벤트
	$("#searchMunhangModal").on('shown.bs.modal', function() {
		
		// 학적상태
	    $('#searchMunhangModal').find('#gwamokGb').setCommonCodeList({
		     daeCd       : 'MA060'
	      	,optionLabel : '전체'
	      	//,defaultValue: "11"
		});
	    $('#searchMunhangModal').find('#pyeonggaChk').setCommonCodeList({
		     daeCd       : 'MA050'
		    ,sayongYn	 : 'Y'
	      	,optionLabel : '전체'
	      	//,defaultValue: "11"
		});
	    $('#searchMunhangModal').find('#munhangType').setCommonCodeList({
		     daeCd       : 'MA120'
	      	,optionLabel : '전체'
	      	//,defaultValue: "11"
		});
		const param = searchMunhangModal.paramItem;
		console.log("paramp", param);
		
		searchMunhangModal.chkYuhyeong = param.chkYuhyeong;
		console.log("paramps", searchMunhangModal.chkYuhyeong);
		
		var chkYuhyeong = searchMunhangModal.chkYuhyeong;
		console.log("pphp", chkYuhyeong);
		
		let html = '';
		chkYuhyeong.forEach(item => {
		    html += `
		        <label>
		            <input type="radio" name="chkYuhyeong" value="${item.code}">
		            ${item.name || '값없음'}
		        </label>&nbsp;&nbsp;
		    `;
		});

		document.getElementById('chkYuhyeongContainer').innerHTML = html;
		
		// 1. input 값 세팅
		setInputFormat();
		
		//model.addAttribute("chkYuhyeongList", chkYuhyeong);
		// 그리드 초기화
		searchMunhangModal.initGrid();
		searchMunhangModal.initGrid2();
		//searchMunhangModal.initGrid2();
		searchMunhangModal.selectFormList(param);
		// 조회
		searchMunhangModal.selectList(param);
		//searchMunhangModal.selectList2(param);
		$("#searchMunhangModal").find("input[name=s_buseoNm]").focus();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#searchMunhangModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#searchMunhangModal').on('hidden.bs.modal', function() {
    	searchMunhangModal.reset();
    });
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#searchMunhangModal").find("#btnSearch").on("click", function() {
		const param = searchMunhangModal.paramItem;
		console.log(param, "paradddd");
		searchMunhangModal.selectList2(param);
	});
	// 초기화
	$("#searchMunhangModal").find("#btnSet").on("click", function() {
		searchMunhangModal.setDatas();
	});
	// 배정취소
	$("#searchMunhangModal").find("#btnBeaseongCancel").on("click", function() {
		searchMunhangModal.cancelBeaseong();
	});
	// 배정
	$("#searchMunhangModal").find("#btnBeaseongUpdate").on("click", function() {
		const param = searchMunhangModal.paramItem;
		searchMunhangModal.updatelBeaseong(param);
	});
});

//==================================================
// 부서검색 모달 인스턴스 변수
//==================================================
var searchMunhangModal = {
	//---------------------------------------------------
	// 파라미터 저장 변수
	//---------------------------------------------------
	paramItem : null,
	//---------------------------------------------------
	// 리턴값 저장 변수
	//---------------------------------------------------
	returnItem : null,
	//---------------------------------------------------
	// 파라미터 변수 설정  
	//---------------------------------------------------
	setParamItem : function(item) {
		searchMunhangModal.paramItem = item;
		console.log("//??!!", searchMunhangModal.paramItem);
	},
	//---------------------------------------------------
	// 그리드 초기화
	//---------------------------------------------------
	initGrid : function() {
		if (dataViewCommon) dataViewCommon.destroy();
		if (gridCommon) gridCommon.destroy();

		// 헤더 높이 조절
		optionsCommon.headerHeight = headerHeight;		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		optionsCommon.createPreHeaderPanel = true;		// 헤더 grouping 사용하는 경우 사용되는 패널

		columnsCommon = [
		  	{id: "no"			,name: "No."	,field: "no"		,width: 60	,resizable: false	,sortable: false	,cssClass: 'text-center'},
		  	{id: "kname"		,name: "성명"		,field: "kname"					,resizable: true	,sortable: false},
		  	{id: "sexCdNm"		,name: "성별"		,field: "sexCdNm"				,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "gunbeon"		,name: "군번"		,field: "gunbeon"				,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "sosokBudaeNm"	,name: "소속부대"	,field: "sosokBudaeNm"			,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "gyegeupNm"	,name: "계급"		,field: "gyegeupNm"				,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "ipgyoYn"		,name: "입실"		,field: "ipgyoYn"				,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "ipgyoDt"		,name: "입실일자"	,field: "ipgyoDt"				,resizable: true	,sortable: false	,cssClass: 'text-center'},
		];

		// instantiate SlickGrid and SlickDataView
		dataViewCommon = new Slick.Data.DataView({ inlineFilters: true });
		gridCommon = new Slick.Grid("#searchMunhangModal-myGrid", dataViewCommon, columnsCommon, optionsCommon);
		gridCommon.setSelectionModel(new Slick.RowSelectionModel());
	  	
	  	// 페이징 처리
	    paginationCommon = new tui.Pagination('#searchMunhangModal-pagination', {
	        totalItems: 0,
	        itemsPerPage: 10,
	        visiblePages: 5
	    });
	    dataViewCommon.setPagingOptions({ pageSize: 10 });
	    paginationCommon.on('beforeMove', function(eventData) {
	    	dataViewCommon.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	    
		//---------------------------------------------------
		// wire up model events to drive the grid
		//---------------------------------------------------
		dataViewCommon.onRowsOrCountChanged.subscribe(function (e, args) {
			gridCommon.updateRowCount();
			gridCommon.render();
			
			// 총 건수 표시
			$('#searchMunhangModal').find('#rowCnt').text("총 " + args.itemCount + " 건");
			paginationCommon.reset(args.itemCount);
		});
		
		dataViewCommon.onRowsChanged.subscribe(function (e, args) {
			gridCommon.invalidateRows(args.rows);
			gridCommon.render();
		});
		
		gridCommon.onDblClick.subscribe(function (e, args) {
			// 확인 이벤트 실행
			$("#searchMunhangModal").find(".confirm").trigger("click");
		});
		
		gridCommon.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = dataViewCommon.getItem(args.rows[0]);
			searchMunhangModal.selectedItem = item;
			/* console.log("itemmm", item);
			reserveFormRoom.selectFormList(item); */
			setTimeout(function() {
				//reserveFormRoom.selectList02(item);
			}, 100);
			//reserveFormRoom.selectRankValueList01(item);
			//reserveFormRoom.selectList03(item);
		});
	},
	initGrid2 : function() {
		if (dataViewCommon2) dataViewCommon2.destroy();
		if (gridCommon2) gridCommon2.destroy();

		// 헤더 높이 조절
		optionsCommon2.headerHeight = headerHeight;		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		optionsCommon2.createPreHeaderPanel = true;		// 헤더 grouping 사용하는 경우 사용되는 패널

		columnsCommon2 = [
		  	{id: "no"			,name: "No."	,field: "no"		,width: 60	,resizable: false	,sortable: false	,cssClass: 'text-center'},
		  	{id: "kname"		,name: "성명"		,field: "kname"					,resizable: true	,sortable: false},
		  	{id: "sexCdNm"		,name: "성별"		,field: "sexCdNm"				,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "gunbeon"		,name: "군번"		,field: "gunbeon"				,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "sosokBudaeNm"	,name: "소속부대"	,field: "sosokBudaeNm"			,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "gyegeupNm"	,name: "계급"		,field: "gyegeupNm"				,resizable: true	,sortable: false	,cssClass: 'text-center'},
/* 		  	{id: "ipgyoYn"		,name: "입실"		,field: "ipgyoYn"				,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "ipgyoDt"		,name: "입실일자"	,field: "ipgyoDt"				,resizable: true	,sortable: false	,cssClass: 'text-center'}, */
		];

		// instantiate SlickGrid and SlickDataView
		dataViewCommon2 = new Slick.Data.DataView({ inlineFilters: true });
		gridCommon2 = new Slick.Grid("#searchMunhangModal-myGrid2", dataViewCommon2, columnsCommon2, optionsCommon2);
		gridCommon2.setSelectionModel(new Slick.RowSelectionModel());
	  	
	  	// 페이징 처리
	    paginationCommon2 = new tui.Pagination('#searchMunhangModal-pagination2', {
	        totalItems: 0,
	        itemsPerPage: 10,
	        visiblePages: 5
	    }); 
	    dataViewCommon2.setPagingOptions({ pageSize: 10 });
	    paginationCommon2.on('beforeMove', function(eventData) {
	    	dataViewCommon2.setPagingOptions({ pageNum: eventData.page - 1 });
	    }); 
	    
		//---------------------------------------------------
		// wire up model events to drive the grid
		//---------------------------------------------------
		dataViewCommon2.onRowsOrCountChanged.subscribe(function (e, args) {
			gridCommon2.updateRowCount();
			gridCommon2.render();
			
			// 총 건수 표시
			//$('#searchMunhangModal').find('#rowCnt').text("총 " + args.itemCount + " 건");
			paginationCommon2.reset(args.itemCount);
		});
		
		dataViewCommon2.onRowsChanged.subscribe(function (e, args) {
			gridCommon2.invalidateRows(args.rows);
			gridCommon2.render();
		});
		
		gridCommon2.onDblClick.subscribe(function (e, args) {
			// 확인 이벤트 실행
			$("#searchMunhangModal").find(".confirm").trigger("click");
		});
		
		gridCommon2.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = dataViewCommon2.getItem(args.rows[0]);
			searchMunhangModal.selectedItem2 = item;
			/* console.log("itemmm", item);
			reserveFormRoom.selectFormList(item); */
			setTimeout(function() {
				//reserveFormRoom.selectList02(item);
			}, 100);
			//reserveFormRoom.selectRankValueList01(item);
			//reserveFormRoom.selectList03(item);
		});
	},
	
	//---------------------------------------------------
	// 조회
	//---------------------------------------------------
/* 	selectMain : function() {
		var ajaxOption = {
				url : contextRoot + "/supervisor/system/basicinfo/organizationMng/selectBuseoList.do",
				data : {
					s_buseoNm: $("#searchMunhangModal").find("#s_buseoNm").val(),
				},
				success : searchMunhangModal.selectListCallback
			};
			ajaxRequest(ajaxOption);
	}, */
	selectFormList : function(param) {
		console.log(param, "psp");
		var ajaxOption = {
				url : contextRoot + "/reserve/supervisor/support/formroom/selectFormData.do",
				data : param,
				success : searchMunhangModal.selectFormListCallback
			};
			ajaxRequest(ajaxOption);
	},
	selectFormListCallback : function(responseData, resultList) {
		console.log("resultList : ",resultList[0]);
		const form = $('#searchMunhangModal').find('#detailForm');
		const item = resultList[0];

		// input/textarea 값 세팅
		form.find('#roomNo').val(item.hosilNm);
		form.find('#standardCnt').val(item.gijunInwonNm);
		form.find('#roomType').val(item.hosilGbNm);
		/* form.find('#gwamokCd').val(item.gwamokCd);
		form.find('#gwajeCd').val(item.gwajeCd);
		form.find('#sebugwajeCd').val(item.sebuGwajeCd);
		form.find('#pyeonggaNaeyong').val(item.pyeonggaNaeyong || '');
		form.find('#baejeom').val(item.baejeom || '');
		form.find('#gamjeomTypeNm').val(item.gamjeomTypeNm || '');
		form.find('#jungdaeCd').val(item.jungdaeCd || '');
		// select box 설정 
		form.find('#pyeonggaGb').val(item.pyeonggaGb);
		form.find('#inputMethod').val(item.inputMethod);
		form.find('#pyeonggaMethod').val(item.pyeonggaMethod);
 */
		// 체크박스 세팅 - 과제특성
/* 		form.find("input[name='gwajeTeukseong']").each(function() {
			$(this).prop('checked', $(this).val() === item.gwajeTeukseong);
		});

		// 체크박스 세팅 - 가감점사용
		form.find("input[name='gamjeomYn']").each(function() {
			$(this).prop('checked', $(this).val() === item.gamjeomYn);
		}); */
		//$("#assessmentRegisterTaskInstructor").find("input[name='panjeongMethod'][value='" + resultList[0].panjeongMethod + "']").prop("checked", true);
		//$("#assessmentRegisterTaskInstructor").find("#gijunBiyul").val(resultList[0].gijunBiyul);
	},
	selectList : function(param) {
		console.log("sksksksk");
		var ajaxOption = {
				url : contextRoot + "/reserve/supervisor/support/formroom/selectSincheongList1.do",
				data : param,
				success : searchMunhangModal.selectListCallback
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback : function(responseData, resultList) {
		// 그리드 초기화
		searchMunhangModal.initGrid();
		
		var data = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < data.length; i++){
			data[i].stat = "R";
			data[i].id = "id_" + i;
			data[i].no = i + 1;
			data[i].sort = data[i].sort || "";	// 숫자형 컬럼값 문자형으로 변환
		}
		dataViewCommon.beginUpdate();
		dataViewCommon.setItems(data);
		dataViewCommon.endUpdate();
		
		gridCommon.setFocus();
		gridCommon.invalidate();
	},
    selectList2 : function(param) {
		console.log("sksksksk11", param.nyeondo);
		var ajaxOption = {
				url : contextRoot + "/reserve/supervisor/support/formroom/selectSincheongList2.do",
				data : {
					s_nyeondo		: param.nyeondo,
					s_gwajeongGb    : param.gwajeongGb,
					s_chasu			: param.chasu,
					s_sexCd			: $("#searchMunhangModal").find("#s_sexCd").val(),
					s_name			: $("#searchMunhangModal").find("#s_name").val(),
					s_gyegeupNm    	: $("#searchMunhangModal").find("#s_gyegeupNm").val(),
					s_budaeNm    	: $("#searchMunhangModal").find("#s_budaeNm").val()
				},
				success : searchMunhangModal.selectListCallback2
			};
			ajaxRequest(ajaxOption);
	}, 
    selectListCallback2 : function(responseData, resultList) {
		// 그리드 초기화
		searchMunhangModal.initGrid2();
		
		var data = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < data.length; i++){
			data[i].stat = "R";
			data[i].id = "id_" + i;
			data[i].no = i + 1;
			data[i].sort = data[i].sort || "";	// 숫자형 컬럼값 문자형으로 변환
		}
		dataViewCommon2.beginUpdate();
		dataViewCommon2.setItems(data);
		dataViewCommon2.endUpdate();
		
		gridCommon2.setFocus();
		gridCommon2.invalidate();
	}, 
	//---------------------------------------------------
	// 배정 취소 버튼
	//---------------------------------------------------
	cancelBeaseong : function() {
		//const $modal = $('#searchMunhangModal');
		/* const formData = $modal.find('#feeCalcForm').serializeFormData();
		
		if (formData.exitDate) {
		    formData.exitDate = formData.exitDate.replace(/-/g, '');
		} */

		//console.log("정제된 formData:", formData);
		var data = searchMunhangModal.selectedItem
		console.log("정제된 data:", data);
		
		
		/* if (data.ipgyoYn == "Y") {
			warningModal.show("확인", "이미 입실처리된 교육생이므로 배정을 취소할 수 없습니다.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				/* $modal.find('#s_sdate').focus(); */
			//});
			//return;
		//} */
		
		/* if ($modal.find('#s_edate').val() == null || $modal.find('#s_edate').val() === "") {
			warningModal.show("확인", "성적 이의신청 종료일자를 입력하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$modal.find('#s_edate').focus();
			});
			return;
		}
		if ($modal.find('#s_sdate').val().replace(/-/g, "") > $modal.find('#s_edate').val().replace(/-/g, "")) {
			warningModal.show("확인", "성적 이의신청기간을 올바르게 입력하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$modal.find('#s_sdate').focus();
			});
			return;
		}
		console.log("submitRegisterTrainingForm1 : ",$modal.find('#submitRegisterTrainingForm').serializeFormData());  */
		try {
			// 1차 체크 요청
			/* ajaxRequest({				
				url: contextRoot + "/reserve/supervisor/support/charge/hwakjeonCheck1.do",
			    data: formData,
			    success: function(responseData) {			    	 
			    	console.log("responseDatazz", responseData);
			         console.log("cnt 확인", responseData.resultList);

			         const cnt = responseData.resultList?.[0] ?? 0;

			         if (cnt> 0) {
			             message = "이미 요금이 계산되었습니다.\n삭제 후 재 생성하시겠습니까?\n(요금이 확정된 대상자는 제외됩니다.)";
			         } else { */
			        message = "교육생의 호실배정을 취소하시겠습니까?";
			         //}
			         
			        confirmModal.show("확인", message);
			        $("#confirmModal").find(".confirm").off("click").on("click", function () {
			        	const ajaxOption = {
							url: contextRoot + "/reserve/supervisor/support/formroom/updateCancelBea.do",
							data: data,
							type: "post",
							dataType: "json",
							success: searchMunhangModal.submitRegisterTrainingCallback01
						}; 
			        	ajaxRequest(ajaxOption);
						/* $("#confirmModal").modal("hide"); // 혹시 안 닫혀 있으면 닫기
						setTimeout(async () => {
						searchMunhangModal.submitRegisterTrainingCallback01(result);
						}, 100); */
			        });
/* 			    }
			});   */  
		} catch (error) {
	        console.error("복사 생성 실패:", error);
	        dangerModal.show("오류", "복사 중 오류가 발생했습니다.");
	    }
	},
	submitRegisterTrainingCallback01 : function(responseData) {
		console.log(responseData.resultCode, "성공ㅅ");
		const $modal = $('#searchMunhangModal');
		if (responseData.resultCode == "0") {
			try {
				//$("#confirmModal").modal("hide"); // 혹시 안 닫혀 있으면 닫기
				alertModal.show("확인", responseData.resultMsg);
/* 				const copyResult = await $.ajax({
					url : contextRoot + "/assessment/cadet/grade/registerTraining/JeomsuJechul.do",
					data: $modal.find('#submitRegisterTrainingForm').serializeFormData(),
					type : "post",
					dataType : "json"
				});
				
				await searchMunhangModal.submitRegisterTrainingCallback02(copyResult); */

			} catch (error){
				console.error("성적 제출 실패:", error);
		        dangerModal.show("오류", "성적 제출 중 오류가 발생했습니다.");
			}
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	//---------------------------------------------------
	// 배정 버튼
	//---------------------------------------------------
	updatelBeaseong : function(param) {
		//const $modal = $('#searchMunhangModal');
		/* const formData = $modal.find('#feeCalcForm').serializeFormData();
		
		if (formData.exitDate) {
		    formData.exitDate = formData.exitDate.replace(/-/g, '');
		} */

		//console.log("정제된 formData:", formData);
		var data = searchMunhangModal.selectedItem2
		console.log("정제된 data:", data);
		
		
		/* if (data.ipgyoYn == "Y") {
			warningModal.show("확인", "이미 입실처리된 교육생이므로 배정을 취소할 수 없습니다.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				/* $modal.find('#s_sdate').focus(); */
			//});
			//return;
		//} */
		
		/* if ($modal.find('#s_edate').val() == null || $modal.find('#s_edate').val() === "") {
			warningModal.show("확인", "성적 이의신청 종료일자를 입력하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$modal.find('#s_edate').focus();
			});
			return;
		}
		if ($modal.find('#s_sdate').val().replace(/-/g, "") > $modal.find('#s_edate').val().replace(/-/g, "")) {
			warningModal.show("확인", "성적 이의신청기간을 올바르게 입력하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$modal.find('#s_sdate').focus();
			});
			return;
		}
		console.log("submitRegisterTrainingForm1 : ",$modal.find('#submitRegisterTrainingForm').serializeFormData());  */
		try {
			// 1차 체크 요청
			/* ajaxRequest({				
				url: contextRoot + "/reserve/supervisor/support/charge/hwakjeonCheck1.do",
			    data: formData,
			    success: function(responseData) {			    	 
			    	console.log("responseDatazz", responseData);
			         console.log("cnt 확인", responseData.resultList);

			         const cnt = responseData.resultList?.[0] ?? 0;

			         if (cnt> 0) {
			             message = "이미 요금이 계산되었습니다.\n삭제 후 재 생성하시겠습니까?\n(요금이 확정된 대상자는 제외됩니다.)";
			         } else { */
			        message = "교육생을 배정하시겠습니까?";
			         //}
			         
			        confirmModal.show("확인", message);
			        $("#confirmModal").find(".confirm").off("click").on("click", function () {
			        	const ajaxOption = {
							url: contextRoot + "/reserve/supervisor/support/formroom/updateBea.do",
							data: {
								geonmulCd		: param.geonmulCd,
								hosilCd    		: param.hosilCd,
								nyeondo			: data.nyeondo,
								gwajeongGb    	: data.gwajeongGb,
								chasu			: data.chasu,
								hakbeon    		: data.hakbeon,
							},
							type: "post",
							dataType: "json",
							success: searchMunhangModal.submitRegisterTrainingCallback02
						}; 
			        	ajaxRequest(ajaxOption);
						/* $("#confirmModal").modal("hide"); // 혹시 안 닫혀 있으면 닫기
						setTimeout(async () => {
						searchMunhangModal.submitRegisterTrainingCallback01(result);
						}, 100); */
			        });
/* 			    }
			});   */  
		} catch (error) {
	        console.error("복사 생성 실패:", error);
	        dangerModal.show("오류", "복사 중 오류가 발생했습니다.");
	    }
	},
	submitRegisterTrainingCallback02 : function(responseData) {
		console.log(responseData.resultCode, "성공ㅅ");
		const $modal = $('#searchMunhangModal');
		if (responseData.resultCode == "0") {
			try {
				//$("#confirmModal").modal("hide"); // 혹시 안 닫혀 있으면 닫기
				alertModal.show("확인", responseData.resultMsg);
/* 				const copyResult = await $.ajax({
					url : contextRoot + "/assessment/cadet/grade/registerTraining/JeomsuJechul.do",
					data: $modal.find('#submitRegisterTrainingForm').serializeFormData(),
					type : "post",
					dataType : "json"
				});
				
				await searchMunhangModal.submitRegisterTrainingCallback02(copyResult); */

			} catch (error){
				console.error("성적 제출 실패:", error);
		        dangerModal.show("오류", "성적 제출 중 오류가 발생했습니다.");
			}
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 리턴값 설정
	//---------------------------------------------------
	setReturnItem : function() {
		if (gridCommon.activeRow === undefined || gridCommon.activeRow === null) {
			warningModal.show("확인", "부서를 선택하십시오.");
			return false;
		}
		
		var activePage = paginationCommon.getCurrentPage();
		var activeRow = gridCommon.activeRow + (paginationCommon._options.itemsPerPage * (paginationCommon.getCurrentPage() - 1));

		// 리턴값 설정
		searchMunhangModal.returnItem = {
			buseoNm : gridCommon.data.items[activeRow].buseoNm,
			buseoCd : gridCommon.data.items[activeRow].buseoCd,
		};
		
		return true;
	},
	
	setDatas : function() {
		// 그리드 초기화
		const $modal = $('#searchMunhangModal');
		$modal.find('#s_sexCd').val('');        // 성별
		$modal.find('#s_name').val('');         // 성명
		$modal.find('#s_gyegeupNm').val('');    // 계급
		$modal.find('#s_budaeNm').val('');      // 소속부대
	},
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// 그리드 초기화
		searchMunhangModal.initGrid();
		searchMunhangModal.initGrid2();

		$("#searchMunhangModal").find("input[name=s_buseoNm]").val('');
		searchMunhangModal.returnItem = null;
		searchMunhangModal.paramItem = null;
	}
};
	
</script>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 부서검색 모달 (buseo_p) -->
<div class="modal fade" id="searchSuksoBaeseongModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">호실 배정관리</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			</div>
			<div class="modal-body">
				<div class="d-flex justify-content-between align-items-center mb-2">
				   <form class="col-sm-12" name="detailForm" id="detailForm" style="padding-right: 0px;">
					 <table style="width: 100%; border-collapse: collapse; border: 1px solid #ccc; font-size: 14px;">
					    <thead>
					      <tr style="background-color: #e5e5e5;">
					        <th colspan="6" style="text-align: center; padding: 6px; border: 1px solid #ccc;">숙소 기본정보</th>
					      </tr>
					    </thead>
					    <tbody>
					      <tr>
					        <th style="text-align: center; padding: 4px; border: 1px solid #ccc;">배정호실</th>
					        <td style="padding: 4px; border: 1px solid #ccc;">
					          <input type="text" class="form-control form-control-sm" name="roomNo" id="roomNo" style="width: 100%; height: 26px; padding: 2px;" />
					        </td>
					        <th style="text-align: center; padding: 4px; border: 1px solid #ccc;">기준인원</th>
					        <td style="padding: 4px; border: 1px solid #ccc;">
					          <input type="text" class="form-control form-control-sm" name="standardCnt" id="standardCnt" style="width: 100%; height: 26px; padding: 2px;" />
					        </td>
					        <th style="text-align: center; padding: 4px; border: 1px solid #ccc;">호실구분</th>
					        <td style="padding: 4px; border: 1px solid #ccc;">
					          <input type="text" class="form-control form-control-sm" name="roomType" id="roomType" style="width: 100%; height: 26px; padding: 2px;" />
					        </td>
					      </tr>
					    </tbody>
					  </table>
					</form>
				</div>
				<!-- 배정인원 영역 -->
				<div class="d-flex justify-content-between align-items-center mb-2">
				  <div>
				      <i class="bx bx-right-arrow me-1"></i> 현재 배정인원
				  </div>
				  <div class="d-flex gap-1">
				    <button type="button" class="btn btn-sm btn-outline-primary" name="btnBeaseongCancel" id="btnBeaseongCancel" >
				      	 배정취소
				    </button>
				    <button type="button" class="btn btn-sm btn-outline-primary" name="btnCancel" id="btnCancel" data-bs-dismiss="modal">
				      	 닫기
				    </button>
				  </div>
				</div>
				
				<!-- 리스트 영역 -->
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<!-- <div class="row align-items-center mb-2">
							<div class="col text-end" id="rowCnt">총 0 건</div>
						</div> -->
						<div class="row align-items-center">
							<div class="col-12 d-flex" id="searchSuksoBaeseongModal-myContainer">
								<div id="searchSuksoBaeseongModal-myGrid" class="slick-container alpine-theme w-100"></div>
							</div>
							<div id="searchSuksoBaeseongModal-pagination" class="tui-pagination"></div>
						</div>
					</div>
				</div>		
				
				<!-- 미배정인원 영역 -->
				<div class="d-flex justify-content-between align-items-center mb-2">
				  <div>
				      <i class="bx bx-right-arrow me-1"></i> 미배정인원
				  </div>
				  <div class="d-flex gap-1">
				    <button type="button" class="btn btn-sm btn-outline-primary" name="btnSet" id="btnSet">
				      	 초기화
				    </button>
				    <button type="button" class="btn btn-sm btn-outline-primary" name="btnSearch" id="btnSearch">
				      	 조회
				    </button>
				    <button type="button" class="btn btn-sm btn-outline-primary" name="btnBeaseongUpdate" id="btnBeaseongUpdate">
				       	 배정
				    </button>
				  </div>
				</div>
				<!-- 검색 영역 -->
				<div class="card mb-1">
				  <div class="card-body" style="padding: 8px; overflow-x: auto;">
				    <div class="d-flex align-items-center flex-nowrap gap-2" style="min-width: max-content;">
				      <label class="mb-0" style="width: 40px;">성별</label>
				      <select type="text" class="form-control form-control-sm" style="width: 60px;" name="s_sexCd" id="s_sexCd" title="성별"></select>
				
				      <label class="mb-0" style="width: 40px;">성명</label>
				      <input type="text" class="form-control form-control-sm" style="width: 100px;" name="s_name" id="s_name" title="성명">
				
				      <label class="mb-0" style="width: 40px;">계급</label>
				      <input type="text" class="form-control form-control-sm" style="width: 100px;" name="s_gyegeupNm" id="s_gyegeupNm" title="계급">
				
				      <label class="mb-0" style="width: 60px;">소속부대</label>
				      <input type="text" class="form-control form-control-sm" style="width: 150px;" name="s_budaeNm" id="s_budaeNm" title="소속부대" >
				    </div>
				  </div>
				</div>
				
				<!-- 리스트 영역 -->
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<!-- <div class="row align-items-center mb-2">
							<div class="col text-end" id="rowCnt">총 0 건</div>
						</div> -->
						<div class="row align-items-center">
							<div class="col-12 d-flex" id="searchSuksoBaeseongModal-myContainer2" style="height: 200px;">
								<div id="searchSuksoBaeseongModal-myGrid2" class="slick-container alpine-theme w-100" style="height: 100%;"></div>
							</div>
							<div id="searchSuksoBaeseongModal-pagination2" class="tui-pagination"></div>
						</div>
					</div>
				</div>		
				
				<div style="color: red; font-size: 13px; line-height: 1.6; margin-top: 8px;">
					  ※ 배정처리 : 미배정인원 표에서 배정하고자 하는 인원을 더블클릭합니다.<br>
					  ※ 배정취소 : 현재 배정인원 표에서 배정취소하고자 하는 인원을 더블클릭합니다.<br>
					  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;단, 이미 입실처리된 인원은 배정취소할 수 없습니다.
				</div>

			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal">취소</button>
				<!-- <button type="button" class="btn btn-primary confirm">확인</button> -->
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
	$("#searchSuksoBaeseongModal").on('shown.bs.modal', function() {
		
		// 학적상태
	    $('#searchSuksoBaeseongModal').find('#s_sexCd').setCommonCodeList({
		     daeCd       : 'CS180'
	 	    ,sayongYn	 : 'Y'
	      	,optionLabel : '전체'
	      	//,defaultValue: "11"
		});
		const param = searchSuksoBaeseongModal.paramItem;
		console.log("paramp", param);
		// 1. input 값 세팅
		setInputFormat();
		
		// 그리드 초기화
		searchSuksoBaeseongModal.initGrid();
		searchSuksoBaeseongModal.initGrid2();
		//searchSuksoBaeseongModal.initGrid2();
		searchSuksoBaeseongModal.selectFormList(param);
		// 조회
		searchSuksoBaeseongModal.selectList(param);
		//searchSuksoBaeseongModal.selectList2(param);
		$("#searchSuksoBaeseongModal").find("input[name=s_buseoNm]").focus();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#searchSuksoBaeseongModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#searchSuksoBaeseongModal').on('hidden.bs.modal', function() {
    	searchSuksoBaeseongModal.reset();
    });
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#searchSuksoBaeseongModal").find("#btnSearch").on("click", function() {
		const param = searchSuksoBaeseongModal.paramItem;
		console.log(param, "paradddd");
		searchSuksoBaeseongModal.selectList2(param);
	});
	// 초기화
	$("#searchSuksoBaeseongModal").find("#btnSet").on("click", function() {
		searchSuksoBaeseongModal.setDatas();
	});
	// 배정취소
	$("#searchSuksoBaeseongModal").find("#btnBeaseongCancel").on("click", function() {
		searchSuksoBaeseongModal.cancelBeaseong();
	});
	// 배정
	$("#searchSuksoBaeseongModal").find("#btnBeaseongUpdate").on("click", function() {
		const param = searchSuksoBaeseongModal.paramItem;
		searchSuksoBaeseongModal.updatelBeaseong(param);
	});
});

//==================================================
// 부서검색 모달 인스턴스 변수
//==================================================
var searchSuksoBaeseongModal = {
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
		searchSuksoBaeseongModal.paramItem = item;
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
		gridCommon = new Slick.Grid("#searchSuksoBaeseongModal-myGrid", dataViewCommon, columnsCommon, optionsCommon);
		gridCommon.setSelectionModel(new Slick.RowSelectionModel());
	  	
	  	// 페이징 처리
	    paginationCommon = new tui.Pagination('#searchSuksoBaeseongModal-pagination', {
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
			$('#searchSuksoBaeseongModal').find('#rowCnt').text("총 " + args.itemCount + " 건");
			paginationCommon.reset(args.itemCount);
		});
		
		dataViewCommon.onRowsChanged.subscribe(function (e, args) {
			gridCommon.invalidateRows(args.rows);
			gridCommon.render();
		});
		
		gridCommon.onDblClick.subscribe(function (e, args) {
			// 확인 이벤트 실행
			$("#searchSuksoBaeseongModal").find(".confirm").trigger("click");
		});
		
		gridCommon.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = dataViewCommon.getItem(args.rows[0]);
			searchSuksoBaeseongModal.selectedItem = item;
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
		gridCommon2 = new Slick.Grid("#searchSuksoBaeseongModal-myGrid2", dataViewCommon2, columnsCommon2, optionsCommon2);
		gridCommon2.setSelectionModel(new Slick.RowSelectionModel());
	  	
	  	// 페이징 처리
	    paginationCommon2 = new tui.Pagination('#searchSuksoBaeseongModal-pagination2', {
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
			//$('#searchSuksoBaeseongModal').find('#rowCnt').text("총 " + args.itemCount + " 건");
			paginationCommon2.reset(args.itemCount);
		});
		
		dataViewCommon2.onRowsChanged.subscribe(function (e, args) {
			gridCommon2.invalidateRows(args.rows);
			gridCommon2.render();
		});
		
		gridCommon2.onDblClick.subscribe(function (e, args) {
			// 확인 이벤트 실행
			$("#searchSuksoBaeseongModal").find(".confirm").trigger("click");
		});
		
		gridCommon2.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = dataViewCommon2.getItem(args.rows[0]);
			searchSuksoBaeseongModal.selectedItem2 = item;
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
					s_buseoNm: $("#searchSuksoBaeseongModal").find("#s_buseoNm").val(),
				},
				success : searchSuksoBaeseongModal.selectListCallback
			};
			ajaxRequest(ajaxOption);
	}, */
	selectFormList : function(param) {
		console.log(param, "psp");
		var ajaxOption = {
				url : contextRoot + "/reserve/supervisor/support/formroom/selectFormData.do",
				data : param,
				success : searchSuksoBaeseongModal.selectFormListCallback
			};
			ajaxRequest(ajaxOption);
	},
	selectFormListCallback : function(responseData, resultList) {
		console.log("resultList : ",resultList[0]);
		const form = $('#searchSuksoBaeseongModal').find('#detailForm');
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
				success : searchSuksoBaeseongModal.selectListCallback
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback : function(responseData, resultList) {
		// 그리드 초기화
		searchSuksoBaeseongModal.initGrid();
		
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
					s_sexCd			: $("#searchSuksoBaeseongModal").find("#s_sexCd").val(),
					s_name			: $("#searchSuksoBaeseongModal").find("#s_name").val(),
					s_gyegeupNm    	: $("#searchSuksoBaeseongModal").find("#s_gyegeupNm").val(),
					s_budaeNm    	: $("#searchSuksoBaeseongModal").find("#s_budaeNm").val()
				},
				success : searchSuksoBaeseongModal.selectListCallback2
			};
			ajaxRequest(ajaxOption);
	}, 
    selectListCallback2 : function(responseData, resultList) {
		// 그리드 초기화
		searchSuksoBaeseongModal.initGrid2();
		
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
		//const $modal = $('#searchSuksoBaeseongModal');
		/* const formData = $modal.find('#feeCalcForm').serializeFormData();
		
		if (formData.exitDate) {
		    formData.exitDate = formData.exitDate.replace(/-/g, '');
		} */

		//console.log("정제된 formData:", formData);
		var data = searchSuksoBaeseongModal.selectedItem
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
							success: searchSuksoBaeseongModal.submitRegisterTrainingCallback01
						}; 
			        	ajaxRequest(ajaxOption);
						/* $("#confirmModal").modal("hide"); // 혹시 안 닫혀 있으면 닫기
						setTimeout(async () => {
						searchSuksoBaeseongModal.submitRegisterTrainingCallback01(result);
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
		const $modal = $('#searchSuksoBaeseongModal');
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
				
				await searchSuksoBaeseongModal.submitRegisterTrainingCallback02(copyResult); */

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
		//const $modal = $('#searchSuksoBaeseongModal');
		/* const formData = $modal.find('#feeCalcForm').serializeFormData();
		
		if (formData.exitDate) {
		    formData.exitDate = formData.exitDate.replace(/-/g, '');
		} */

		//console.log("정제된 formData:", formData);
		var data = searchSuksoBaeseongModal.selectedItem2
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
							success: searchSuksoBaeseongModal.submitRegisterTrainingCallback02
						}; 
			        	ajaxRequest(ajaxOption);
						/* $("#confirmModal").modal("hide"); // 혹시 안 닫혀 있으면 닫기
						setTimeout(async () => {
						searchSuksoBaeseongModal.submitRegisterTrainingCallback01(result);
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
		const $modal = $('#searchSuksoBaeseongModal');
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
				
				await searchSuksoBaeseongModal.submitRegisterTrainingCallback02(copyResult); */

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
		searchSuksoBaeseongModal.returnItem = {
			buseoNm : gridCommon.data.items[activeRow].buseoNm,
			buseoCd : gridCommon.data.items[activeRow].buseoCd,
		};
		
		return true;
	},
	
	setDatas : function() {
		// 그리드 초기화
		const $modal = $('#searchSuksoBaeseongModal');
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
		searchSuksoBaeseongModal.initGrid();
		searchSuksoBaeseongModal.initGrid2();

		$("#searchSuksoBaeseongModal").find("input[name=s_buseoNm]").val('');
		searchSuksoBaeseongModal.returnItem = null;
		searchSuksoBaeseongModal.paramItem = null;
	}
};
	
</script>

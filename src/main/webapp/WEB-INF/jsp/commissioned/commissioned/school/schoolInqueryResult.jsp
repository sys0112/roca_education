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

<div class="page-content" id="commissionedSchoolInqueryResult" style="padding: 0.25rem 3px 3px 3px">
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
		<div class="card-body d-flex flex-row" style="padding: 8px;">
				<!-- 검색 영역 -->
				<div class="d-flex flex-row align-items-left gap-2">
					<!-- 좌측 -->
					<div class="d-flex flex-column gap-2 col-2">
						<div class="d-flex gap-2">
							<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
						</div>
					</div>
					<!-- 중간 -->
					<div class="d-flex flex-column gap-2 col-3">
						<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택">
						</select>
						<select class="form-select form-select-sm" name="s_gwonyeokGb" id="s_gwonyeokGb" title="권역구분 선택">
						</select>
					</div>
					<!-- 우측 -->
					<div class="d-flex flex-column gap-2 col-5">
						<div class="d-flex flex-row flex-fill gap-2">
							<input type="text" class="form-control form-control-sm" name="s_sagwanNo" id="s_sagwanNo" placeholder="후보생 번호" title="후보생 번호">
							<button type="button" class="btn btn-sm btn-outline-primary" id="s_btnSearchCadet">
								<i class="bx bx-search"></i>
							</button>
							<input type="text" class="form-control form-control-sm" name="s_kname" id="s_kname" placeholder="후보생 이름" title="후보생 이름" readonly disabled tabindex="-1">
						</div>
						<div class="col-4 d-flex gap-2">
							<div class="col-md-auto">
								<div class="d-flex align-items-center gap-2 flex-fill">
								<label class="form-label mb-1">제출여부</label><br />
								<div class="form-check form-check-inline">
									<input class="form-check-input" type="radio" name="s_jechulYn" id="s_jechulYn_ALL"  value="" checked />
									<label class="form-check-label" for="s_jechulYn_ALL">전체</label>
								</div>
								<div class="form-check form-check-inline">
									<input class="form-check-input" type="radio" name="s_jechulYn" id="s_jechulYn_Y" value="Y" />
									<label class="form-check-label" for="s_jechulYn_Y">제출</label>
								</div>
								<div class="form-check form-check-inline">
									<input class="form-check-input" type="radio" name="s_jechulYn" id="s_jechulYn_N" value="N" />
									<label class="form-check-label" for="s_jechulYn_N">미제출</label>
								</div>
							</div>
						</div>
					</div>
				</div>
				<!-- 조회 버튼 영역 -->
				<div class="d-flex align-items-start">
					<button type="button" class="btn btn-sm btn-outline-primary"
						id="btnSelect01">
						<i class="bx bx-search"></i> 조회
					</button>
				</div>
			</div>
		</div>
	</div>
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-12">
					<div class="row justify-content-between mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">학군사관 임관 적부 심의 대상자</div>
						</div>
						<div class="col-sm-auto d-flex align-items-center gap-2">
							<span class="text-nowrap">임관적부심의 결과</span>
							<select class="form-select form-select-sm" id="s_gubun" title="적부심의 결과"></select>
							<div class="col-sm-auto">
								<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnInsert"><i class="bx bx-check-square"></i>일괄적용</button>
							</div> 
							<div class="col-sm-auto">
								<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave"><i class="bx bx-check-square"></i>저장</button>
							</div> 
							<div class="col-sm-auto text-end" style="max-width: 100px;" id="rowCnt01">총 0 건</div>
						</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12 d-flex" id="commissionedSchoolInqueryResult-myContainer01">
							<div id="commissionedSchoolInqueryResult-myGrid01" class="slick-container alpine-theme"></div>
						</div>
						<div id="commissionedSchoolInqueryResult-pagination01" class="tui-pagination"></div>
					</div>
				</div>
			</div>
		</div>
	</div>		
<script>
Slick.Editors.Select = function (args) {
	var $select;
	var defaultValue;
	var scope = this;

	this.init = function () {
		var option_str = "";
		var options = args.column.editorArgs.options || [];
		for (var i = 0; i < options.length; i++) {
			option_str += "<option value='" + options[i].value + "'>" + options[i].text + "</option>";
		}

		$select = $("<SELECT tabIndex='0' class='editor-select'>" + option_str + "</SELECT>");
		$select.appendTo(args.container);
		$select.focus();
	};

	this.destroy = function () {
		$select.remove();
	};

	this.focus = function () {
		$select.focus();
	};

	this.loadValue = function (item) {
		defaultValue = item[args.column.field];
		$select.val(defaultValue);
	};

	this.serializeValue = function () {
		return $select.val();
	};

	this.applyValue = function (item, state) {
		item[args.column.field] = state;
	};

	this.isValueChanged = function () {
		return ($select.val() != defaultValue);
	};

	this.validate = function () {
		return {
			valid: true,
			msg: null
		};
	};

	this.init();
};
</script>
<script>
$(document).ready(function() {
	var commissionedSchoolInqueryResult = {
		//---------------------------------------------------
		// 페이지 변수
		//---------------------------------------------------
		menuInfo : null,
		resizer01 : null,
		pagination01 : null,
		grid01 : null,
		dataView01 : null,
		data01 : {},
		columns01 : [],
		options01 : {
			editable: true,
			enableAddRow: false,
			enableCellNavigation: true,
			enableColumnReorder: false,
			forceFitColumns: true,
			rowHeight: 30,
			headerHeight: headerHeight * 2, // 2줄 헤더
			createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
		},
		//---------------------------------------------------
		// 헤더 Grouping 함수
		//---------------------------------------------------
		createHeaderRow01 : function() {
			var header = commissionedSchoolInqueryResult.grid01.getHeader();
			var headerColumnWidthDiff = commissionedSchoolInqueryResult.grid01.getHeaderColumnWidthDiff();
			const columns = commissionedSchoolInqueryResult.grid01.getColumns();

			var preHeaderPanelElm = commissionedSchoolInqueryResult.grid01.getPreHeaderPanel();
			preHeaderPanelElm.innerHTML = "";
			preHeaderPanelElm.className = "slick-header-columns";
			preHeaderPanelElm.style.left = "-1000px";
			preHeaderPanelElm.style.width = `\${commissionedSchoolInqueryResult.grid01.getHeadersWidth()}px`;
			preHeaderPanelElm.parentElement.classList.add("slick-header");
			preHeaderPanelElm.parentElement.classList.add("slick-group-header");
			preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
			
			var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

			for (var i = 0; i < columns.length; i++) {
				m = columns[i];
				
				if ($("#commissionedSchoolInqueryResult").find("#" + m.id + "_colspan")[0]) {
					header.removeChild($("#commissionedSchoolInqueryResult").find("#" + m.id + "_colspan")[0]);
				}
				
				if (m) {
					if (lastColumnGroup === m.columnGroup && i>0) {
						widthTotal += m.width;
						headerElm.style.width = `\${widthTotal - headerColumnWidthDiff}px`;
					} else {
						widthTotal = m.width;
						headerElm = document.createElement("div");
						headerElm.className = "slick-group-header-span slick-group-header-cell slick-header-column";
						headerElm.style.width = `\${m.width - headerColumnWidthDiff}px`;
						headerElm.dataset.group = m.columnGroup || "";
		
						const spanElm = document.createElement("span");
						spanElm.className = "slick-column-name";
						spanElm.textContent = m.columnGroupText || "";
						headerElm.appendChild(spanElm);
						if (spanElm.textContent == "") headerElm.classList.remove("slick-group-header-span");
						preHeaderPanelElm.appendChild(headerElm);
					}
					
					// 헤더 Merge 처리 시작
					if (i>0 && m.headerColspan && lastColumnGroup != m.columnGroup) {
						// 병합 대상 첫번째 컬럼 정보
						var info = {"id": m.id, "left": $("#"+ commissionedSchoolInqueryResult.grid01.getHeaderColumn(m.id).id).position().left};
						mergeStartInfo.push(info);
					}
					
					if (m.headerColspan && (i == (columns.length-1) || m.columnGroup != columns[i+1].columnGroup)) {
						var mergeCol = headerElm.cloneNode(true);
						mergeCol.id = m.id + "_colspan";
						//mergeCol.classList.remove("slick-group-header-span");
						mergeCol.style.position = "absolute";
						//mergeCol.style.backgroundColor = "var(--alpine-header-bg-color,#f8f8f8)";
						mergeCol.style.left = mergeStartInfo.pop().left + "px";
						header.appendChild(mergeCol);
					}
					
					if (m.headerColspan) {
						// 헤더 Merge 대상 컬럼인 경우  height, top 조정
						$("#"+ commissionedSchoolInqueryResult.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
						$("#"+ commissionedSchoolInqueryResult.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
					}
					// 헤더 Merge 처리 끝		        

					lastColumnGroup = m.columnGroup;
				}
			}
		},
		//---------------------------------------------------
		// 전체 그리드 초기화 
		//---------------------------------------------------
		initGridAll : function() {
			commissionedSchoolInqueryResult.initGrid01();
			// 헤더 grouping 사용 그리드 헤더 다시 그리기
			commissionedSchoolInqueryResult.createHeaderRow01();
		},
		
		//---------------------------------------------------
		// grid01, dataView01 초기화 
		//---------------------------------------------------
		initGrid01 : function() {
			if (commissionedSchoolInqueryResult.dataView01) commissionedSchoolInqueryResult.dataView01.destroy();
			if (commissionedSchoolInqueryResult.grid01) commissionedSchoolInqueryResult.grid01.destroy();


			commissionedSchoolInqueryResult.columns01 = [
			  	{id: "seq"		,name: "No."				,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
				{id: "sagwanNo", name: "후보생번호"			,field: "sagwanNo", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
			  	{id: "kname"			,name: "성명"			,field: "kname"			,minWidth: 80	,cssClass: "text-center",resizable: true	,sortable: false},
				{id: "hakgundanNm", name: "소속", field: "hakgundanNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
				{id: "sexNm", name: "성별", field: "sexNm", minWidth: 80, cssClass: "text-center", resizable: true, sortable: false },
				{id: "birthDt", name: "생년월일", field: "birthDt", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false},				
				{id: "_selected_", name: "", field: "_selected_", maxWidth: 40, cssClass: "text-center", resizable: true, sortable: false, formatter: Slick.Formatters.Checkmark, editor: Slick.Editors.Checkbox},
				{id: "jeokbuRst", name: "최종결과", field: "jeokbuRst", minWidth: 40, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Select, editorArgs: {
					options: [
						{value: "", text: ""},
						{value: "01", text: "임관"},
						{value: "02", text: "유급"},
						{value: "03", text: "제적"}
					]
				},formatter: function(row, cell, value, columnDef, dataContext) {
					if (value === "01") return "임관";
					if (value === "02") return "유급";
					if (value === "03") return "제적";
					return value || "";
				}},
				{id: "isCount", name: "횟수(인성검사)", field: "isCount", minWidth: 80, cssClass: "text-center", resizable: true, sortable: false, columnGroup: "참고자료", columnGroupText: "참고자료", headerColspan: true},
				{id: "isYangho", name: "양호(인성검사)", field: "isYangho", minWidth: 80, cssClass: "text-center", resizable: true, sortable: false, columnGroup: "참고자료", columnGroupText: "참고자료",headerColspan: true},
				{id: "isGwangsim", name: "관심(인성검사)", field: "isGwangsim", minWidth: 80, cssClass: "text-center", resizable: true, sortable: false, columnGroup: "참고자료", columnGroupText: "참고자료",headerColspan: true},
				{id: "isJuui", name: "주의(인성검사)", field: "isJuui", minWidth: 80, cssClass: "text-center", resizable: true, sortable: false, columnGroup: "참고자료", columnGroupText: "참고자료",headerColspan: true},
				{id: "isBulga", name: "해석불가(인성검사)", field: "isBulga", minWidth: 80, cssClass: "text-center", resizable: true, sortable: false, columnGroup: "참고자료", columnGroupText: "참고자료",headerColspan: true},
				{id: "ugJonghap", name: "학군단장의견", field: "ugJonghap", minWidth: 80, cssClass: "text-center", resizable: true, sortable: false, columnGroup: "참고자료", columnGroupText: "참고자료",headerColspan: true},
				{id: "ugSangtae", name: "의견", field: "ugSangtae", minWidth: 80, cssClass: "text-center", resizable: true, sortable: false, columnGroup: "참고자료", columnGroupText: "참고자료",headerColspan: true}
			];

			// instantiate SlickGrid and SlickDataView
			commissionedSchoolInqueryResult.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
			commissionedSchoolInqueryResult.grid01 = new Slick.Grid("#commissionedSchoolInqueryResult-myGrid01", commissionedSchoolInqueryResult.dataView01, commissionedSchoolInqueryResult.columns01, commissionedSchoolInqueryResult.options01);
			commissionedSchoolInqueryResult.grid01.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));

			commissionedSchoolInqueryResult.resizer01 = new Slick.Plugins.Resizer({
			 	container: '#commissionedSchoolInqueryResult-myContainer01', // DOM element selector, can be an ID or a class name
			
			     // optionally define some padding and dimensions
			     rightPadding: 0,    // defaults to 0
			     bottomPadding: 90,  // defaults to 20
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
			commissionedSchoolInqueryResult.grid01.registerPlugin(commissionedSchoolInqueryResult.resizer01);
			
		  	// 페이징 처리
		    commissionedSchoolInqueryResult.pagination01 = new tui.Pagination('#commissionedSchoolInqueryResult-pagination01', {
		        totalItems: 0,
		        itemsPerPage: 20,
		        visiblePages: 10,
		    });
		    commissionedSchoolInqueryResult.dataView01.setPagingOptions({ pageSize: 20 });
		    commissionedSchoolInqueryResult.pagination01.on('beforeMove', function(eventData) {
				// 변경사항 반영
				commissionedSchoolInqueryResult.grid01.getEditController().commitCurrentEdit();
				commissionedSchoolInqueryResult.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });

				// 체크박스 행 선택기 사용하는 경우 전체 선택행 선택해제
				commissionedSchoolInqueryResult.grid01.setSelectedRows([]);
		    });
			
			// 총 건수 초기화
		    $('#commissionedSchoolInqueryResult').find('#rowCnt01').text("총 0 건");
		    
		    // 헤더 grouping 함수 있는 경우 실행
		    if (commissionedSchoolInqueryResult.createHeaderRow01) commissionedSchoolInqueryResult.createHeaderRow01();	    

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			commissionedSchoolInqueryResult.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
				commissionedSchoolInqueryResult.grid01.updateRowCount();
				commissionedSchoolInqueryResult.grid01.render();
				
				// 총 건수 표시
				$('#commissionedSchoolInqueryResult').find('#rowCnt01').text("총 " + args.itemCount + " 건");
				commissionedSchoolInqueryResult.pagination01.reset(args.itemCount);
			});
			
			commissionedSchoolInqueryResult.dataView01.onRowsChanged.subscribe(function (e, args) {
				commissionedSchoolInqueryResult.grid01.invalidateRows(args.rows);
				commissionedSchoolInqueryResult.grid01.render();
			});
			
			commissionedSchoolInqueryResult.grid01.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    commissionedSchoolInqueryResult.dataView01.sort(comparer, args.sortAsc);
			 	// 첫 페이지로 이동
				commissionedSchoolInqueryResult.pagination01.movePageTo(1);
			});

			commissionedSchoolInqueryResult.grid01.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				var activePage = commissionedSchoolInqueryResult.pagination01.getCurrentPage();
				var activeRow = commissionedSchoolInqueryResult.grid01.activeRow + (commissionedSchoolInqueryResult.pagination01._options.itemsPerPage * (commissionedSchoolInqueryResult.pagination01.getCurrentPage() - 1));
				if (args.item.stat == "R") commissionedSchoolInqueryResult.dataView01.items[activeRow].stat = "U";
				
			});
			
			// 헤더 grouping 관련 다시 그리기
			commissionedSchoolInqueryResult.grid01.onRendered.subscribe(function (e, args) {
				commissionedSchoolInqueryResult.createHeaderRow01();
			});

		},
		//---------------------------------------------------
		// 리스트 조회 
		//---------------------------------------------------
		selectList01 : function() {
			$.ajax({
				url : contextRoot + "/commissioned/commissioned/school/schoolInqueryResult/selectList.do",
				data : {
					s_year			: $('#commissionedSchoolInqueryResult').find("#s_year").val(),
					s_gwajeongGb	: $('#commissionedSchoolInqueryResult').find("#s_gwajeongGb").val(),
					s_hakgundanCd	: $('#commissionedSchoolInqueryResult').find("#s_hakgundanCd").val(),
					s_sagwanNo		: $('#commissionedSchoolInqueryResult').find("#s_sagwanNo").val(),
					adminYn			: "${LoginUserVO.assessmentAdminYn}",
					userId			: "${LoginUserVO.userId}",
				},
				type : 'POST',
				success : function(responseData){
					console.log("responseData : ",responseData);
					commissionedSchoolInqueryResult.selectListCallback01(responseData, responseData.resultList);
				}
			});
		},
		selectListCallback01 : function(responseData, resultList) {
			// 그리드 초기화
			commissionedSchoolInqueryResult.initGrid01();
			
			commissionedSchoolInqueryResult.data01 = resultList;
			console.log("resultList3 : ",resultList);
			// stat, id, No. 설정
			for (var i = 0; i < commissionedSchoolInqueryResult.data01.length; i++){
				commissionedSchoolInqueryResult.data01[i].stat 	= "R";
				commissionedSchoolInqueryResult.data01[i].id 	= "id_" + i;
				commissionedSchoolInqueryResult.data01[i].no 	= i + 1;
				commissionedSchoolInqueryResult.data01[i].sort 	= (commissionedSchoolInqueryResult.data01[i].sort) ? commissionedSchoolInqueryResult.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
				commissionedSchoolInqueryResult.data01[i].btnSearchGwamok= "검색";		// 버튼의 텍스트로 사용할 문구 설정
			}
			commissionedSchoolInqueryResult.dataView01.beginUpdate();
			commissionedSchoolInqueryResult.dataView01.setItems(commissionedSchoolInqueryResult.data01);
			commissionedSchoolInqueryResult.dataView01.endUpdate();
			
			commissionedSchoolInqueryResult.grid01.setFocus();
			commissionedSchoolInqueryResult.grid01.invalidate();
			
			// 첫번째 Row 선택
			commissionedSchoolInqueryResult.grid01.setActiveCell(0, 0);
		},
		//---------------------------------------------------
		// 검색조건 : 후보생 검색
		//---------------------------------------------------
		searchCadet : function(all) {
			// 후보생번호 입력값 있으면 후보생 검색창 조회조건 설정
			if ($('#commissionedSchoolInqueryResult').find('#s_sagwanNo').val().trim() != "" && all != "all") {
				$("#searchCadetModal").find("#s_sagwanNo").val($('#commissionedSchoolInqueryResult').find('#s_sagwanNo').val().trim());
			}

			// 후보생 검색 모달 열기
			openModalPopup("searchCadetModal");
			
			$("#searchCadetModal").find(".confirm").off("click").on("click", function() {
				if (!searchCadetModal.setReturnItem()) return;
				
				$('#commissionedSchoolInqueryResult').find('#s_sagwanNo').val(searchCadetModal.returnItem.sagwanNo);
				$('#commissionedSchoolInqueryResult').find('#s_kname').val(searchCadetModal.returnItem.kname);
				
				closeModalPopup("searchCadetModal");
			});
		}
	};

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	commissionedSchoolInqueryResult.initGridAll();

	//--------------------------------------------------- 
	// 메뉴정보 설정
	//---------------------------------------------------
	commissionedSchoolInqueryResult.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#commissionedSchoolInqueryResult').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
    	,item07		 : "Y"
    	,like		 : "1%"
    	,s_year		 : $('#commissionedSchoolInqueryResult').find("#s_year").val()
	});
	// 권역구분
	$('#commissionedSchoolInqueryResult').find('#s_gwonyeokGb').setCommonCodeList({
	     daeCd       : 'RA010'
    	 ,sayongYn 	 : "Y"
	    ,optionLabel : "전체"
	});
	// 학군단 셀렉트 박스 설정
    $('#commissionedSchoolInqueryResult').find('#s_hakgundanCd').setCommonCodeList({
        url  : contextRoot + "/assessment/assessment/standard/traineeMng/selectHakgundanList.do"
       ,code : 'hakgundanCd'
       ,name : 'hakgundanNm'
    	,optionLabel : "전체"
    });
	$('#commissionedSchoolInqueryResult').find('#s_gubun').setCommonCodeList({
		url  	     : contextRoot + "/commissioned/commissioned/school/schoolInqueryResult/selectJekbList.do"
	    ,valueField  : 'soCd'
		,labelField  : 'codeNm'
		,optionLabel : "선택"
	});

	$('#commissionedSchoolInqueryResult').find("#s_sagwanNo").on("keydown", function(e) {
		// 소속 검색 실행
		if (e.keyCode == 13) commissionedSchoolInqueryResult.searchCadet();
	});
	// 검색조건: 후보생 검색 버튼
	$('#commissionedSchoolInqueryResult').find("#s_btnSearchCadet").on("click", function(e) {
		// 소속 검색 실행
		commissionedSchoolInqueryResult.searchCadet("all");
	});

	// 검색조건: 연도 변경
	$('#commissionedSchoolInqueryResult').find("#s_year").on("change", function(e) {
		// 과정구분 select 설정
	    $('#commissionedSchoolInqueryResult').find('#s_gwajeongGb').setCommonCodeList({
	         daeCd  	 : 'DC010'
			,sayongYn 	 : "Y"
			,item02		 : "Y"
			,item07		 : "Y"
			,like		 : "1%"
	        ,s_year      : $('#commissionedSchoolInqueryResult').find("#s_year").val()
		});
	});

	//조회
	$('#commissionedSchoolInqueryResult').find("#btnSelect01").on("click", function() {
		commissionedSchoolInqueryResult.selectList01();
	});

	// 일괄적용 버튼 클릭
	$('#commissionedSchoolInqueryResult').find("#btnInsert").on("click", function() {
		var selectedValue = $('#commissionedSchoolInqueryResult').find("#s_gubun").val();
		if (!selectedValue) {
			alert("임관적부심의 결과를 선택해주세요.");
			return;
		}
		
		// 모든 행의 jeokbuRst 값을 변경
		var allItems = commissionedSchoolInqueryResult.dataView01.getItems();
		for (var i = 0; i < allItems.length; i++) {
			allItems[i].jeokbuRst = selectedValue;
			allItems[i].stat = "U"; // 수정 상태로 변경
		}
		
		// 그리드 새로고침
		commissionedSchoolInqueryResult.dataView01.refresh();
		commissionedSchoolInqueryResult.grid01.invalidate();
		
		alert("모든 행에 일괄 적용이 완료되었습니다.");
	});
});	
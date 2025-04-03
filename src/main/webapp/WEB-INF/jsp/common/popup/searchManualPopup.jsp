<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
 
<!-- 교범 검색 모달 (es_gyobeom_p) -->
<div class="modal fade" id="searchManualModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">교범 검색</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			</div>
			<div class="modal-body">
				<!-- 검색 영역 -->
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<div class="row align-items-center">
							<div class="col-sm-auto text-end" style="padding-right: 0px;">교범구분</div>
							<div class="col-sm-auto">
								<select class="form-select form-select-sm" name="s_gyobeomGb" id="s_gyobeomGb" title="교범구분 선택"></select>
							</div>
							<div class="col-sm-auto text-end" style="padding-right: 0px;">교범명/번호</div>
							<div class="col-sm-auto">
								<input type="text" class="form-control form-control-sm" placeholder="교범명/번호 입력..." name="s_name" id="s_name" />
							</div>
							<div class="col-sm">
								<button type="button" class="font-14 btn btn-sm btn-info btn-outline-primary" style="padding-top: 2px; padding-bottom: 2px;" name="btnSearch" id="btnSearch">검색</button>	
							</div>
						</div>
						<div class="row align-items-center">
							<div class="col-sm-auto text-end" style="padding-right: 0px;">교범분류</div>
							<div class="col-sm-auto">
								<select class="form-select form-select-sm" name="s_gyobeomBunryuCd" id="s_gyobeomBunryuCd" title="교범분류 선택"></select>
							</div>
						</div>
					</div>
				</div>
				
				<!-- 리스트 영역 -->
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<div class="row align-items-center mb-2">
							<div class="col text-end" id="rowCnt">총 0 건</div>
						</div>
						<div class="row align-items-center">
							<div class="col-12 d-flex" id="searchManualModal-myContainer">
								<div id="searchManualModal-myGrid" class="slick-container alpine-theme w-100"></div>
							</div>
							<div id="searchManualModal-pagination" class="tui-pagination"></div>
						</div>
					</div>
				</div>		

			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal">취소</button>
				<button type="button" class="btn btn-primary confirm">확인</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 모달 팝업 열림 이벤트
	$("#searchManualModal").on('shown.bs.modal', function() {
		// 그리드 초기화
		searchManualModal.initGrid();

		//---------------------------------------------------
		// 검색조건 select 설정
		//---------------------------------------------------
		// 교범구분
	    $('#searchManualModal').find('#s_gyobeomGb').setCommonCodeList({
		     daeCd       : 'ES010'
		    ,sayongYn	 : "Y"
	      	,optionLabel : '전체'
    	    ,callbackFunc : function() {
    	    }
		});
		// 교범분류
	    $('#searchManualModal').find('#s_gyobeomBunryuCd').setCommonCodeList({
	        url  	     : contextRoot + "/education/support/manual/registManualClass/selectManualClassList.do"
	        ,valueField  : 'gyobeomBunryuCd'
	        ,labelField  : 'gyobeomBunryuNm'
	        ,s_gyobeomGb : $('#searchManualModal').find("#s_gyobeomGb").val()
		    ,optionLabel : "전체"
		});
		
		// 조회
		searchManualModal.selectList();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#searchManualModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#searchManualModal').on('hidden.bs.modal', function() {
    	searchManualModal.reset();
    });
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 교범구분 변경
	$('#searchManualModal').find('#s_gyobeomGb').on("click", function() {
		// 교범분류 설정
	    $('#searchManualModal').find('#s_gyobeomBunryuCd').setCommonCodeList({
	        url  	     : contextRoot + "/education/support/manual/registManualClass/selectManualClassList.do"
	        ,valueField  : 'gyobeomBunryuCd'
	        ,labelField  : 'gyobeomBunryuNm'
	        ,s_gyobeomGb : $('#searchManualModal').find("#s_gyobeomGb").val()
		    ,optionLabel : "전체"
		});
	});
    
	// 조회
	$("#searchManualModal").find("#btnSearch").on("click", function() {
		searchManualModal.selectList();
	});
});

//==================================================
// 교범 검색 모달 인스턴스 변수
//==================================================
var searchManualModal = {
	//---------------------------------------------------
	// 리턴값 저장 변수
	//---------------------------------------------------
	returnItem : null,
		
	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow : function() {
		var header = gridCommon.getHeader();
	    var headerColumnWidthDiff = gridCommon.getHeaderColumnWidthDiff();
	    const columns = gridCommon.getColumns();

		var preHeaderPanelElm = gridCommon.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${gridCommon.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#searchManualModal").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#searchManualModal").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ gridCommon.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ gridCommon.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ gridCommon.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
		        }
		        // 헤더 Merge 처리 끝

		        lastColumnGroup = m.columnGroup;
    		}
    	}
	},
	
	//---------------------------------------------------
	// 그리드 초기화
	//---------------------------------------------------
	initGrid : function() {
		if (dataViewCommon) dataViewCommon.destroy();
		if (gridCommon) gridCommon.destroy();

		// 헤더 높이 조절
		optionsCommon.headerHeight = headerHeight*2;	// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		optionsCommon.createPreHeaderPanel = true;		// 헤더 grouping 사용하는 경우 사용되는 패널

		columnsCommon = [
		  	{id: "no"			,name: "No."	,field: "no"			,maxWidth:  40	,resizable: false	,sortable: false	,cssClass: 'text-center'},
		  	{id: "gyobeomGbNm"	,name: "교범구분"	,field: "gyobeomGbNm"	,minWidth: 100	,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "gyobeomNm"	,name: "교범명"	,field: "gyobeomNm"		,minWidth: 250	,resizable: true	,sortable: false	,cssClass: ''},
		  	{id: "deungrokNo"	,name: "등록번호"	,field: "deungrokNo"	,minWidth: 100	,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "suryang"		,name: "보유"		,field: "suryang"		,minWidth:  40	,resizable: true	,sortable: false	,cssClass: 'text-end'	,columnGroup: "수량"	,columnGroupText: "수량"		,headerColspan: true},
		  	{id: "daeyeoCnt"	,name: "대여"		,field: "daeyeoCnt"		,minWidth:  40	,resizable: true	,sortable: false	,cssClass: 'text-end'	,columnGroup: "수량"	,columnGroupText: "수량"		,headerColspan: true},
		  	{id: "janyeoCnt"	,name: "잔여"		,field: "janyeoCnt"		,minWidth:  40	,resizable: true	,sortable: false	,cssClass: 'text-end'	,columnGroup: "수량"	,columnGroupText: "수량"		,headerColspan: true},
		  	{id: "daegiCnt"		,name: "대기"		,field: "daegiCnt"		,minWidth:  40	,resizable: true	,sortable: false	,cssClass: 'text-end'	,columnGroup: "수량"	,columnGroupText: "수량"		,headerColspan: true},
		  	{id: "tongjeGbNm"	,name: "통제구분"	,field: "tongjeGbNm"	,minWidth: 100	,resizable: true	,sortable: false	,cssClass: 'text-center'},
		];

		// instantiate SlickGrid and SlickDataView
		dataViewCommon = new Slick.Data.DataView({ inlineFilters: true });
		gridCommon = new Slick.Grid("#searchManualModal-myGrid", dataViewCommon, columnsCommon, optionsCommon);
		gridCommon.setSelectionModel(new Slick.RowSelectionModel());
	  	
	  	// 페이징 처리
	    paginationCommon = new tui.Pagination('#searchManualModal-pagination', {
	        totalItems: 0,
	        itemsPerPage: 10,
	        visiblePages: 5
	    });
	    dataViewCommon.setPagingOptions({ pageSize: 10 });
	    paginationCommon.on('beforeMove', function(eventData) {
	    	dataViewCommon.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (searchManualModal.createHeaderRow) searchManualModal.createHeaderRow();	    

		//---------------------------------------------------
		// wire up model events to drive the grid
		//---------------------------------------------------
		dataViewCommon.onRowsOrCountChanged.subscribe(function (e, args) {
			gridCommon.updateRowCount();
			gridCommon.render();
			
			// 총 건수 표시
			$('#searchManualModal').find('#rowCnt').text("총 " + args.itemCount + " 건");
			paginationCommon.reset(args.itemCount);
		});
		
		dataViewCommon.onRowsChanged.subscribe(function (e, args) {
			gridCommon.invalidateRows(args.rows);
			gridCommon.render();
		});
		
		gridCommon.onDblClick.subscribe(function (e, args) {
			// 확인 이벤트 실행
			$("#searchManualModal").find(".confirm").trigger("click");
		});
		
		// 헤더 grouping 관련 다시 그리기
		gridCommon.onRendered.subscribe(function (e, args) {
			searchManualModal.createHeaderRow();
		});
	},
	
	//---------------------------------------------------
	// 조회
	//---------------------------------------------------
	selectList : function() {
		var ajaxOption = {
				url : contextRoot + "/common/selectManualList.do",
				data : {
					s_gyobeomGb			: $("#searchManualModal").find("#s_gyobeomGb").val(),
					s_gyobeomBunryuCd	: $("#searchManualModal").find("#s_gyobeomBunryuCd").val(),
					s_name				: $("#searchManualModal").find("#s_name").val(),
				},
				success : searchManualModal.selectListCallback
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback : function(responseData, resultList) {
		// 그리드 초기화
		searchManualModal.initGrid();
		
		var data = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < data.length; i++){
			data[i].stat		= "R";
			data[i].id 			= "id_" + i;
			data[i].no 			= i + 1;
			data[i].sort		= (data[i].sort) ? data[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			data[i].janyeoCnt 	= data[i].suryang - data[i].daeyeoCnt;	// 잔여수량 계산
		}
		dataViewCommon.beginUpdate();
		dataViewCommon.setItems(data);
		dataViewCommon.endUpdate();
		
		gridCommon.setFocus();
		gridCommon.invalidate();
	},
	
	//---------------------------------------------------
	// 리턴값 설정
	//---------------------------------------------------
	setReturnItem : function() {
		if (gridCommon.activeRow === undefined || gridCommon.activeRow === null) {
			warningModal.show("확인", "교범을 선택하십시오.");
			return false;
		}
		
		var activePage = paginationCommon.getCurrentPage();
		var activeRow = gridCommon.activeRow + (paginationCommon._options.itemsPerPage * (paginationCommon.getCurrentPage() - 1));

		// 리턴값 설정
		searchManualModal.returnItem = {
			deungrokNo 		: gridCommon.data.items[activeRow].deungrokNo,
			jaryoSangtae 	: gridCommon.data.items[activeRow].jaryoSangtae,
			jaryoSangtaeNm 	: gridCommon.data.items[activeRow].jaryoSangtaeNm,
			gyobeomNm		: gridCommon.data.items[activeRow].gyobeomNm,
			gyobeomNo		: gridCommon.data.items[activeRow].gyobeomNo,
			balhaengDt 		: gridCommon.data.items[activeRow].balhaengDt,
			gyobeomGb	 	: gridCommon.data.items[activeRow].gyobeomGb,
			gyobeomGbNm 	: gridCommon.data.items[activeRow].gyobeomGbNm,
			gyobeomBunryuCd	: gridCommon.data.items[activeRow].gyobeomBunryuCd,
			gyobeomBunryuNm	: gridCommon.data.items[activeRow].gyobeomBunryuNm,
			tongjeGb 		: gridCommon.data.items[activeRow].tongjeGb,
			tongjeGbNm 		: gridCommon.data.items[activeRow].tongjeGbNm,
			gyobeomWichi 	: gridCommon.data.items[activeRow].gyobeomWichi,
			bigo		 	: gridCommon.data.items[activeRow].bigo,
			suryang		 	: gridCommon.data.items[activeRow].suryang,
			daeyeoCnt	 	: gridCommon.data.items[activeRow].daeyeoCnt,
			janyeoCnt	 	: gridCommon.data.items[activeRow].janyeoCnt,
			daegiCnt	 	: gridCommon.data.items[activeRow].daegiCnt,
			inputDt		 	: gridCommon.data.items[activeRow].inputDt,
		};
		
		return true;
	},
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// 그리드 초기화
		searchManualModal.initGrid();

		$("#searchManualModal").find("#s_gyobeomGb").val('');
		$("#searchManualModal").find("#s_gyobeomBunryuCd").val('');
		$("#searchManualModal").find("#s_name").val('');
		searchManualModal.returnItem = null;
	}
};
	
</script>

<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<%-- 오늘날짜 yyyy-MM-dd --%>
<c:set var="now" value="<%=new java.util.Date()%>" />
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd" />
</c:set>

<div class="page-content gap-2" id="assessmentRegisterTraining"
	style="padding: 0.25rem 3px 3px 3px">
	<!--breadcrumb-->
	<div class="page-breadcrumb d-none d-sm-flex align-items-center mb-1">
		<div class="">
			<nav aria-label="breadcrumb">
				<ol class="breadcrumb mb-0 p-0">
					<li class="breadcrumb-item" style="font-size: 14px;"><i
						class="bx bx-home-alt"></i></li>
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
	  <div class="card-body" style="padding: 12px;">
	    <form name="searchForm" id="searchForm">
	      <input type="hidden" name="s_hakbeon" id="s_hakbeon" />
	      <input type="hidden" name="s_toesoYn" id="s_toesoYn" value="N"/>
	      <!-- input type="hidden" id="s_psJungdae" name="s_psJungdae" value="" -->
	
	      <div class="row">
	        <!-- 1칸: 훈련년도, 훈련과정 (수평) / 훈련명 -->
	        <div class="col-md-3"> <!-- 1칸 너비를 col-md-3 -->
	         	<!-- 첫 줄: 훈련년도, 훈련과정 -->
				<div class="d-flex align-items-center mb-2">
					<!-- 훈련년도 -->
					<div class="d-flex align-items-center me-2">
						<label class="form-label mb-0 me-2" style="width: 60px;">훈련년도</label>
						<input type="number" name="s_year" id="s_year" class="form-control form-control-sm text-center" style="width: 120px;" value="${SYSDATE.substring(0, 4)}" />
					</div>
					<!-- 과정구분 -->
					<div class="d-flex align-items-center">
						<label class="form-label mb-0 me-2" style="width: 60px;">과정구분</label>
						<select name="s_gwajeongGb" id="s_gwajeongGb" class="form-select form-select-sm" style="width: 120px;"></select>
					</div>
				</div>
				<!-- 둘째 줄: 훈련기수 훈련명 -->
			    <div class="d-flex align-items-center mb-2">
					<!-- 훈련기수 -->
					<div class="d-flex align-items-center me-2">
						<label class="form-label mb-0 me-2" style="width: 60px;">훈련기수</label>
						<select name="s_hunryeonChasu" id="s_hunryeonChasu" class="form-select form-select-sm" style="width: 120px;"></select>
					</div>
					<!-- 훈련과정 -->
					<div class="d-flex align-items-center">
						<label class="form-label mb-0 me-2" style="width: 60px;">훈련구분</label>
						<select name="s_hunryeonGb" id="s_hunryeonGb" class="form-select form-select-sm" style="width: 120px;"></select>
					</div>

					<!-- 훈련명 -->
					<!-- <div class="d-flex align-items-center">
						<label class="form-label mb-0 me-2" style="width: 60px;">훈련명</label>
						<select name="s_hunryeonGwajeong" id="s_hunryeonGwajeong" class="form-select form-select-sm" style="width: 120px;"></select>
					</div> -->
				</div>
	        </div>
	
	        <!-- 2칸: 권역구분 / 학군단 -->
	
	        <!-- 3칸: 성명 / 처리상태 -->
	        <!-- <div class="col-md-3"> -->
				 <!-- 3칸 너비 유지 -->
	          <!-- 첫 줄: 성명 -->
	          <!-- <div class="d-flex align-items-center mb-2">
	            <label class="form-label mb-0 me-2" style="width: 60px;">사용자</label>
	            <div class="input-group input-group-sm" style="width: 200px;">
					<input type="text" class="form-control form-control-sm" placeholder="사용자명 입력..." name="s_userNm" id="s_userNm" title="사용자명 입력" />
	              <button type="button" class="btn btn-outline-primary" id="s_btnSearchCadet">검색</button>
	              <input type="text" class="form-control text-center" name="s_kname" id="s_kname" disabled />
	            </div>
	          </div>
			   -->
	
	          <!-- 둘째 줄: 처리상태 -->
	          <!-- <div class="d-flex align-items-center">
	            <label class="form-label mb-0 me-2" style="width: 60px;">과목코드</label>
	            <select name="s_gwmokNm" id="s_gwmokNm" class="form-select form-select-sm" style="width: 120px;"></select>
	          </div> -->
	        <!-- </div> -->
	
	        <!-- 4칸: 조회 버튼 -->
	        <div class="col-md-2 d-flex align-items-center justify-content-end"> <!-- 4칸 너비를 col-md-3에서 col-md-2로 줄임 -->
	          <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i> 조회</button>
	        </div>
	        
	      </div>
	    </form>
	  </div>	
	</div>
	
	
	<!-- 리스트 영역 -->
	<div class="card mb-1" style="height: 300px;">
		<div class="card-body d-flex flex-row gap-2" style="padding: 8px;">
			<div class="card col-sm-6 overflow-scroll gap-2" style="height: 280px; padding: 8px; margin-bottom: 0">
				<div class="d-flex flex-row align-item-center">
					<div class="d-flex flex-row w-60">
						<div class="font-14 text-primary">
							<i class="bx bx-right-arrow"></i>
						</div>
						<div class="ms-1">평가과목</div>
					</div>
					<div class="col-sm text-end w-10" id="rowCnt01">총 0 건</div>
				</div>
				<div class="row align-items-center">
					<div class="col-sm-12" id="assessmentRegisterTraining-myContainer01">
						<div id="assessmentRegisterTraining-myGrid01" class="slick-container alpine-theme"></div>
					</div>
					<div id="assessmentRegisterTraining-pagination01" class="tui-pagination"></div>
				</div>
			</div>

			<div class="card col-sm-6 overflow-scroll gap-2" style="height: 280px; padding: 8px; margin-bottom: 0">
				<div class="d-flex flex-row align-items-center">
					<div class="col-sm-6 d-flex">
						<div class="font-14 text-primary">
							<i class="bx bx-right-arrow"></i>
						</div>
						<div class="ms-1">평가과목별 과제목록</div>
					</div>
					<div class="col-sm text-end w-10" id="rowCnt02">총 0 건</div>
				</div>
				<div class="row align-items-center">
					<div class="col-sm-12"
						id="assessmentRegisterTraining-myContainer02">
						<div id="assessmentRegisterTraining-myGrid02" class="slick-container alpine-theme"></div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- 평가상세  height : 120px-->
	<div class="card mb-1 w-100" style="height: 0px;">
		<div class="card-body d-flex align-items-center justify-content-center" style="padding: 0;">
			<div class="row g-0 w-100 h-100">		
				<!-- 왼쪽 열 -->
				<div class="col-4 pe-2 d-flex flex-column gap-1">
					<!-- 평가세부 라벨 -->
					<!--
						<div class="row g-0 h-100">
							<div
								class="col-4 fw-bold d-flex align-items-center justify-content-center"
								style="background-color: #cfe2ff;">평가내용</div>
							<div class="col-8 d-flex align-items-start ps-2 py-1"
								style="height: 100px;">
								<div id="pyeonggaNaeyong" class="w-100 h-100"
									style="overflow-y: auto; white-space: pre-wrap; padding: 5px; box-sizing: border-box;">
								</div>
							</div>
						</div>
					-->
				</div>

				<!-- 오른쪽 열 -->
				<div class="col-8 ps-2 d-flex flex-column flex-fill">
					<!-- 과제특성 -->
					<div class="d-flex flex-column h-100">
						<!-- 과제특성 행 -->
						<div class="row g-0 flex-grow-1" style="height: calc(100%/ 3);">
							<!-- 
							<div
								class="col-12 d-flex align-items-center h-100 flex-nowrap gap-2">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100 gap-2"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">과제특성</label>
									<div class="d-flex align-items-center flex-grow-1">
									<div class="d-flex gap-4  flex-ROW">
										<div class="form-check">
											<input type="checkbox" class="form-check-input"
												style="box-sizing: border-box;"> <label
												class="form-check-label ms-2">L&T</label>
										</div>
										<div class="form-check">
											<input type="checkbox" class="form-check-input"
												style="box-sizing: border-box;"> <label
												class="form-check-label ms-2">행동화</label>
										</div>
										<div class="form-check">
											<input type="checkbox" class="form-check-input"
												style="box-sizing: border-box;"> <label
												class="form-check-label ms-2">토의</label>
										</div>
										<div class="form-check">
											<input type="checkbox" class="form-check-input"
												style="box-sizing: border-box;"> <label
												class="form-check-label ms-2">과제물</label>
										</div>
										<div class="form-check">
											<input type="checkbox" class="form-check-input"
												style="box-sizing: border-box;"> <label
												class="form-check-label ms-2">요약</label>
										</div>
										<div class="form-check">
											<input type="checkbox" class="form-check-input"
												style="box-sizing: border-box;"> <label
												class="form-check-label ms-2">후행평가</label>
										</div>
									</div>
								</div>
							</div>
						</div>
						-->
						<!-- 평가제명 / 평가방법/ 가감점 사용 -->
						<!--
						<div class="row g-0 flex-grow-1" style="height: calc(100%/ 3);">
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">평가배점</label>
								<div
									class="d-flex align-items-center justify-content-center flex-grow-1">
									<span id="baejeom" class="ms-2"></span>
								</div>
							</div>
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">평가방법</label>
								<div
									class="d-flex align-items-center justify-content-center flex-grow-1">
									<span id="panjeongMethod"
										style="border: none; box-sizing: border-box;"> </span>
								</div>
							</div>
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100 gap-2"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">가감점사용</label>
								<div
									class="d-flex align-items-center justify-content-center flex-grow-1 gap-2">
									<input type="checkbox" class="form-check-input" id="gamjeomUse"
										style="box-sizing: border-box;"> <span
										id="gamjeomUseNm" style="box-sizing: border-box;"></span>
								</div>
							</div>
						</div>
						-->

						<!-- 평가구분 / 입력방법 / 가감점 기준-->
						<!--
						<div class="row g-0 flex-grow-1" style="height: calc(100%/ 3);">
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">평가구분</label>
								<div
									class="d-flex align-items-center justify-content-center flex-grow-1">
									<span id="pyeonggaGb"></span>
								</div>
							</div>
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">입력방법</label>
								<div
									class="d-flex align-items-center justify-content-center flex-grow-1">
									<span id="inputMethodNm"></span>
								</div>
							</div>
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">가감점기준</label>
								<div
									class="d-flex align-items-center justify-content-center flex-grow-1">
									<span id="gamjeomScore"></span>
								</div>
							</div>
						</div>
						-->
					</div>
				</div>
				</div>
			</div>
	    </div>
	</div>
	<div class="card mb-1 w-100" style="height: 280px;">
		<div class="card row-sm-6 overflow-scroll gap-2" style="height: 280px; padding: 8px; margin-bottom: 0">
			<div class="d-flex flex-row align-items-center">
				<div class="col-sm-6 d-flex">
					<div class="font-14 text-primary">
						<i class="bx bx-right-arrow"></i>
					</div>
					<div class="ms-1">후보생 목록</div>
				</div>
				<div class="col-sm text-end w-10" id="rowCnt03">총 0 명</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm-12" id="assessmentRegisterTraining-myContainer03">
					<div id="assessmentRegisterTraining-myGrid03" class="slick-container alpine-theme"></div>
				</div>
				<div id="assessmentRegisterTraining-pagination03" class="tui-pagination"></div>
			</div>
		</div>
	</div>
</div>



<script>	
	$(document).ready(function() {
		//---------------------------------------------------
		// 메뉴정보 설정
		//---------------------------------------------------
		assessmentRegisterTraining.menuInfo = ${menuInfo};
		//RNTC 기초자료 대조 및 기준 조회 필요
		// 과정구분
		$('#assessmentRegisterTraining').find('#s_gwajeongGb').setCommonCodeList({
			daeCd  	 : 'DC010'
			,sayongYn 	 : "Y"
			,item02		 : "Y"
			// ,defaultValue : "006"
			,callbackFunc : function() {
				// 훈련명 조회
				$('#assessmentRegisterTraining').find('#s_hunryeonChasu').setCommonCodeList({
					url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
					,valueField  : 'chasu'
					,labelField  : 'gisu'
					,s_year      : $('#assessmentRegisterTraining').find("#s_year").val()
					,s_gwajeongGb: $('#assessmentRegisterTraining').find("#s_gwajeongGb").val()
					,optionLabel : "기수 선택"
				});
			}
		});

		// 훈련구분
		$('#assessmentRegisterTraining').find('#s_hunryeonGb').setCommonCodeList({
			daeCd       : 'EE020'
			,sayongYn	 : 'Y'
			,optionLabel : "훈련구분 선택"
		});
		
		//이벤트 리스너
		$('#assessmentRegisterTraining').find("#s_year").on("change", function(e) {
			// 훈련명 select 설정
			$('#assessmentRegisterTraining').find('#s_hunryeonChasu').setCommonCodeList({
				url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
				,valueField  : 'chasu'
				,labelField  : 'gisu'
				,s_year      : $('#assessmentRegisterTraining').find("#s_year").val()
				,s_gwajeongGb: $('#assessmentRegisterTraining').find("#s_gwajeongGb").val()
				,optionLabel : "기수 선택"
			});
		});
		// 검색조건: 과정구분 변경
		$('#assessmentRegisterTraining').find("#s_gwajeongGb").on("change", function(e) {
			// 훈련명 select 설정
			$('#assessmentRegisterTraining').find('#s_hunryeonChasu').setCommonCodeList({
				url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
				,valueField  : 'chasu'
				,labelField  : 'gisu'
				,s_year      : $('#assessmentRegisterTraining').find("#s_year").val()
				,s_gwajeongGb: $('#assessmentRegisterTraining').find("#s_gwajeongGb").val()
				,optionLabel : "기수 선택"
			});
		});
		
		$('#assessmentRegisterTraining').find("#btnSelect01").on("click", function() {
			(async function() {
				try {
					await assessmentRegisterTraining.selectList01();
				} catch (error) {
					warningModal.show("에러", "데이터 조회 실패: " + error);
					return;
				}
			})();
		});
	})
	
	var assessmentRegisterTraining = {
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
			editable: true,
			enableAddRow: false,
			enableCellNavigation: true,
			enableColumnReorder: false,
			forceFitColumns: true,
			rowHeight: 30,
			headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		},
		options02 : {
			editable: true,
			enableAddRow: false,
			enableCellNavigation: true,
			enableColumnReorder: false,
			forceFitColumns: true,
			rowHeight: 30,
			headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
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
		panjeongMethodList : [],
		
		initGridAll : function() {
			assessmentRegisterTraining.initGrid01();
			assessmentRegisterTraining.initGrid02();
		},
		
		initGrid01 : function() {
			if (assessmentRegisterTraining.dataView01) assessmentRegisterTraining.dataView01.destroy();
			if (assessmentRegisterTraining.grid01) assessmentRegisterTraining.grid01.destroy();
			
			assessmentRegisterTraining.columns01 = [
			  	{id: "no"				,name: "No."	,field: "no"				,maxWidth: 40	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "gwamokGbNm"		,name: "과목구분"	,field: "gwamokGbNm"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "nyeondo"			,name: "연도"		,field: "nyeondo"			,minWidth: 100	,hidden: true},
			  	{id: "gwajeongGb"		,name: "과정구분"	,field: "gwajeongGb"		,minWidth: 100	,hidden: true},
			  	{id: "chasu"			,name: "훈련명"	,field: "chasu"				,minWidth: 100	,hidden: true},
			  	{id: "gwamokCd"			,name: "과목코드"	,field: "gwamokCd"			,minWidth: 60	,cssClass: "text-center"			,resizable: true	,sortable: false},
			  	// {id: "btnSearchGwamok"	,name: "검색"		,field: "btnSearchGwamok"	,minWidth: 40	,cssClass: "text-center",resizable: false	,sortable: false							,formatter: Slick.Formatters.ButtonSearch},
			  	{id: "gwamokNm"			,name: "과목명"	,field: "gwamokNm"			,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "panjeongMethod"	,name: "판정방법"	,field: "panjeongMethod"	,minWidth: 80	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor	,formatter: SelectFormatter	,dataSource: assessmentRegisterTraining.panjeongMethodList	},
			  	{id: "gijunBiyul"		,name: "합격기준"	,field: "gijunBiyul"		,minWidth: 80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Integer},
			];
			
			// instantiate SlickGrid and SlickDataView
			assessmentRegisterTraining.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
			assessmentRegisterTraining.grid01 = new Slick.Grid("#assessmentRegisterTraining-myGrid01", assessmentRegisterTraining.dataView01, assessmentRegisterTraining.columns01, assessmentRegisterTraining.options01);
			assessmentRegisterTraining.grid01.setSelectionModel(new Slick.RowSelectionModel());

			assessmentRegisterTraining.resizer01 = new Slick.Plugins.Resizer({
		    	container: '#assessmentRegisterTraining-myContainer01', // DOM element selector, can be an ID or a class name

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
			assessmentRegisterTraining.grid01.registerPlugin(assessmentRegisterTraining.resizer01);
			
			// 페이징 처리
		    assessmentRegisterTraining.pagination01 = new tui.Pagination('#assessmentRegisterTraining-pagination01', {
		        totalItems: 0,
		        itemsPerPage: 20,
		        visiblePages: 10
		    });
		    assessmentRegisterTraining.dataView01.setPagingOptions({ pageSize: 20 });
		    assessmentRegisterTraining.pagination01.on('beforeMove', function(eventData) {
				// 변경사항 반영
				assessmentRegisterTraining.grid01.getEditController().commitCurrentEdit();
				assessmentRegisterTraining.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
		    });
		  	
			// 총 건수 초기화
		    $('#assessmentRegisterTraining').find('#rowCnt01').text("총 0 건");	    

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			assessmentRegisterTraining.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
				assessmentRegisterTraining.grid01.updateRowCount();
				assessmentRegisterTraining.grid01.render();
				
				// 총 건수 표시
				$('#assessmentRegisterTraining').find('#rowCnt01').text("총 " + args.itemCount + " 건");
				assessmentRegisterTraining.pagination01.reset(args.itemCount);
			});
			
			assessmentRegisterTraining.dataView01.onRowsChanged.subscribe(function (e, args) {
				assessmentRegisterTraining.grid01.invalidateRows(args.rows);
				assessmentRegisterTraining.grid01.render();
			});
			
			assessmentRegisterTraining.grid01.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    assessmentRegisterTraining.dataView01.sort(comparer, args.sortAsc);
			 	// 첫 페이지로 이동
				assessmentRegisterTraining.pagination01.movePageTo(1);
			});

			assessmentRegisterTraining.grid01.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				var activePage = assessmentRegisterTraining.pagination01.getCurrentPage();
				var activeRow = assessmentRegisterTraining.grid01.activeRow + (assessmentRegisterTraining.pagination01._options.itemsPerPage * (assessmentRegisterTraining.pagination01.getCurrentPage() - 1));
				if (args.item.stat == "R") assessmentRegisterTraining.dataView01.items[activeRow].stat = "U";
			});
			
			// KeyDown 이벤트 처리
			assessmentRegisterTraining.grid01.onKeyDown.subscribe(function (e, args) {
				if (e.keyCode == 13) {
					// 변경사항 반영
					assessmentRegisterTraining.grid01.getEditController().commitCurrentEdit();
					var item = assessmentRegisterTraining.dataView01.getItem(args.row);
					
					// 과목 검색 실행
					if (args.cell == 1) assessmentRegisterTraining.searchSubject01(item);
				}
			});
			
			// 클릭 이벤트 처리
			assessmentRegisterTraining.grid01.onClick.subscribe(function (e, args) {
				// 변경사항 반영
				assessmentRegisterTraining.grid01.getEditController().commitCurrentEdit();

				var item = assessmentRegisterTraining.dataView01.getItem(args.row);
		    	    	
				// 신규(C) 아니면 return
				if (item.stat != "C") return;

				// 과목검색 버튼
		    	if (args.cell == 6) {
				  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
				  		// 버튼 클릭인 경우는 전체 검색
				  		assessmentRegisterTraining.searchSubject01(item, "all");
				  	}
		    	}
			});
			
			// 신규(C) 아닌 경우 수정불가 컬럼 처리
			assessmentRegisterTraining.grid01.onBeforeEditCell.subscribe(function (e, args) {
		    	var item = assessmentRegisterTraining.dataView01.getItem(args.row);

		    	if (item.stat != "C") {
		    		if (args.column.field == "gwamokGbNm") return false;		// 과목구분
		    		if (args.column.field == "gijunBiyul") return false;		// 합격기준
		    		if (args.column.field == "panjeongMethod") return false;	// 판정방법
		    		if (args.column.field == "gwamokNm") return false;			// 과목명
		    		if (args.column.field == "gwamokCd") return false;			// 과목코드
		    		if (args.column.field == "btnSearchGwamok") return false;	// 과목찾기버튼
		    	}
			});

			assessmentRegisterTraining.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = assessmentRegisterTraining.dataView01.getItem(args.rows[0]);
				(async function() {
					try {
						await assessmentRegisterTraining.selectList02(item);
					} catch (error) {
			            warningModal.show("에러", "데이터 조회 실패: " + error);
			            return;
			        }
				})();
			});
		},
		
		// searchSubject01 : function(item, all) {
		// 	// 과목 입력값 있으면 과목검색창 조회조건 설정
		// 	if (item.gwamokCd && all != "all") {
		// 		$("#searchSubjectModal").find("#s_name").val(item.gwamokCd);
		// 	}

		// 	// 과목검색 모달 열기
		// 	openModalPopup("searchSubjectModal");
			
		// 	$("#searchSubjectModal").find(".confirm").off("click").on("click", function() {
		// 		if (!searchSubjectModal.setReturnItem()) return;
				
		// 		// 현재 페이지 변수
		// 		var activePage = assessmentRegisterTraining.pagination01._currentPage;
		// 		item.gwamokGbNm = searchSubjectModal.returnItem.gwamokGbNm;
		// 		item.gwamokCd = searchSubjectModal.returnItem.gwamokCd;
		// 		item.gwamokNm = searchSubjectModal.returnItem.gwamokNm;
		// 		if (item.stat == "R") item.stat = "U";
		// 		assessmentRegisterTraining.dataView01.updateItem(item.id, item);
				
		// 		// 현재 페이지로 이동
		// 		assessmentRegisterTraining.pagination01.movePageTo(activePage);
				
		// 		closeModalPopup("searchSubjectModal");
		// 	});
		// },
		
		initGrid02 : function() {
			if (assessmentRegisterTraining.dataView02) assessmentRegisterTraining.dataView02.destroy();
			if (assessmentRegisterTraining.grid02) assessmentRegisterTraining.grid02.destroy();

			assessmentRegisterTraining.columns02 = [
			  	{id: "no"			,name: "No."		,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "nyeondo"		,name: "연도"			,field: "nyeondo"		,minWidth: 100	,hidden: true},
			  	{id: "gwajeongGb"	,name: "과정구분"		,field: "gwajeongGb"	,minWidth: 100	,hidden: true},
			  	{id: "chasu"		,name: "훈련명"		,field: "chasu"			,minWidth: 100	,hidden: true},
			  	{id: "gwamokCd"		,name: "과목코드"		,field: "gwamokCd"		,minWidth: 60	,hidden: true},
			  	{id: "gwamokNm"		,name: "과목명"		,field: "gwamokNm"		,minWidth: 100	,hidden: true},
			  	{id: "gwajeCd"		,name: "과제코드"		,field: "gwajeCd"		,minWidth: 100	,hidden: true},
			  	{id: "gwajeNo"		,name: "과제번호"		,field: "gwajeNo"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
			  	{id: "gwajeNm"		,name: "과제명"		,field: "gwajeNm"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
			  	{id: "baejeom"		,name: "배점"			,field: "baejeom"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "bigo"			,name: "비고"			,field: "bigo"			,minWidth:  60	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
			];

			// instantiate SlickGrid and SlickDataView
			assessmentRegisterTraining.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
			assessmentRegisterTraining.grid02 = new Slick.Grid("#assessmentRegisterTraining-myGrid02", assessmentRegisterTraining.dataView02, assessmentRegisterTraining.columns02, assessmentRegisterTraining.options02);
			assessmentRegisterTraining.grid02.setSelectionModel(new Slick.RowSelectionModel());

			assessmentRegisterTraining.resizer02 = new Slick.Plugins.Resizer({
			 	container: '#assessmentRegisterTraining-myContainer02', // DOM element selector, can be an ID or a class name
			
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
			assessmentRegisterTraining.grid02.registerPlugin(assessmentRegisterTraining.resizer02);
			
			// 총 건수 초기화
		    $('#assessmentRegisterTraining').find('#rowCnt02').text("총 0 건");	    

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			assessmentRegisterTraining.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
				assessmentRegisterTraining.grid02.updateRowCount();
				assessmentRegisterTraining.grid02.render();
				
				// 총 건수 표시
				$('#assessmentRegisterTraining').find('#rowCnt02').text("총 " + args.itemCount + " 건");
			});
			
			assessmentRegisterTraining.dataView02.onRowsChanged.subscribe(function (e, args) {
				assessmentRegisterTraining.grid02.invalidateRows(args.rows);
				assessmentRegisterTraining.grid02.render();
			});
			
			assessmentRegisterTraining.grid02.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    assessmentRegisterTraining.dataView02.sort(comparer, args.sortAsc);
			});

			// 클릭 이벤트 처리
			assessmentRegisterTraining.grid02.onClick.subscribe(function (e, args) {
				// 변경사항 반영
				assessmentRegisterTraining.grid02.getEditController().commitCurrentEdit();
				var item = assessmentRegisterTraining.dataView02.getItem(args.row);
				assessmentRegisterTraining.selectList03();
			});

			// 편집 비활성화
			assessmentRegisterTraining.grid02.onBeforeEditCell.subscribe(function (e, args) {
				return false; // 모든 셀 편집 비활성화
			});
			
			assessmentRegisterTraining.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
				// var item = assessmentRegisterTraining.dataView02.getItem(args.rows[0]);
				assessmentRegisterTraining.selectList03();
			});
		},
		initGrid03 : function() {
			if (assessmentRegisterTraining.dataView03) assessmentRegisterTraining.dataView03.destroy();
			if (assessmentRegisterTraining.grid03) assessmentRegisterTraining.grid03.destroy();

			// checkboxSelector 생성
			assessmentRegisterTraining.checkboxSelector03 = new Slick.CheckboxSelectColumn({ cssClass: "text-center" });

			assessmentRegisterTraining.columns03 = [
				assessmentRegisterTraining.checkboxSelector03.getColumnDefinition(),
				{id: "no"				,name: "No."		,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
				{id: "gisu"				,name: "기수"			,field: "gisu"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
				{id: "sagwanNo"			,name: "후보생번호"	,field: "sagwanNo"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
				{id: "kname"			,name: "성명"			,field: "kname"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
				{id: "hakgwaNm"			,name: "학과(전공)"	,field: "hakgwaNm"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
				{id: "haknyeon"			,name: "학년"			,field: "haknyeon"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
				{id: "birthDt"			,name: "생년월일"		,field: "birthDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
				{id: "sexNm"			,name: "성별"			,field: "sexNm"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
				{id: "ipgyoSangtaeNm"	,name: "입교상태"		,field: "ipgyoSangtaeNm",minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
				{id: "hakgundanNm"		,name: "학군단"		,field: "hakgundanNm"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
				{id: "hakgundanCdSub"	,name: "분리학군단"	,field: "hakgundanCdSub",minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor		,formatter: SelectFormatter	,dataSource: assessmentRegisterTraining.hakgundanCdSubList},
			];

			// instantiate SlickGrid and SlickDataView
			assessmentRegisterTraining.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
			assessmentRegisterTraining.grid03 = new Slick.Grid("#assessmentRegisterTraining-myGrid03", assessmentRegisterTraining.dataView03, assessmentRegisterTraining.columns03, assessmentRegisterTraining.options03);
			assessmentRegisterTraining.grid03.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));
			assessmentRegisterTraining.grid03.registerPlugin(assessmentRegisterTraining.checkboxSelector03);

			assessmentRegisterTraining.resizer03 = new Slick.Plugins.Resizer({
				container: '#assessmentRegisterTraining-myContainer03', // DOM element selector, can be an ID or a class name
			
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
			assessmentRegisterTraining.grid03.registerPlugin(assessmentRegisterTraining.resizer03);
			
			// 페이징 처리
			assessmentRegisterTraining.pagination03 = new tui.Pagination('#assessmentRegisterTraining-pagination01', {
				totalItems: 0,
				itemsPerPage: 20,
				visiblePages: 10,
			});
			assessmentRegisterTraining.dataView03.setPagingOptions({ pageSize: 20 });
			assessmentRegisterTraining.pagination03.on('beforeMove', function(eventData) {
				// 변경사항 반영
				assessmentRegisterTraining.grid03.getEditController().commitCurrentEdit();
				assessmentRegisterTraining.dataView03.setPagingOptions({ pageNum: eventData.page - 1 });

				// 체크박스 행 선택기 사용하는 경우 전체 선택행 선택해제
				assessmentRegisterTraining.grid03.setSelectedRows([]);
			});
			
			// 총 건수 초기화
			$('#assessmentRegisterTraining').find('#rowCnt03').text("총 0 건");
			
			// 헤더 grouping 함수 있는 경우 실행
			if (assessmentRegisterTraining.createHeaderRow03) assessmentRegisterTraining.createHeaderRow03();	    

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			assessmentRegisterTraining.dataView03.onRowsOrCountChanged.subscribe(function (e, args) {
				assessmentRegisterTraining.grid03.updateRowCount();
				assessmentRegisterTraining.grid03.render();
				
				// 총 건수 표시
				$('#assessmentRegisterTraining').find('#rowCnt03').text("총 " + args.itemCount + " 건");
				assessmentRegisterTraining.pagination03.reset(args.itemCount);
			});
			
			assessmentRegisterTraining.dataView03.onRowsChanged.subscribe(function (e, args) {
				assessmentRegisterTraining.grid03.invalidateRows(args.rows);
				assessmentRegisterTraining.grid03.render();
			});
			
			assessmentRegisterTraining.grid03.onSort.subscribe(function (e, args) {
				sortCol = args.sortCol.field;
				
				// using native sort with comparer
				assessmentRegisterTraining.dataView03.sort(comparer, args.sortAsc);
				// 첫 페이지로 이동
				assessmentRegisterTraining.pagination03.movePageTo(1);
			});

			assessmentRegisterTraining.grid03.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				var activePage = assessmentRegisterTraining.pagination03.getCurrentPage();
				var activeRow = assessmentRegisterTraining.grid03.activeRow + (assessmentRegisterTraining.pagination01._options.itemsPerPage * (assessmentRegisterTraining.pagination01.getCurrentPage() - 1));
				if (args.item.stat == "R") assessmentRegisterTraining.dataView03.items[activeRow].stat = "U";
			});
			
			// 헤더 grouping 관련 다시 그리기
			assessmentRegisterTraining.grid03.onRendered.subscribe(function (e, args) {
			});

			// KeyDown 이벤트 처리
			assessmentRegisterTraining.grid03.onKeyDown.subscribe(function (e, args) {
			});
			
			// 클릭 이벤트 처리
			assessmentRegisterTraining.grid03.onClick.subscribe(function (e, args) {
				// 변경사항 반영
				assessmentRegisterTraining.grid03.getEditController().commitCurrentEdit();			
				var item = assessmentRegisterTraining.dataView03.getItem(args.row);
			});
		},
		//---------------------------------------------------
		// 리스트 조회
		//---------------------------------------------------
		selectList01 : function() {
			return new Promise((resolve, reject) => {
				// 훈련차수
				//if ($('#assessmentRegisterTraining').find('#s_hunryeonChasu').val() == null || $('#assessmentRegisterTraining').find('#s_hunryeonChasu').val() == 0) {
				//	warningModal.show("확인", "훈련차수를 선택하세요.");
				//	return;
				//}
			
				var ajaxOption = {
						//표출 항목이 세부과제가 맞는지 확인 후 컨트롤러 및 파라미터 수정 필요
						url : contextRoot + "/assessment/cadet/standard/registerTask/selectSubjectList.do",
						data : {
							s_year			: $('#assessmentRegisterTraining').find("#s_year").val(),
							s_gwajeongGb	: $('#assessmentRegisterTraining').find("#s_gwajeongGb").val(),
							s_hunryeonChasu	: $('#assessmentRegisterTraining').find("#s_hunryeonChasu").val(),
							adminYn			: "${LoginUserVO.assessmentAdminYn}",
							userId			: "${LoginUserVO.userId}",
						},
						success : assessmentRegisterTraining.selectListCallback01
					};
					ajaxRequest(ajaxOption);
			});
		},
		selectListCallback01 : function(responseData, resultList) {
			// 그리드 초기화
			assessmentRegisterTraining.initGrid01();
			
			assessmentRegisterTraining.data01 = resultList;
			
			// stat, id, No. 설정
			for (var i = 0; i < assessmentRegisterTraining.data01.length; i++){
				assessmentRegisterTraining.data01[i].stat 	= "R";
				assessmentRegisterTraining.data01[i].id 	= "id_" + i;
				assessmentRegisterTraining.data01[i].no 	= i + 1;
				assessmentRegisterTraining.data01[i].sort 	= (assessmentRegisterTraining.data01[i].sort) ? assessmentRegisterTraining.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
				// assessmentRegisterTraining.data01[i].btnSearchGwamok= "검색";		// 버튼의 텍스트로 사용할 문구 설정
			}
			assessmentRegisterTraining.dataView01.beginUpdate();
			assessmentRegisterTraining.dataView01.setItems(assessmentRegisterTraining.data01);
			assessmentRegisterTraining.dataView01.endUpdate();
			
			assessmentRegisterTraining.grid01.setFocus();
			assessmentRegisterTraining.grid01.invalidate();
			
			// 첫번째 Row 선택
			assessmentRegisterTraining.grid01.setActiveCell(0, 0);
		},
		selectList02 : function(item) {
			return new Promise((resolve, reject) => {
				var ajaxOption = {
						url : contextRoot + "/assessment/cadet/standard/registerTask/selectGwajeList.do",
						data : item,
						success : assessmentRegisterTraining.selectListCallback02
					};
					ajaxRequest(ajaxOption);
			});
			
		},
		selectListCallback02 : function(responseData, resultList) {
			// 그리드 초기화
			assessmentRegisterTraining.initGrid02();
			
			assessmentRegisterTraining.data02 = resultList;
			// stat, id, No. 설정
			for (var i = 0; i < assessmentRegisterTraining.data02.length; i++){
				assessmentRegisterTraining.data02[i].stat 	= "R";
				assessmentRegisterTraining.data02[i].id 		= "id_" + i;
				assessmentRegisterTraining.data02[i].no 		= i + 1;
				assessmentRegisterTraining.data02[i].sort 	= (assessmentRegisterTraining.data02[i].sort) ? assessmentRegisterTraining.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			}
			assessmentRegisterTraining.dataView02.beginUpdate();
			assessmentRegisterTraining.dataView02.setItems(assessmentRegisterTraining.data02);
			assessmentRegisterTraining.dataView02.endUpdate();
			
			assessmentRegisterTraining.grid02.setFocus();
			assessmentRegisterTraining.grid02.invalidate();
			
			// 첫번째 Row 선택
			assessmentRegisterTraining.grid02.setActiveCell(0, 0);
		},
		selectList03 : function() {
			return new Promise((resolve, reject) => {
				// 훈련차수
				//if ($('#assessmentRegisterTraining').find('#s_hunryeonChasu').val() == null || $('#assessmentRegisterTraining').find('#s_hunryeonChasu').val() == 0) {
				//	warningModal.show("확인", "훈련차수를 선택하세요.");
				//	return;
				//}
			
				var ajaxOption = {
					url : contextRoot + "/cadet/education/training/registerCadet/selectCadetList.do",
					data : {
						s_year			: $('#assessmentRegisterTraining').find("#s_year").val(),
						s_gwajeongGb	: $('#assessmentRegisterTraining').find("#s_gwajeongGb").val(),
						s_hunryeonChasu	: $('#assessmentRegisterTraining').find("#s_hunryeonChasu").val(),
						adminYn			: "${LoginUserVO.assessmentAdminYn}",
						userId			: "${LoginUserVO.userId}",
					},
					success : assessmentRegisterTraining.selectListCallback03
				};
				ajaxRequest(ajaxOption);
			});
		},
		selectListCallback03 : function(responseData, resultList) {
			// 그리드 초기화
			assessmentRegisterTraining.initGrid03();
			
			assessmentRegisterTraining.data03 = resultList;
			
			// stat, id, No. 설정
			for (var i = 0; i < assessmentRegisterTraining.data03.length; i++){
				assessmentRegisterTraining.data03[i].stat = "R";
				assessmentRegisterTraining.data03[i].id = "id_" + i;
				assessmentRegisterTraining.data03[i].no = i + 1;
				assessmentRegisterTraining.data03[i].sort = (assessmentRegisterTraining.data03[i].sort) ? assessmentRegisterTraining.data03[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			}
			assessmentRegisterTraining.dataView03.beginUpdate();
			assessmentRegisterTraining.dataView03.setItems(assessmentRegisterTraining.data03);
			assessmentRegisterTraining.dataView03.endUpdate();
			
			assessmentRegisterTraining.grid03.setFocus();
			assessmentRegisterTraining.grid03.invalidate();
		},
	};
</script>

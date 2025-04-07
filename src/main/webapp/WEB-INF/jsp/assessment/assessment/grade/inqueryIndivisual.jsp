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

<div class="page-content gap-2 flex-grow-1" id="inqueryIndividual" style="padding: 10px 3px 3px 3px">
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

	<div class="card mb-1 gap-2">
		<!-- 검색 영역 -->
		<div class="card d-flex flex-row gap-4" style="padding: 8px; margin-bottom: 0">
			<div class="d-flex flex-column align-items-left gap-2">
				<!-- 윗줄 -->
				<div class="d-flex flex-column gap-2 w-80">
					<div class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
						<div class="col-4 d-flex gap-2">
							<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
							<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택">
							</select>
						</div>
						<div class="d-flex align-items-center gap-2 flex-fill">
							<input type="text" class="form-control form-control-sm" name="s_userId" id="s_userId" placeholder="사용자 아이디" title="사용자 아이디">
							<button type="button" class="btn btn-sm btn-outline-primary" id="btnSelect01">
								<i class="bx bx-search"></i>
							</button>
							<input type="text" class="form-control form-control-sm" name="s_userNm" id="s_userNm" placeholder="사용자 이름" title="사용자 이름" readonly disabled tabindex="-1">
						</div>
					</div>
				</div>
				<!-- 아랫줄 -->
				<div class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
					<div class="col-sm-4">
						<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="훈련명 선택">
						</select>
					</div>
					<div class="col-sm-4 flex-fill">
						<div class="form-check w-100 d-flex justify-content-center gap-2">
							<input type="checkbox" class="form-check-input" id="checkbox1" name="checkbox1">
							<label class="form-check-label" for="checkbox1">성적 미확인 과목만 조회</label>
						</div>
					</div>
				</div>
			</div>
			<!-- 조회 버튼 영역 -->
			<div class="d-flex align-items-start">
				<button type="button" class="btn btn-sm btn-outline-primary" id="btnSelect03">
					<i class="bx bx-search"></i> 조회
				</button>
			</div>
		</div>
		<div class="card col-sm-6 gap-2 w-100 border border-primary" style="padding: 8px; margin-bottom: 0;">
			<span>1. 조회 버튼을 클릭하여 해당 훈련차수에 이수한 교육훈련 성적을 조회하세요.</span>
			<span>2. 성적을 확인하신 후 '이상없음' 또는 '이의제기'를 클릭하세요.</span>
			<span>3. 해당 과제의 상세 평가기준을 조회하고자 할 경우 해당 과제를 더블클릭하여 하단의 평가점검표 내역울 조회하세요.</span>
		</div>
		<div class="card col-sm-6 overflow-scroll gap-2 w-100" style="height: 200px; padding: 8px; margin-bottom: 0">
			<div class="d-flex flex-row align-items-center">
				<div class="col-sm-6 d-flex">
					<div class="font-14 text-primary">
						<i class="bx bx-right-arrow"></i>
					</div>
					<div class="ms-1">과정별 이수 성적 조회 <span class="text-danger" style="font-size: 14px; font-weight: normal; margin-left: 10px;">(성적을 확인하신 후 '이상없음' 또는 '이의제기'를 클릭하세요)</span></div>
				</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm-12" id="registerOfficer-myContainer02">
					<div id="registerOfficer-myGrid01"
						class="slick-container alpine-theme"></div>
				</div>
			</div>
		</div>
		<div class="card col-sm-6 gap-2 d-flex flex-row w-100 justify-content-between" style="padding: 8px; margin-bottom: 0">
			<div class="row col-sm-6 gap-2" style="padding: 8px; margin-bottom: 0">
				<div class="d-flex flex-row align-items-center">
					<div class="col-sm-6 d-flex">
						<div class="font-14 text-primary">
							<i class="bx bx-right-arrow"></i>
						</div>
						<div class="ms-1">과목별 평가 점검표 조회</div>
					</div>
				</div>
				<div class="col-sm-12" style="height:200px" style="padding: 8px; margin-bottom: 0">
					<div class="d-flex flex-fill align-items-center justify-content-center h-100" style="padding:0;">
						<div class="d-flex flex-column flex-fill">	
							<div class="col-4 d-flex align-items-center w-100 flex-nowrap">
								<div class="col-4 d-flex align-items-center w-80 h-100 flex-nowrap">
									<label class="fw-bold d-flex align-items-center justify-content-center h-100" style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">평가배점</label>
									<div class="d-flex align-items-center justify-content-center flex-grow-1">
										<span id = "baejeom" class="ms-2"></span>
									</div>
								</div>
								<div class="col-4 d-flex align-items-center w-20 h-100 flex-nowrap">
									<label class="fw-bold d-flex align-items-center justify-content-center h-100" style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">평가배점</label>
									<div class="d-flex align-items-center justify-content-center flex-grow-1">
										<span id = "baejeom" class="ms-2"></span>
									</div>
								</div>
							</div>
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">평가방법</label>
								<div class="d-flex align-items-center justify-content-center flex-grow-1">
									<span id = "panjeongMethod" style="border: none; box-sizing: border-box;"> </span>
								</div>
							</div>
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">평가방법</label>
								<div class="d-flex align-items-center justify-content-center flex-grow-1">
									<span id = "panjeongMethod" style="border: none; box-sizing: border-box;"> </span>
								</div>
							</div>
						</div>
					</div>
				</div>	
			</div>
			<div class="row col-sm-6 gap-2" style="padding: 8px; margin-bottom: 0">
				<div class="d-flex flex-row align-items-center">
					<div class="col-sm-6 d-flex">
						<div class="font-14 text-primary">
							<i class="bx bx-right-arrow"></i>
						</div>
						<div class="ms-1">평가등급 조회</div>
					</div>
				</div>
				<div class="row align-items-center">
					<div id="registerOfficer-myGrid02" class="slick-container alpine-theme" style="height:200px"></div>
				</div>
			</div>
		</div>
	</div>
</div>
<!-- 
<script>	
	var inqueryIndividual = {
		menuInfo : null,
		panjeongMethod : null,
		gwamokCd: null,
		gwajeCd: null,
		sebuGwajeCd: null,
		candidatorType: 'not rank',
		isRank: false,
		resizer01 : null,
		resizer02 : null,
		grid01 : null,
		grid02 : null,
		dataView01 : null,
		dataView02 : null,
		data01 : {},
		data02 : {},
		columns01 : [],
		columns02 : [],
		options01 : {
			editable: false,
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
			createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
		},
		
		damdangGbList : [],
		sodaeCdList : [],

		mergeFormatter : function(row, cell, value, columnDef, dataContext) {
		// 첫 번째 행이 아니고, 이전 행의 gwamokNm과 동일하면 빈 문자열 반환
			if (row > 0) {
				var prevItem = inqueryIndividual.dataView01.getItem(row - 1);
				if (prevItem && prevItem.gwamokNm === value) {
					return "";
				};
			}
			// 첫 번째 행이거나 이전 행과 값이 다르면, 중앙 정렬하여 표시
			return '<div style="text-align:center; vertical-align:middle">' + value + '</div>';
		},
		initGrid01 : function() {
			if (inqueryIndividual.dataView01) inqueryIndividual.dataView01.destroy();
			if (inqueryIndividual.grid01) inqueryIndividual.grid01.destroy();

			inqueryIndividual.columns01 = [
				{id: "no", name: "No.", field: "no", maxWidth: 40, cssClass: "text-center", resizable: false, sortable: false},

				// 과목명 - 그룹핑
				{id: "gwamokNm", name: "과목명", field: "gwamokNm", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false, formatter: inqueryIndividual.mergeFormatter},

				// 세부과제명으로 두 번째 열 변경
				{id: "gwajeNm", name: "세부과제명", field: "gwajeNm", minWidth: 150, cssClass: "", resizable: true, sortable: false},

				// 평가방법
				{id: "panjeongMethod", name: "평가", field: "panjeongMethod", minWidth: 60, cssClass: "text-center", resizable: true, sortable: false,
					formatter: function(row, cell, value, columnDef, dataContext) {
						if(value == "01") return "절대평가";
						else if(value == "02") return "상대평가";
						else return "";
					}
				},
				// 배점
				{id: "baejeom", name: "점수", field: "baejeom", minWidth: 60, cssClass: "text-center", resizable: true, sortable: false}
			];

			// instantiate SlickGrid and SlickDataView
			inqueryIndividual.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
			inqueryIndividual.grid01 = new Slick.Grid(
				"#inqueryIndividual-myGrid01", 
				inqueryIndividual.dataView01, 
				inqueryIndividual.columns01, 
				inqueryIndividual.options01
			);
			inqueryIndividual.grid01.setSelectionModel(new Slick.RowSelectionModel());

			inqueryIndividual.resizer01 = new Slick.Plugins.Resizer({
				container: '#inqueryIndividual-myContainer01',
				rightPadding: 0,
				bottomPadding: 30,
				minHeight: 180,
				minWidth: 300
			});
			inqueryIndividual.grid01.registerPlugin(inqueryIndividual.resizer01);

			// 총 건수 초기화
			$('#inqueryIndividual').find('#rowCnt01').text("총 0 건");

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			inqueryIndividual.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
				inqueryIndividual.grid01.updateRowCount();
				inqueryIndividual.grid01.render();
				$('#inqueryIndividual').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			});

			inqueryIndividual.dataView01.onRowsChanged.subscribe(function (e, args) {
				inqueryIndividual.grid01.invalidateRows(args.rows);
				inqueryIndividual.grid01.render();
			});

			inqueryIndividual.grid01.onDblClick.subscribe(function (e, args) {
				var item = inqueryIndividual.dataView01.getItem(args.row);
				if (item) {
					inqueryIndividual.gwamokCd = item.gwamokCd;
					inqueryIndividual.gwajeCd = item.gwajeCd;
					inqueryIndividual.sebuGwajeCd = item.sebuGwajeCd;
					inqueryIndividual.candidatorType = item.candidatorType;
					inqueryIndividual.drawRank(item);
					sebuSubjectOnclickEvent('#inqueryIndividual',item);	
				}
			});
		},
		initGrid02 : function(resultList) {
			if (inqueryIndividual.dataView02) inqueryIndividual.dataView02.destroy();
			if (inqueryIndividual.grid02) inqueryIndividual.grid02.destroy();
			
			inqueryIndividual.columns02 = [
				{id: "no"			,name: "No."		,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
				{id: "rankCd"		,name: "등급코드"		,field: "rankCd"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
				{id: "rankNm"		,name: "등급명"		,field: "rankNm"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
				{id: "rankNaeyong"	,name: "등급별 평가기준"	,field: "rankNaeyong"	,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
				{id: "baejeomBiyul"	,name: "배점비율"		,field: "baejeomBiyul"	,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Float	,inputFormat: "num-dot"},
			];

			// instantiate SlickGrid and SlickDataView
			inqueryIndividual.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
			inqueryIndividual.grid02 = new Slick.Grid("#inqueryIndividual-myGrid02", inqueryIndividual.dataView02, inqueryIndividual.columns02, inqueryIndividual.options02);
			inqueryIndividual.grid02.setSelectionModel(new Slick.RowSelectionModel());

			var detailAreaHeight = $('#inqueryIndividual').find('#detailArea').height();
			inqueryIndividual.resizer02 = new Slick.Plugins.Resizer({
				container: '#inqueryIndividual-myContainer02', // DOM element selector, can be an ID or a class name
			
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
			inqueryIndividual.grid02.registerPlugin(inqueryIndividual.resizer02);
			
			// 총 건수 초기화
			$('#inqueryIndividual').find('#rowCnt02').text("총 0 건");
			
			// 헤더 grouping 함수 있는 경우 실행
			if (inqueryIndividual.createHeaderRow03) inqueryIndividual.createHeaderRow03();	    

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			inqueryIndividual.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
				inqueryIndividual.grid02.updateRowCount();
				inqueryIndividual.grid02.render();
				
				// 총 건수 표시
				$('#inqueryIndividual').find('#rowCnt02').text("총 " + args.itemCount + " 건");
			});
			
			inqueryIndividual.dataView02.onRowsChanged.subscribe(function (e, args) {
				inqueryIndividual.grid02.invalidateRows(args.rows);
				inqueryIndividual.grid02.render();
			});
			
			inqueryIndividual.grid02.onSort.subscribe(function (e, args) {
				sortCol = args.sortCol.field;
				
				// using native sort with comparer
				inqueryIndividual.dataView02.sort(comparer, args.sortAsc);
			});

			inqueryIndividual.grid02.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				if (args.item.stat == "R") inqueryIndividual.dataView02.items[args.row].stat = "U";
			});
			
			inqueryIndividual.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = inqueryIndividual.dataView02.getItem(args.rows[0]);
			});

		},
		
		initGridAll : function() {
			this.initGrid01();
			this.initGrid02();
		},
		selectList03 : function() {
			var hunryeonChasu = $('#inqueryIndividual').find("#s_hunryeonChasu").val();
			var gwamokCd = $('#inqueryIndividual').find("#s_gwamokCd").val();

			if (!hunryeonChasu) {
				alert("훈련명을 선택하세요.");
				$('#inqueryIndividual').find("#s_hunryeonChasu").focus();
				return;
			}
			// 조회 실행
			var ajaxOption = {
				url : contextRoot + "/assessment/assessment/standard/registerChecklist/selectSubjectList.do",
				data : {
					s_year: $('#inqueryIndividual').find("#s_year").val(),
					s_gwajeongGb: $('#inqueryIndividual').find("#s_gwajeongGb").val(),
					s_hunryeonChasu: hunryeonChasu,
					adminYn: "${LoginUserVO.assessmentAdminYn}",
					userId: "${LoginUserVO.userId}"
				},
				success : function(responseData) {
					if (responseData && responseData.resultList) {
						var resultList = responseData.resultList;
						inqueryIndividual.selectList03Callback(responseData, resultList);
					}
				}
			};
			ajaxRequest(ajaxOption);
		},
		//resultList 데이터에 맞춰 그리드 행을 추가하는 콜백 함수
		selectList03Callback : function(responseData, resultList) {
			inqueryIndividual.initGrid01();
			var count = 0;

			for (var i = 0; i < resultList.length; i++) {
				(function(item, idx) {
					var ajaxOption = {
						url : contextRoot + "/assessment/assessment/standard/registerChecklist/selectSubjectDetailList.do",
						data : {
							nyeondo   : $('#inqueryIndividual').find("#s_year").val(),
							gwajeongGb: $('#inqueryIndividual').find("#s_gwajeongGb").val(),
							chasu     : $('#inqueryIndividual').find("#s_hunryeonChasu").val(),
							gwamokCd  : item.gwamokCd,
							gwajeCd   : item.gwajeCd
						},
						success : function(responseData) {
							item.subList = responseData.resultList || [];
							if(item.subList.length > 0){
								item.sebuGwajeCd = item.subList[0].sebuGwajeCd;
								item.subList.forEach(function(subItem) {
									for (var key in subItem) {
										if (subItem.hasOwnProperty(key)) {
											item[key] = subItem[key];
										}
									}
								});
							} else {
								item.sebuGwajeCd = "";  // 없을 경우 공백 처리
							}
							count++;

							// 모든 세부과제가 다 불러졌을 때만 grid 갱신
							if (count === resultList.length) {
								for (var j = 0; j < resultList.length; j++){
									resultList[j].stat = "R";	
									resultList[j].id = "id_" + j;
									resultList[j].no = j + 1;
									resultList[j].sort = resultList[j].sort ? resultList[j].sort + "" : "";
								}

								inqueryIndividual.dataView01.beginUpdate();
								inqueryIndividual.dataView01.setItems(resultList);
								inqueryIndividual.dataView01.endUpdate();
								inqueryIndividual.grid01.setFocus();
								inqueryIndividual.grid01.invalidate();
								inqueryIndividual.grid01.setActiveCell(0, 0);
							}
						}
					};
					ajaxRequest(ajaxOption);
				})(resultList[i], i);
			}
		},
		selectList04 : function() {
			/*
			
			*/
			// const param = {
			// 			nyeondo: $('#inqueryIndividual').find("#s_year").val(),
			// 			gwajeongGb: $('#inqueryIndividual').find("#s_gwajeongGb").val(),
			// 			chasu: $('#inqueryIndividual').find("#s_hunryeonChasu").val(),
			// 			gwamokCd: inqueryIndividual.gwamokCd,
			// 			gwajeCd: inqueryIndividual.gwajeCd,
			// 			sebuGwajeCd: inqueryIndividual.sebuGwajeCd,
			// 			sJeChulYn: $('#inqueryIndividual').find("#s_submitYn").val(),
			// 			sDaedaeCd: $('#inqueryIndividual').find("#s_psDaedae").val(),
			// 			sBundaeCd: $('#inqueryIndividual').find("#s_psBundae").val(),
			// 			sUserId: $('#inqueryIndividual').find("#s_userId").val(),

						
			// 		};
			const testParam = {
				nyeondo: "2020",
				gwaJeongGb: "111",
				chasu: "1",
				gwamokCd: "00010",
				gwajeCd: "03",
				sebuGwajeCd: "03001",
				sJeChulYn: "N",
				sDaedaeCd: "09000000",
				sJungdaeCd: "09020000",
				sSodaeCd: "09020100",
				sBundaeCd: "09020101",
				sUserId: ""  // 필요 시 담당자 아이디 (USER_ID) 입력
			};

			// console.log("param:", param);
			console.log("test param:", testParam);

			// if(inqueryIndividual.inputMethod == "02"){
			// 	inqueryIndividual.isRank = true;
			// }else{
			// 	inqueryIndividual.isRank = false;
			// }

			var ajaxOption = {
				url : contextRoot + "/assessment/assessment/grade/inqueryIndividual/selectCandidatorList.do",
				data : testParam,
				success : function(responseData) {
					console.log("success:",responseData);
				},
				error : function(error) {
					console.log("error:",error);
				}
			};
			ajaxRequest(ajaxOption);
		},
		drawRank : function(item) {
			var ajaxOption = {
				url : contextRoot + "/assessment/assessment/standard/registerChecklist/selectRankList.do",
				data : {
					nyeondo   : $('#inqueryIndividual').find("#s_year").val(),
					gwajeongGb: $('#inqueryIndividual').find("#s_gwajeongGb").val(),
					chasu     : $('#inqueryIndividual').find("#s_hunryeonChasu").val(),
					gwamokCd  : item.gwamokCd,
					gwajeCd   : item.gwajeCd,
					sebuGwajeCd : item.sebuGwajeCd
				},
				success : function(responseData) {
					inqueryIndividual.drawRankCallback(responseData, responseData.resultList || []);
				}
			};
			ajaxRequest(ajaxOption);
		},

		drawRankCallback : function(responseData, resultList) {
			// console.log("rank item:", resultList);
			inqueryIndividual.initGrid02(resultList);   // resultList를 넘겨야 함

			for (var j = 0; j < resultList.length; j++){
				resultList[j].stat = "R";	
				resultList[j].id = "id_" + j;
				resultList[j].no = j + 1;
			}

			inqueryIndividual.dataView02.beginUpdate();
			inqueryIndividual.dataView02.setItems(resultList);
			inqueryIndividual.dataView02.endUpdate();
			inqueryIndividual.grid02.setFocus();
			inqueryIndividual.grid02.invalidate();
			inqueryIndividual.grid02.setActiveCell(0, 0);
		},
		// drawCandidator : function(item) {
		// 	console.log("range item:", item);
		// }
	}

	var inqueryIndividualFunction = {
		setClickBtnEnent(inqueryIndividual){
			$('#inqueryIndividual').find("#btnSelect01").on("click", function() {
				userSelectClickEvent('#inqueryIndividual');
			});
			$('#inqueryIndividual').find("#btnSelect02").on("click", function() {
				subjectSelectClickEvent('#inqueryIndividual');
			});
			$('#inqueryIndividual').find("#btnSelect03").on("click", function() {
				inqueryIndividual.selectList03();
			});
			$('#inqueryIndividual').find("#btnCandidator").on("click", function() {
				inqueryIndividual.selectList04();
			});
		},
	}

	//진입점
	$(document).ready(function() {
		subScribeEvent('#inqueryIndividual','110') // 이벤트 감지 등록
		setOnchangeListner('#inqueryIndividual','110')
		
		inqueryIndividualFunction.setClickBtnEnent(inqueryIndividual) // 버튼 클릭 이벤트 등록
		hideInputForm('#inqueryIndividual')

		$('#inqueryIndividual').find("#s_submitYn").empty(); // 기존 옵션 제거
		$('#inqueryIndividual').find("#s_submitYn").append(new Option("", ""));
		$('#inqueryIndividual').find("#s_submitYn").append(new Option("제출", "Y"));
		$('#inqueryIndividual').find("#s_submitYn").append(new Option("미제출", "N"));
	})
</script> -->

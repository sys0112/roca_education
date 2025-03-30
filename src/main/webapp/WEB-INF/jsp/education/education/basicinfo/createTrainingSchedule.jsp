<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
		<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui" %>
			<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
				<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

					<%-- 오늘날짜 yyyy-MM-dd --%>
						<c:set var="now" value="<%=new java.util.Date() %>" />
						<c:set var="SYSDATE">
							<fmt:formatDate value="${now}" pattern="yyyy-MM-dd" />
						</c:set>

						<!-- 교관/훈육관 권한 부여 모달 -->
						<jsp:include page="./popup/grantInstructorPopup.jsp" />

						<div class="page-content" id="educationCreateTrainingSchedule" style="padding: 10px 3px 3px 3px">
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
											<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}"
												class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
										</div>
										<div class="col-sm-auto">
											<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb"
												title="과정구분 선택"></select>
										</div>
										<div class="col-sm-auto">
											<select class="form-select form-select-sm" name="s_hunryeonGb" id="s_hunryeonGb"
												title="훈련구분 선택"></select>
										</div>
										<div class="col-sm-auto">
											<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i
													class="bx bx-search"></i>조회</button>
											<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnGrant">권한부여</button>
										</div>
									</div>
								</div>
							</div>

							<!-- 리스트 영역 -->
							<div class="card mb-1">
								<div class="card-body" style="padding: 8px;">
									<div class="row align-items-center mb-2">
										<div class="col-sm-6 d-flex">
											<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
											<div class="ms-1">과목코드 리스트</div>
										</div>
										<div class="col-sm-5 text-end">
											<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i
													class="bx bx-book-add"></i>신규</button>
											<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i
													class="bx bx-save"></i>저장</button>
											<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i
													class="bx bx-eraser"></i>삭제</button>
										</div>
										<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
									</div>
									<div class="row align-items-center">
										<div class="col-sm d-flex" id="educationCreateTrainingSchedule-myContainer01">
											<div id="educationCreateTrainingSchedule-myGrid01" class="slick-container alpine-theme"></div>
										</div>
										<div id="educationCreateTrainingSchedule-pagination01" class="tui-pagination"></div>
									</div>
								</div>
							</div>
						</div>

						<script>
							/* jshint esversion : 6 */
							//==================================================
							// DOMContentLoaded
							//==================================================
							$(document).ready(function () {
								//---------------------------------------------------
								// 메뉴정보 설정
								//---------------------------------------------------
								educationCreateTrainingSchedule.menuInfo = ${ menuInfo };

								//---------------------------------------------------
								// 검색조건 SelectBox 설정
								//---------------------------------------------------
								// 과정구분
								$('#educationCreateTrainingSchedule').find('#s_gwajeongGb').setCommonCodeList({
									daeCd: 'DC010'
									, sayongYn: 'Y'
									, item02: 'Y'
								});
								// 훈련구분
								$('#educationCreateTrainingSchedule').find('#s_hunryeonGb').setCommonCodeList({
									daeCd: 'EE020'
									, sayongYn: 'Y'
									, optionLabel: "전체"
								});

								//---------------------------------------------------
								// 그리드 SelectBox 목록 할당
								//---------------------------------------------------
								educationCreateTrainingSchedule.hunryeonGbList = ${ hunryeonGbList };				// 훈련구분
								educationCreateTrainingSchedule.joGbList = ${ joGbList };							// 조구분
								educationCreateTrainingSchedule.haknyeonList = ${ haknyeonList };					// 학년
								educationCreateTrainingSchedule.hunryeonGwajeongList = ${ hunryeonGwajeongList };	// 훈련과정

								//---------------------------------------------------
								// 전체 그리드 초기화
								//---------------------------------------------------
								educationCreateTrainingSchedule.initGridAll();

								//---------------------------------------------------
								// 이벤트 핸들러
								//---------------------------------------------------
								// 조회
								$("#educationCreateTrainingSchedule").find("#btnSelect01").on("click", function () {
									educationCreateTrainingSchedule.selectList01();
								});
								// 권한부여
								$("#educationCreateTrainingSchedule").find("#btnGrant").on("click", function () {
									educationCreateTrainingSchedule.grant();
								});
								// 신규
								$("#educationCreateTrainingSchedule").find("#btnAdd01").on("click", function () {
									educationCreateTrainingSchedule.rowAdd01();
								});
								// 저장
								$("#educationCreateTrainingSchedule").find("#btnSave01").on("click", function () {
									educationCreateTrainingSchedule.dataSave01();
								});
								// 삭제
								$("#educationCreateTrainingSchedule").find("#btnDelete01").on("click", function () {
									educationCreateTrainingSchedule.rowDelete01();
								});

								//---------------------------------------------------
								// 화면 오픈시 조회
								//---------------------------------------------------
								//educationCreateTrainingSchedule.selectList01();
							});

<<<<<<< HEAD
							//==================================================
							// 페이지 인스턴스 변수 설정
							//==================================================
							var educationCreateTrainingSchedule = {
								//---------------------------------------------------
								// 페이지 변수
								//---------------------------------------------------
								menuInfo: null,
								resizer01: null,
								pagination01: null,
								grid01: null,
								dataView01: null,
								data01: {},
								columns01: [],
								options01: {
									editable: true,
									enableAddRow: false,
									enableCellNavigation: true,
									enableColumnReorder: false,
									//forceFitColumns: true,
									rowHeight: 30,
									headerHeight: headerHeight * 2,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
									createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
								},
								// 그리드 SelectBox 목록 저장할 변수
								hunryeonGbList: [],
								joGbList: [],
								haknyeonList: [],
								hunryeonGwajeongList: [],
=======
	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#educationCreateTrainingSchedule").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#educationCreateTrainingSchedule").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ educationCreateTrainingSchedule.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ educationCreateTrainingSchedule.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ educationCreateTrainingSchedule.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
		        }
		        // 헤더 Merge 처리 끝
>>>>>>> 87e5c994d36ddf76d4c36441d2049af439e73597

								//---------------------------------------------------
								// 헤더 Grouping 함수
								//---------------------------------------------------
								createHeaderRow01: function () {
									var header = educationCreateTrainingSchedule.grid01.getHeader();
									var headerColumnWidthDiff = educationCreateTrainingSchedule.grid01.getHeaderColumnWidthDiff();
									const columns = educationCreateTrainingSchedule.grid01.getColumns();

									var preHeaderPanelElm = educationCreateTrainingSchedule.grid01.getPreHeaderPanel();
									preHeaderPanelElm.innerHTML = "";
									preHeaderPanelElm.className = "slick-header-columns";
									preHeaderPanelElm.style.left = "-1000px";
									preHeaderPanelElm.style.width = `\${educationCreateTrainingSchedule.grid01.getHeadersWidth()}px`;
									preHeaderPanelElm.parentElement.classList.add("slick-header");
									preHeaderPanelElm.parentElement.classList.add("slick-group-header");
									preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");

									var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

									for (var i = 0; i < columns.length; i++) {
										m = columns[i];

										if ($("#educationCreateTrainingSchedule").find("#" + m.id + "_colspan")[0]) {
											header.removeChild($("#educationCreateTrainingSchedule").find("#" + m.id + "_colspan")[0]);
										}

										if (m) {
											if (lastColumnGroup === m.columnGroup && i > 0) {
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
											if (i > 0 && m.headerColspan && lastColumnGroup != m.columnGroup) {
												// 병합 대상 첫번째 컬럼 정보
												var info = { "id": m.id, "left": $("#" + educationCreateTrainingSchedule.grid01.getHeaderColumn(m.id).id).position().left };
												mergeStartInfo.push(info);
											}

											if (m.headerColspan && (i == (columns.length - 1) || m.columnGroup != columns[i + 1].columnGroup)) {
												var mergeCol = headerElm.cloneNode(true);
												mergeCol.id = m.id + "_colspan";
												mergeCol.classList.remove("slick-group-header-span");
												mergeCol.style.position = "absolute";
												mergeCol.style.backgroundColor = "var(--alpine-header-bg-color,#f8f8f8)";
												mergeCol.style.left = mergeStartInfo.pop().left + "px";
												header.appendChild(mergeCol);
											}

											if (m.headerColspan) {
												// 헤더 Merge 대상 컬럼인 경우  height, top 조정
												$("#" + educationCreateTrainingSchedule.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
												$("#" + educationCreateTrainingSchedule.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
											}
											// 헤더 Merge 처리 끝

											lastColumnGroup = m.columnGroup;
										}
									}
								},

								//---------------------------------------------------
								// 전체 그리드 초기화 
								//---------------------------------------------------
								initGridAll: function () {
									educationCreateTrainingSchedule.initGrid01();
								},

								//---------------------------------------------------
								// grid01, dataView01 초기화 
								//---------------------------------------------------
								initGrid01: function () {
									if (educationCreateTrainingSchedule.dataView01) educationCreateTrainingSchedule.dataView01.destroy();
									if (educationCreateTrainingSchedule.grid01) educationCreateTrainingSchedule.grid01.destroy();

									educationCreateTrainingSchedule.columns01 = [
										{ id: "no", name: "No.", field: "no", maxWidth: 40, cssClass: "text-center", resizable: false, sortable: false },
										{ id: "hunryeonGb", name: "*훈련구분", field: "hunryeonGb", minWidth: 120, cssClass: "", resizable: true, sortable: false, editor: SelectEditor, formatter: SelectFormatter, dataSource: educationCreateTrainingSchedule.hunryeonGbList },
										{ id: "joGb", name: "*조구분", field: "joGb", minWidth: 80, cssClass: "text-center", resizable: true, sortable: false, editor: SelectEditor, formatter: SelectFormatter, dataSource: educationCreateTrainingSchedule.joGbList },
										{ id: "haknyeon", name: "학년", field: "haknyeon", minWidth: 80, cssClass: "text-center", resizable: true, sortable: false, editor: SelectEditor, formatter: SelectFormatter, dataSource: educationCreateTrainingSchedule.haknyeonList },
										{ id: "hunryeonNm", name: "훈련일정명", field: "hunryeonNm", minWidth: 200, cssClass: "", resizable: true, sortable: false, editor: Slick.Editors.Text },
										{ id: "startDt", name: "*시작일자", field: "startDt", minWidth: 100, cssClass: "text-center", resizable: false, sortable: false, editor: Slick.Editors.Flatpickr, columnGroup: "훈련기간", columnGroupText: "훈련기간", headerColspan: true },
										{ id: "endDt", name: "*종료일자", field: "endDt", minWidth: 100, cssClass: "text-center", resizable: false, sortable: false, editor: Slick.Editors.Flatpickr, columnGroup: "훈련기간", columnGroupText: "훈련기간", headerColspan: true },
										{ id: "inputStartDt", name: "*시작일자", field: "inputStartDt", minWidth: 100, cssClass: "text-center", resizable: false, sortable: false, editor: Slick.Editors.Flatpickr, columnGroup: "입력기간", columnGroupText: "대상자 입력기간", headerColspan: true },
										{ id: "inputEndDt", name: "*종료일자", field: "inputEndDt", minWidth: 100, cssClass: "text-center", resizable: false, sortable: false, editor: Slick.Editors.Flatpickr, columnGroup: "입력기간", columnGroupText: "대상자 입력기간", headerColspan: true },
										{ id: "jusu", name: "<center>훈련기간<br>(주)</center>", field: "jusu", minWidth: 80, cssClass: "text-center", resizable: true, sortable: false },
										{ id: "hunryeonGwajeong", name: "*훈련과정", field: "hunryeonGwajeong", minWidth: 150, cssClass: "", resizable: true, sortable: false, editor: SelectEditor, formatter: SelectFormatter, dataSource: educationCreateTrainingSchedule.hunryeonGwajeongList },
										{ id: "chongInputYn", name: "입력가능", field: "chongInputYn", minWidth: 80, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Checkbox, formatter: Slick.Formatters.Checkbox, columnGroup: "총기번호", columnGroupText: "총기번호 입력설정 및 기간", headerColspan: true },
										{ id: "chongStartDt", name: "시작일자", field: "chongStartDt", minWidth: 100, cssClass: "text-center", resizable: false, sortable: false, editor: Slick.Editors.Flatpickr, columnGroup: "총기번호", columnGroupText: "총기번호 입력설정 및 기간", headerColspan: true },
										{ id: "chongEndDt", name: "종료일자", field: "chongEndDt", minWidth: 100, cssClass: "text-center", resizable: false, sortable: false, editor: Slick.Editors.Flatpickr, columnGroup: "총기번호", columnGroupText: "총기번호 입력설정 및 기간", headerColspan: true },
										{ id: "wDaedaeYn", name: "<center>여후보생<br>대대<br>편성여부</center>", field: "wDaedaeYn", minWidth: 80, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Checkbox, formatter: Slick.Formatters.Checkbox },
										{ id: "bigo", name: "비고", field: "bigo", minWidth: 200, cssClass: "", resizable: true, sortable: false, editor: Slick.Editors.Text },
									];

									// instantiate SlickGrid and SlickDataView
									educationCreateTrainingSchedule.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
									educationCreateTrainingSchedule.grid01 = new Slick.Grid("#educationCreateTrainingSchedule-myGrid01", educationCreateTrainingSchedule.dataView01, educationCreateTrainingSchedule.columns01, educationCreateTrainingSchedule.options01);
									educationCreateTrainingSchedule.grid01.setSelectionModel(new Slick.RowSelectionModel());

									educationCreateTrainingSchedule.resizer01 = new Slick.Plugins.Resizer({
										container: '#educationCreateTrainingSchedule-myContainer01', // DOM element selector, can be an ID or a class name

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
									educationCreateTrainingSchedule.grid01.registerPlugin(educationCreateTrainingSchedule.resizer01);

									// 페이징 처리
									educationCreateTrainingSchedule.pagination01 = new tui.Pagination('#educationCreateTrainingSchedule-pagination01', {
										totalItems: 0,
										itemsPerPage: 20,
										visiblePages: 10
									});
									educationCreateTrainingSchedule.dataView01.setPagingOptions({ pageSize: 20 });
									educationCreateTrainingSchedule.pagination01.on('beforeMove', function (eventData) {
										// 변경사항 반영
										educationCreateTrainingSchedule.grid01.getEditController().commitCurrentEdit();
										educationCreateTrainingSchedule.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
									});

									// 총 건수 초기화
									$('#educationCreateTrainingSchedule').find('#rowCnt01').text("총 0 건");

									// 헤더 grouping 함수 있는 경우 실행
									if (educationCreateTrainingSchedule.createHeaderRow01) educationCreateTrainingSchedule.createHeaderRow01();

									//---------------------------------------------------
									// 그리드 이벤트 처리
									//---------------------------------------------------
									educationCreateTrainingSchedule.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
										educationCreateTrainingSchedule.grid01.updateRowCount();
										educationCreateTrainingSchedule.grid01.render();

										// 총 건수 표시
										$('#educationCreateTrainingSchedule').find('#rowCnt01').text("총 " + args.itemCount + " 건");
										educationCreateTrainingSchedule.pagination01.reset(args.itemCount);
									});

									educationCreateTrainingSchedule.dataView01.onRowsChanged.subscribe(function (e, args) {
										educationCreateTrainingSchedule.grid01.invalidateRows(args.rows);
										educationCreateTrainingSchedule.grid01.render();
									});

									educationCreateTrainingSchedule.grid01.onSort.subscribe(function (e, args) {
										sortCol = args.sortCol.field;

										// using native sort with comparer
										educationCreateTrainingSchedule.dataView01.sort(comparer, args.sortAsc);
										// 첫 페이지로 이동
										educationCreateTrainingSchedule.pagination01.movePageTo(1);
									});

									educationCreateTrainingSchedule.grid01.onCellChange.subscribe(function (e, args) {
										// 해당 Row의 stat="R" 이면 "U"로 변경
										var activePage = educationCreateTrainingSchedule.pagination01.getCurrentPage();
										var activeRow = educationCreateTrainingSchedule.grid01.activeRow + (educationCreateTrainingSchedule.pagination01._options.itemsPerPage * (educationCreateTrainingSchedule.pagination01.getCurrentPage() - 1));
										if (args.item.stat == "R") educationCreateTrainingSchedule.dataView01.items[activeRow].stat = "U";

										// 훈련기간 종료일자 변경된 경우 훈련기간(주) 계산하여 할당
										if (args.cell == 6) {
											var startDt = args.item.startDt;
											var endDt = args.item.endDt;
											args.item.jusu = Math.abs(Math.ceil(getDaysDifference(startDt, endDt) / 7, 0));
											educationCreateTrainingSchedule.dataView01.updateItem(args.item.id, args.item);
										}
									});

									// 헤더 grouping 관련 다시 그리기
									educationCreateTrainingSchedule.grid01.onRendered.subscribe(function (e, args) {
										educationCreateTrainingSchedule.createHeaderRow01();
									});
								},

								//---------------------------------------------------
								// 리스트 조회
								//---------------------------------------------------
								selectList01: function () {
									var ajaxOption = {
										url: contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do",
										data: {
											s_year: $("#educationCreateTrainingSchedule").find("#s_year").val(),
											s_gwajeongGb: $("#educationCreateTrainingSchedule").find("#s_gwajeongGb").val(),
											s_hunryeonGb: $("#educationCreateTrainingSchedule").find("#s_hunryeonGb").val(),
										},
										success: educationCreateTrainingSchedule.selectListCallback01
									};
									ajaxRequest(ajaxOption);
								},
								selectListCallback01: function (responseData, resultList) {
									// 그리드 초기화
									educationCreateTrainingSchedule.initGrid01();

									educationCreateTrainingSchedule.data01 = resultList;

									// stat, id, No. 설정
									for (var i = 0; i < educationCreateTrainingSchedule.data01.length; i++) {
										educationCreateTrainingSchedule.data01[i].stat = "R";
										educationCreateTrainingSchedule.data01[i].id = "id_" + i;
										educationCreateTrainingSchedule.data01[i].no = i + 1;
										educationCreateTrainingSchedule.data01[i].sort = (educationCreateTrainingSchedule.data01[i].sort) ? educationCreateTrainingSchedule.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
									}
									educationCreateTrainingSchedule.dataView01.beginUpdate();
									educationCreateTrainingSchedule.dataView01.setItems(educationCreateTrainingSchedule.data01);
									educationCreateTrainingSchedule.dataView01.endUpdate();

									educationCreateTrainingSchedule.grid01.setFocus();
									educationCreateTrainingSchedule.grid01.invalidate();
								},

								//---------------------------------------------------
								// Row 추가
								//---------------------------------------------------
								rowAdd01: function () {
									// 변경사항 반영
									educationCreateTrainingSchedule.grid01.getEditController().commitCurrentEdit();

									var item = {
										stat: "C",
										id: "id_" + (new Date()).getTime(),
										sayongYn: "Y",
										nyeondo: $("#educationCreateTrainingSchedule").find("#s_year").val(),
										gwajeongGb: $("#educationCreateTrainingSchedule").find("#s_gwajeongGb").val(),
										hunryeonGb: $("#educationCreateTrainingSchedule").find("#s_hunryeonGb").val(),
									};
									educationCreateTrainingSchedule.dataView01.beginUpdate();
									educationCreateTrainingSchedule.dataView01.addItem(item);
									educationCreateTrainingSchedule.dataView01.endUpdate();

									educationCreateTrainingSchedule.grid01.setFocus();
									educationCreateTrainingSchedule.grid01.invalidate();

									// 마지막 페이지로 이동
									educationCreateTrainingSchedule.pagination01.reset(educationCreateTrainingSchedule.dataView01.items.length);
									educationCreateTrainingSchedule.dataView01.setPagingOptions({ pageNum: educationCreateTrainingSchedule.pagination01._getLastPage() - 1 });
									educationCreateTrainingSchedule.pagination01.movePageTo(educationCreateTrainingSchedule.pagination01._getLastPage());
									educationCreateTrainingSchedule.grid01.scrollRowIntoView((educationCreateTrainingSchedule.dataView01.items.length - (educationCreateTrainingSchedule.pagination01._options.itemsPerPage * (educationCreateTrainingSchedule.pagination01._getLastPage() - 1))) - 1);
									educationCreateTrainingSchedule.grid01.setActiveCell((educationCreateTrainingSchedule.dataView01.items.length - (educationCreateTrainingSchedule.pagination01._options.itemsPerPage * (educationCreateTrainingSchedule.pagination01._getLastPage() - 1))) - 1, 1);
								},

								//---------------------------------------------------
								// Row 삭제
								//---------------------------------------------------
								rowDelete01: function () {
									if (educationCreateTrainingSchedule.grid01.data.items.length == 0) {
										warningModal.show("확인", "삭제할 데이터가 없습니다.");
									} else if (educationCreateTrainingSchedule.grid01.activeRow === undefined || educationCreateTrainingSchedule.grid01.activeRow === null) {
										warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
									} else {
										// 변경사항 반영
										educationCreateTrainingSchedule.grid01.getEditController().commitCurrentEdit();

										var activePage = educationCreateTrainingSchedule.pagination01.getCurrentPage();
										var activeRow = educationCreateTrainingSchedule.grid01.activeRow + (educationCreateTrainingSchedule.pagination01._options.itemsPerPage * (educationCreateTrainingSchedule.pagination01.getCurrentPage() - 1));

										// 신규  Row이면 바로 삭제
										if (educationCreateTrainingSchedule.grid01.data.items[activeRow].stat == "C") {
											educationCreateTrainingSchedule.dataView01.deleteItem(educationCreateTrainingSchedule.grid01.data.items[activeRow].id);
											educationCreateTrainingSchedule.grid01.invalidate();
											educationCreateTrainingSchedule.pagination01.reset(educationCreateTrainingSchedule.grid01.data.items.length);
											educationCreateTrainingSchedule.pagination01.movePageTo(activePage);
											return;
										}

										// 사용중 코드 확인
										if (educationCreateTrainingSchedule.grid01.data.items[activeRow].sayongYn == "Y") {
											warningModal.show("확인", "사용중인 훈련코드는 삭제할 수 없습니다.");
											return;
										}

										confirmModal.show("삭제확인", "[" + educationCreateTrainingSchedule.grid01.data.items[activeRow].hunryeonNm + "] 삭제 하시겠습니까?");
										$("#confirmModal").find(".confirm").off("click").on("click", function () {
											var ajaxOption = {
												url: contextRoot + "/education/education/basicinfo/createTrainingSchedule/deleteTrainingSchedule.do",
												data: educationCreateTrainingSchedule.grid01.data.items[activeRow],
												success: educationCreateTrainingSchedule.deleteCallback01
											};
											ajaxRequest(ajaxOption);
										});
									}
								},
								deleteCallback01: function (responseData) {
									if (responseData.resultCode == "0") {
										alertModal.show("확인", responseData.resultMsg);
										// 삭제 성공이므로 재조회
										educationCreateTrainingSchedule.selectList01();
									} else {
										dangerModal.show("확인", responseData.resultMsg);
									}
								},

								//---------------------------------------------------
								// Data 저장
								//---------------------------------------------------
								dataSave01: function () {
									// 변경사항 반영
									educationCreateTrainingSchedule.grid01.getEditController().commitCurrentEdit();

									var data = [];
									if (!educationCreateTrainingSchedule.checkValid01(data)) return;

									if (data.length == 0) {
										warningModal.show("확인", "저장할 데이터가 없습니다.");
										return;
									}

									confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
									$("#confirmModal").find(".confirm").off("click").on("click", function () {
										var ajaxOption = {
											url: contextRoot + "/education/education/basicinfo/createTrainingSchedule/saveTrainingSchedule.do",
											data: { "dataList": JSON.stringify(data) },
											success: educationCreateTrainingSchedule.saveCallback01
										};
										ajaxRequest(ajaxOption);
									});
								},
								saveCallback01: function (responseData) {
									if (responseData.resultCode == "0") {
										alertModal.show("확인", responseData.resultMsg);
										// 저장 성공이므로 재조회
										educationCreateTrainingSchedule.selectList01();
									} else {
										dangerModal.show("확인", responseData.resultMsg);
									}
								},

								//---------------------------------------------------
								// 데이터 유효성 체크
								//---------------------------------------------------
								checkValid01: function (data) {
									var items = educationCreateTrainingSchedule.grid01.data.items;
									for (var i = 0; i < items.length; i++) {
										educationCreateTrainingSchedule.grid01.scrollRowIntoView((items.length - (educationCreateTrainingSchedule.pagination01._options.itemsPerPage * (educationCreateTrainingSchedule.pagination01._getLastPage() - 1))) - 1);
										educationCreateTrainingSchedule.grid01.setActiveCell((educationCreateTrainingSchedule.dataView01.items.length - (educationCreateTrainingSchedule.pagination01._options.itemsPerPage * (educationCreateTrainingSchedule.pagination01._getLastPage() - 1))) - 1, 1);

										var activePage = parseInt(i / educationCreateTrainingSchedule.pagination01._options.itemsPerPage) + 1;
										var activeRow = i % educationCreateTrainingSchedule.pagination01._options.itemsPerPage;

										if (items[i].stat == "C" || items[i].stat == "U") {
											educationCreateTrainingSchedule.pagination01.movePageTo(activePage);

											// 훈련구분
											if (items[i].hunryeonGb == null || items[i].hunryeonGb === "") {
												warningModal.show("확인", "훈련구분을 선택 하십시오.");
												educationCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
												educationCreateTrainingSchedule.grid01.setActiveCell(activeRow, 1);
												return false;
											}
											// 조구분
											if (items[i].joGb == null || items[i].joGb === "") {
												warningModal.show("확인", "조구분을 선택 하십시오.");
												educationCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
												educationCreateTrainingSchedule.grid01.setActiveCell(activeRow, 2);
												return false;
											}
											// 훈련과정
											if (items[i].hunryeonGwajeong == null || items[i].hunryeonGwajeong === "") {
												warningModal.show("확인", "훈련과정을 선택 하십시오.");
												educationCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
												educationCreateTrainingSchedule.grid01.setActiveCell(activeRow, 10);
												return false;
											}
											// 시작일자
											if (items[i].startDt == null || items[i].startDt.trim() === "") {
												warningModal.show("확인", "시작일자를 입력 하십시오.");
												educationCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
												educationCreateTrainingSchedule.grid01.setActiveCell(activeRow, 5);
												return false;
											}
											// 종료일자
											if (items[i].endDt == null || items[i].endDt.trim() === "") {
												warningModal.show("확인", "종료일자를 입력 하십시오.");
												educationCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
												educationCreateTrainingSchedule.grid01.setActiveCell(activeRow, 6);
												return false;
											}
											// 시작일자 > 종료일자 체크
											if (items[i].startDt.replace(/-/g, "") > items[i].endDt.replace(/-/g, "")) {
												warningModal.show("확인", "시작일자가 종료일자보다 클 수 없습니다.");
												educationCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
												educationCreateTrainingSchedule.grid01.setActiveCell(activeRow, 6);
												return false;
											}

											// 훈련대상자 입력기간 시작일자
											if (items[i].inputStartDt == null || items[i].inputStartDt.trim() === "") {
												warningModal.show("확인", "시작일자를 입력 하십시오.");
												educationCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
												educationCreateTrainingSchedule.grid01.setActiveCell(activeRow, 7);
												return false;
											}
											// 훈련대상자 입력기간 종료일자
											if (items[i].inputEndDt == null || items[i].inputEndDt.trim() === "") {
												warningModal.show("확인", "종료일자를 입력 하십시오.");
												educationCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
												educationCreateTrainingSchedule.grid01.setActiveCell(activeRow, 8);
												return false;
											}
											// 훈련대상자 입력기간 시작일자 > 종료일자 체크
											if (items[i].inputStartDt.replace(/-/g, "") > items[i].inputEndDt.replace(/-/g, "")) {
												warningModal.show("확인", "시작일자가 종료일자보다 클 수 없습니다.");
												educationCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
												educationCreateTrainingSchedule.grid01.setActiveCell(activeRow, 8);
												return false;
											}

											// 총기번호 입력가능 'Y'인 경우
											if (items[i].chongInputYn == "Y") {
												// 총번 입력 시작일자
												if (items[i].chongStartDt == null || items[i].chongStartDt.trim() === "") {
													warningModal.show("확인", "총번 입력 시작일자를 입력 하십시오.");
													educationCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
													educationCreateTrainingSchedule.grid01.setActiveCell(activeRow, 12);
													return false;
												}
												// 총번 입력 종료일자
												if (items[i].chongEndDt == null || items[i].chongEndDt.trim() === "") {
													warningModal.show("확인", "총번 입력 종료일자를 입력 하십시오.");
													educationCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
													educationCreateTrainingSchedule.grid01.setActiveCell(activeRow, 13);
													return false;
												}
												// 총번 입력 시작일자 > 종료일자 체크
												if (items[i].chongStartDt.replace(/-/g, "") > items[i].chongEndDt.replace(/-/g, "")) {
													warningModal.show("확인", "총번 입력 시작일자가 종료일자보다 클 수 없습니다.");
													educationCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
													educationCreateTrainingSchedule.grid01.setActiveCell(activeRow, 13);
													return false;
												}
											}
											data.push(items[i]);
										}
									}

									return true;
								},

								//---------------------------------------------------
								// 권한부여
								//---------------------------------------------------
								grant: function () {
									if (educationCreateTrainingSchedule.grid01.data.items.length == 0) {
										warningModal.show("확인", "훈련일정을 선택하십시오.");
										return;
									} else if (educationCreateTrainingSchedule.grid01.activeRow === undefined || educationCreateTrainingSchedule.grid01.activeRow === null) {
										warningModal.show("확인", "훈련일정을 선택하십시오.");
										return;
									}

									var activePage = educationCreateTrainingSchedule.pagination01.getCurrentPage();
									var activeRow = educationCreateTrainingSchedule.grid01.activeRow + (educationCreateTrainingSchedule.pagination01._options.itemsPerPage * (educationCreateTrainingSchedule.pagination01.getCurrentPage() - 1));

									// 파라미터 설정
									grantInstructorModal.setParamItem(educationCreateTrainingSchedule.grid01.data.items[activeRow]);

									// 교관/훈육관 권한 부여 모달 열기
									openModalPopup("grantInstructorModal");
								},
							};
						</script>
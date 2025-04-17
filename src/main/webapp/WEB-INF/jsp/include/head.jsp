<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
	request.setAttribute("contextRoot", request.getContextPath() != null ? request.getContextPath() : "");
%>
	<!-- Inter 폰트 -->
	<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap"
	<!-- Required meta tags -->
	<meta charset="utf-8"/>
	<meta name="viewport" content="width=device-width, initial-scale=1"/>
	<!--favicon-->
	<link rel="icon" href="${contextRoot}/assets/images/favicon-32x32.png" type="image/png" />
	<!--plugins-->
	<link href="${contextRoot}/assets/plugins/notifications/css/lobibox.min.css" rel="stylesheet" type="text/css"/>
	<link href="${contextRoot}/assets/plugins/vectormap/jquery-jvectormap-2.0.2.css" rel="stylesheet" type="text/css"/>
	<link href="${contextRoot}/assets/plugins/simplebar/css/simplebar.css" rel="stylesheet" type="text/css"/>
	<link href="${contextRoot}/assets/plugins/perfect-scrollbar/css/perfect-scrollbar.css" rel="stylesheet" type="text/css"/>
	<link href="${contextRoot}/assets/plugins/metismenu/css/metisMenu.min.css" rel="stylesheet" type="text/css"/>
	<!-- <link href="${contextRoot}/assets/plugins/select2/css/select2.min.css" rel="stylesheet" type="text/css"/> -->
	<!-- loader-->
	<link href="${contextRoot}/assets/css/pace.min.css" rel="stylesheet" type="text/css"/>
	<script src="${contextRoot}/assets/js/pace.min.js" type="text/javascript"></script>
	<!-- Bootstrap CSS -->
	<link href="${contextRoot}/assets/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
	<link href="${contextRoot}/assets/css/bootstrap-extended.css" rel="stylesheet" type="text/css"/>
	<link href="${contextRoot}/assets/css/fonts.google.Roboto.css" rel="stylesheet" type="text/css"/>
	<link href="${contextRoot}/assets/css/app.css" rel="stylesheet" type="text/css"/>
	<link href="${contextRoot}/assets/css/icons.css" rel="stylesheet" type="text/css"/>
	<!-- Theme Style CSS -->
	<link rel="stylesheet" href="${contextRoot}/assets/css/dark-theme.css" type="text/css"/>
	<link rel="stylesheet" href="${contextRoot}/assets/css/semi-dark.css" type="text/css"/>
	<link rel="stylesheet" href="${contextRoot}/assets/css/header-colors.css" type="text/css"/>
	
	<script>
		const contextRoot = "${contextRoot}";
	</script>
	
	<!-- Bootstrap JS -->
	<script src="${contextRoot}/assets/js/bootstrap.bundle.min.js" type="text/javascript"></script>
	<!--plugins-->
	<script src="${contextRoot}/assets/plugins/perfect-scrollbar/js/perfect-scrollbar.js" type="text/javascript"></script>
	<!-- <script src="${contextRoot}/assets/js/jquery.min.js" type="text/javascript"></script> -->
	<script src="${contextRoot}/resources/ncoa/js/jquery-3.7.1.js" type="text/javascript"></script>
	<script src="${contextRoot}/assets/plugins/simplebar/js/simplebar.min.js" type="text/javascript"></script>
	<script src="${contextRoot}/assets/plugins/metismenu/js/metisMenu.min.js" type="text/javascript"></script>
	<script src="${contextRoot}/assets/plugins/vectormap/jquery-jvectormap-2.0.2.min.js" type="text/javascript"></script>
    <script src="${contextRoot}/assets/plugins/vectormap/jquery-jvectormap-world-mill-en.js" type="text/javascript"></script>
	<script src="${contextRoot}/assets/plugins/chartjs/js/chart.js" type="text/javascript"></script>
	<script src="${contextRoot}/assets/plugins/sparkline-charts/jquery.sparkline.min.js" type="text/javascript"></script>
	<!-- <script src="${contextRoot}/assets/plugins/select2/js/select2.min.js" type="text/javascript"></script> -->
	<!--notification js -->
	<script src="${contextRoot}/assets/plugins/notifications/js/lobibox.min.js" type="text/javascript"></script>
	<script src="${contextRoot}/assets/plugins/notifications/js/notifications.min.js" type="text/javascript"></script>

	<!-- Toast UI -->
	<link rel="stylesheet" href="${contextRoot}/resources/ncoa/js/tui-calendar/toastui-calendar.css" type="text/css"/>
	<script src="${contextRoot}/resources/ncoa/js/tui-calendar/toastui-calendar.js" type="text/javascript"></script>
	<link rel="stylesheet" href="${contextRoot}/resources/ncoa/js/tui-pagination/tui-pagination.css" type="text/css"/>
	<script src="${contextRoot}/resources/ncoa/js/tui-pagination/tui-pagination.js" type="text/javascript"></script>

	<!-- 슬릭그리드 기본 CSS -->
	<link rel="stylesheet" href="${contextRoot}/resources/ncoa/js/slickgrid/css/slick.grid.css" type="text/css"/>
	<link rel="stylesheet" href="${contextRoot}/resources/ncoa/js/slickgrid/css/slick.columnpicker.css" type="text/css"/>
	<link rel="stylesheet" href="${contextRoot}/resources/ncoa/js/slickgrid/css/slick-icons.css" type="text/css"/>
	<link rel="stylesheet" href="${contextRoot}/resources/ncoa/js/slickgrid/css/slick-alpine-theme.css" type="text/css"/>
	<link rel="stylesheet" href="${contextRoot}/resources/ncoa/js/slickgrid/css/flatpickr.min.css" type="text/css"/>
	<link rel="stylesheet" href="${contextRoot}/resources/ncoa/js/slickgrid/css/example-demo.css" type="text/css"/>
	<link rel="stylesheet" href="${contextRoot}/resources/ncoa/js/slickgrid/lib/select2.css" type="text/css"/>
  	
  	<!-- jquery-ui가 없으면 안예쁘게 나옴 -->
	<!-- <link rel="stylesheet" href="${contextRoot}/resources/ncoa/css/jquery-ui.css" type="text/css"/> -->
	<!-- 필수 jquery library -->
	<script src="${contextRoot}/resources/ncoa/js/jquery-ui.js" type="text/javascript"></script>
	<script src="${contextRoot}/resources/ncoa/js/slickgrid/lib/jquery.event.drag-2.3.0.js" type="text/javascript"></script>
	<!-- 필수 슬릭그리드 library -->
	<script src="${contextRoot}/resources/ncoa/js/slickgrid/slick.core.js" type="text/javascript"></script>
	<script src="${contextRoot}/resources/ncoa/js/slickgrid/slick.interactions.js" type="text/javascript"></script>	
	<script src="${contextRoot}/resources/ncoa/js/slickgrid/slick.editors-custom.js" type="text/javascript"></script>
	<script src="${contextRoot}/resources/ncoa/js/slickgrid/slick.formatters-custom.js" type="text/javascript"></script>
	<script src="${contextRoot}/resources/ncoa/js/slickgrid/plugins/slick.checkboxselectcolumn.js" type="text/javascript"></script>
	<script src="${contextRoot}/resources/ncoa/js/slickgrid/plugins/slick.rowselectionmodel.js" type="text/javascript"></script>
	<script src="${contextRoot}/resources/ncoa/js/slickgrid/slick.grid-custom.js" type="text/javascript"></script>
	<script src="${contextRoot}/resources/ncoa/js/slickgrid/slick.groupitemmetadataprovider-custom.js" type="text/javascript"></script>	
	<script src="${contextRoot}/resources/ncoa/js/slickgrid/slick.dataview.js" type="text/javascript"></script>
	<script src="${contextRoot}/resources/ncoa/js/slickgrid/lib/select2.js" type="text/javascript"></script>
	<script src="${contextRoot}/resources/ncoa/js/slickgrid/controls/slick.columnpicker.js" type="text/javascript"></script>
	<script src="${contextRoot}/resources/ncoa/js/slickgrid/plugins/slick.resizer.js" type="text/javascript"></script>
	<script src="${contextRoot}/resources/ncoa/js/slickgrid/plugins/slick.cellrangedecorator.js" type="text/javascript"></script>	
	<script src="${contextRoot}/resources/ncoa/js/slickgrid/plugins/slick.cellrangeselector.js" type="text/javascript"></script>	
	<script src="${contextRoot}/resources/ncoa/js/slickgrid/plugins/slick.cellselectionmodel.js" type="text/javascript"></script>	
	<!--행 높이용 확장-->
	<script src="https://cdn.jsdelivr.net/gh/mleibman/SlickGrid@2.4.18/plugins/slick.rowmetadataprovider.js"></script>

	<script src="${contextRoot}/resources/ncoa/js/validate.min.js" type="text/javascript"></script>
	<script src="${contextRoot}/resources/ncoa/js/printThis.js" type="text/javascript"></script>
	<script src="${contextRoot}/resources/ncoa/js/moment.min.js" type="text/javascript"></script>
	<script src="${contextRoot}/resources/ncoa/js/flatpickr.js" type="text/javascript"></script>
	<script src="${contextRoot}/resources/ncoa/js/flatpickr-ko.js" type="text/javascript"></script>
	<script src="${contextRoot}/resources/ncoa/js/Sortable.min.js" type="text/javascript"></script>
	<script src="${contextRoot}/resources/ncoa/js/sortable-cdn-fallback.js" type="text/javascript"></script>
	<script src="${contextRoot}/resources/ncoa/js/slickgrid-export-to-excel/js/require.js" type="text/javascript"></script>
	<script src="${contextRoot}/resources/ncoa/js/slickgrid-export-to-excel/js/underscore.js" type="text/javascript"></script>
	<script src="${contextRoot}/resources/ncoa/js/slickgrid-export-to-excel/jquery.slickgrid.export.excel.js" type="text/javascript"></script>

	<script src="${contextRoot}/resources/ncoa/js/common.js" type="text/javascript"></script>
	
	<title>육군부사관학교</title>

	<script>
		// flatpickr 로케일 적용
		flatpickr.localize(flatpickr.l10ns.ko);
	</script>
	
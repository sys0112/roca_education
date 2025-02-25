<%@ page contentType="text/html; charset=utf-8"%>

<script>
$(document).ready(function() {
	dangerModal.show("시스템 알림", "${loginMessage}");
	$("#dangerModal").find(".confirm").off("click").on("click", function() {
		location.href= "${contextRoot}/";
	});	
});
</script>
</html>

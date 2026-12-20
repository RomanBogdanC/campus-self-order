<%@ tag pageEncoding="UTF-8" %>
<%@ attribute name="pageTitle" required="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>${empty pageTitle ? 'Campus Self-Order' : pageTitle}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            padding-top: 64px;
        }
        @media print {
            .no-print {
                display: none;
            }
            body {
                padding-top: 0;
            }
        }
    </style>
</head>
<body>
    <jsp:include page="/WEB-INF/pages/menu.jsp" />

    <main class="container mt-4">
        <jsp:doBody />
    </main>

    <jsp:include page="/WEB-INF/pages/footer.jsp" />

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<html>
<head>
    <title>Nouvelle Demande</title>

    <style>

        body{
            font-family: Arial;
            background:#f4f6f9;
            display:flex;
            justify-content:center;
            align-items:center;
            height:100vh;
        }

        .container{
            width:400px;
            background:white;
            padding:30px;
            border-radius:10px;
            box-shadow:0 0 20px rgba(0,0,0,0.1);
        }

        h2{
            text-align:center;
            margin-bottom:25px;
            color:#333;
        }

        input{
            width:100%;
            padding:12px;
            margin-top:10px;
            margin-bottom:20px;
            border:1px solid #ccc;
            border-radius:5px;
            font-size:15px;
        }

        select{
            width:100%;
            padding:12px;
            margin-top:10px;
            margin-bottom:20px;
            border:1px solid #ccc;
            border-radius:5px;
            font-size:15px;
        }

        button{
            width:100%;
            padding:12px;
            border:none;
            background:#007bff;
            color:white;
            font-size:16px;
            border-radius:5px;
            cursor:pointer;
        }

        button:hover{
            background:#0056b3;
        }

    </style>

</head>

<body>

<div class="container">

    <h2>Nouvelle Demande</h2>

    <form action="${pageContext.request.contextPath}/demande/save"
          method="post">

        <div style="text-align:center; font-size:18px; margin-bottom:20px;">
            <strong>Référence :</strong>
            <span id="refDisplay" style="color:#007bff;"></span>
        </div>

        <input type="hidden" name="id" value="${demande.id}">

        <label>Nom du client</label>
        <input type="text"
               name="client.nom"
               required>
        <label>Prenom du client</label>
        <input type="text"
               name="client.prenom"
               required>

        <label>Lieu</label>
        <input type="text"
               name="lieu"
               value="${demande.lieu}"
               required>

        <input type="hidden" name="reference" id="referenceInput">

        <label>Commune</label>
        <select name="commune.id">

            <option value="" disabled selected>
                Choisir la commune
            </option>
            <c:forEach items="${communes}" var="c">

                <option value="${c.id}">

                    ${c.labelle}

                </option>

            </c:forEach>

        </select>

        <input type="datetime" name="status.date" id="" required>

        <button type="submit">
            Enregistrer
        </button>

    </form>

</div>

</body>
</html>
<script>
    function generateReference() {
        const now = new Date();

        const year = now.getFullYear();
        const time = now.getTime();

        return "REF-" + year + "-" + time.toString().slice(-6);
    }

    const ref = generateReference();

    document.getElementById("refDisplay").innerText = ref;

    document.getElementById("referenceInput").value = ref;
</script>
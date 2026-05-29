<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Nouvelle Demande" scope="request"/>
<c:set var="pageActive" value="demandes" scope="request"/>
<%@ include file="_navbar.jsp" %>

<main class="page-main">

    <div class="page-header">
        <div class="page-header-inner">
            <nav class="breadcrumb">
                <a href="${pageContext.request.contextPath}/demande/list">Demandes</a>
                <span class="breadcrumb-sep">›</span>
                <span>Nouvelle demande</span>
            </nav>
            <h1 class="page-title">Nouvelle demande</h1>
            <p class="page-subtitle">Remplissez les informations pour enregistrer une demande client.</p>
        </div>
    </div>

    <div class="content-area">
        <div class="content-narrow">

            <div class="ref-badge">
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/></svg>
                Référence :&nbsp;<strong id="refDisplay">—</strong>
            </div>

            <form action="${pageContext.request.contextPath}/demande/save" method="post">

                <input type="hidden" name="id"        value="${demande.id}">
                <input type="hidden" name="reference" id="referenceInput">

                <div class="card">

                    <div class="form-section">
                        <p class="form-section-title">Informations client</p>

                        <div class="form-row">
                            <div class="form-group">
                                <label>Nom <span class="required">*</span></label>
                                <input type="text" name="client.nom"
                                       placeholder="Rakoto" required>
                            </div>
                            <div class="form-group">
                                <label>Prénom <span class="required">*</span></label>
                                <input type="text" name="client.prenom"
                                       placeholder="Jean" required>
                            </div>
                        </div>
                    </div>

                    <div class="form-section">
                        <p class="form-section-title">Localisation</p>

                        <div class="form-group">
                            <label>Lieu <span class="required">*</span></label>
                            <input type="text" name="lieu"
                                   value="${demande.lieu}"
                                   placeholder="Ex : Lot II J 45 Ambohidratrimo"
                                   required>
                        </div>

                        <div class="form-group">
                            <label>Commune <span class="required">*</span></label>
                            <select name="commune.id" required>
                                <option value="" disabled selected>Choisir la commune…</option>
                                <c:forEach items="${communes}" var="c">
                                    <option value="${c.id}">${c.libelle}</option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>

                    <div class="form-section" style="margin-bottom:0">
                        <p class="form-section-title">Date</p>

                        <div class="form-group" style="margin-bottom:0">
                            <label>Date de la demande <span class="required">*</span></label>
                            <input type="datetime-local" name="dateStatus" required>
                        </div>
                    </div>

                </div>

                <button type="submit" class="btn btn-primary btn-full btn-lg" style="margin-top:20px">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 6 9 17l-5-5"/></svg>
                    Enregistrer la demande
                </button>

            </form>
        </div>
    </div>

</main>

<footer class="site-footer">
    <div class="footer-inner">
        <span class="footer-brand">Faurrage</span>
        <nav class="footer-links">
            <a href="#">Aide</a>
            <a href="#">Contact</a>
        </nav>
        <span class="footer-copy">© 2025 Faurrage. Tous droits réservés.</span>
    </div>
</footer>

</body>
</html>

<script>
    function generateReference() {
        const now  = new Date();
        const year = now.getFullYear();
        const time = now.getTime();
        return "DMD-" + year + "-" + time.toString().slice(-6);
    }
    const ref = generateReference();
    document.getElementById("refDisplay").innerText    = ref;
    document.getElementById("referenceInput").value   = ref;
</script>

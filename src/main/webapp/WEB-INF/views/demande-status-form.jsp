<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Ajouter un statut" scope="request"/>
<c:set var="pageActive" value="status" scope="request"/>
<%@ include file="_navbar.jsp" %>

<main class="page-main">

    <div class="page-header">
        <div class="page-header-inner">
            <nav class="breadcrumb">
                <a href="${pageContext.request.contextPath}/demande/list">Demandes</a>
                <span class="breadcrumb-sep">›</span>
                <span>Ajouter un statut</span>
            </nav>
            <h1 class="page-title">Ajouter un statut de demande</h1>
            <p class="page-subtitle">Enregistrez l'avancement d'une demande existante.</p>
        </div>
    </div>

    <div class="content-area">
        <div class="content-narrow">
            <div class="card">

                <form action="${pageContext.request.contextPath}/demande-status/save" method="post">

                    <div class="form-group">
                        <label>Référence demande <span class="required">*</span></label>
                        <input type="text" name="reference"
                               placeholder="Ex : DMD-2025-483920"
                               required>
                        <p class="input-hint">Saisissez la référence exacte de la demande concernée.</p>
                    </div>

                    <div class="form-group">
                        <label>Statut <span class="required">*</span></label>
                        <select name="status.id" required>
                            <option value="">— Choisir un statut —</option>
                            <c:forEach items="${status}" var="s">
                                <option value="${s.id}">${s.libelle}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Date <span class="required">*</span></label>
                        <input type="datetime-local" name="date" required>
                    </div>

                    <div class="form-group" style="margin-bottom:0">
                        <label>Observation</label>
                        <textarea name="observation"
                                  placeholder="Notes complémentaires sur ce statut…"></textarea>
                    </div>

                    <div style="display:flex; gap:12px; margin-top:24px;">
                        <a href="${pageContext.request.contextPath}/demande/list"
                           class="btn btn-ghost" style="flex:1; justify-content:center">
                            Annuler
                        </a>
                        <button type="submit" class="btn btn-primary" style="flex:2; justify-content:center">
                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 6 9 17l-5-5"/></svg>
                            Enregistrer le statut
                        </button>
                    </div>

                </form>
            </div>
        </div>
    </div>

</main>

<footer class="site-footer">
    <div class="footer-inner">
        <span class="footer-brand">Faurrage</span>
        <nav class="footer-links"><a href="#">Aide</a><a href="#">Contact</a></nav>
        <span class="footer-copy">© 2025 Faurrage. Tous droits réservés.</span>
    </div>
</footer>
</body>
</html>

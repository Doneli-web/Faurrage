<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Modifier un statut" scope="request"/>
<c:set var="pageActive" value="status" scope="request"/>
<%@ include file="_navbar.jsp" %>

<main class="page-main">

    <div class="page-header">
        <div class="page-header-inner">
            <nav class="breadcrumb">
                <a href="${pageContext.request.contextPath}/demande/list">Demandes</a>
                <span class="breadcrumb-sep">›</span>
                <span>Modifier un statut</span>
            </nav>
            <h1 class="page-title">Modifier un statut de demande</h1>
            <p class="page-subtitle">Saisissez la référence pour charger les statuts associés.</p>
        </div>
    </div>

    <div class="content-area">
        <div class="content-narrow">

            <div class="card">

                <form action="${pageContext.request.contextPath}/demande-status/update" method="post">

                    <div class="form-group">
                        <label>Référence demande <span class="required">*</span></label>
                        <input type="text" id="reference" name="reference"
                               placeholder="Ex : DMD-2025-483920"
                               required autocomplete="off">
                    </div>

                    <%-- Statuts existants chargés dynamiquement --%>
                    <div id="statusBox" style="margin-bottom:8px"></div>

                    <div class="form-group">
                        <label>Statut à modifier <span class="required">*</span></label>
                        <select name="status.id" id="statusSelect" required>
                            <option value="">— Choisir un statut —</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Nouvelle date <span class="required">*</span></label>
                        <input type="datetime-local" name="date" required>
                    </div>

                    <div class="form-group" style="margin-bottom:0">
                        <label>Nouvelle observation</label>
                        <textarea name="observation"
                                  placeholder="Notes complémentaires…"></textarea>
                    </div>

                    <div style="display:flex; gap:12px; margin-top:24px;">
                        <a href="${pageContext.request.contextPath}/demande/list"
                           class="btn btn-ghost" style="flex:1; justify-content:center">
                            Annuler
                        </a>
                        <button type="submit" class="btn btn-primary" style="flex:2; justify-content:center">
                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"/><path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4Z"/></svg>
                            Enregistrer les modifications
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

<script src="${pageContext.request.contextPath}/js/script-status-update.js" defer></script>

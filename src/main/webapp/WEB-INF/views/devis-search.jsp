<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Rechercher des devis" scope="request"/>
<c:set var="pageActive" value="recherche" scope="request"/>
<%@ include file="_navbar.jsp" %>

<main class="page-main" style="display:flex; align-items:center; justify-content:center; min-height:calc(100vh - 120px);">

    <div style="width:100%; max-width:480px; padding:24px;">

        <div style="text-align:center; margin-bottom:32px;">
            <div style="width:56px; height:56px; background:var(--brand-light); border-radius:14px;
                        display:flex; align-items:center; justify-content:center; margin:0 auto 16px;">
                <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="var(--brand)" stroke-width="2">
                    <circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/>
                </svg>
            </div>
            <h1 class="page-title">Rechercher des devis</h1>
            <p class="page-subtitle" style="margin-top:6px">
                Entrez la référence d'une demande pour afficher ses devis associés.
            </p>
        </div>

        <div class="card">
            <form action="${pageContext.request.contextPath}/devis/liste" method="get">

                <div class="form-group" style="margin-bottom:16px">
                    <label>Référence de la demande <span class="required">*</span></label>
                    <input type="text"
                           name="reference"
                           placeholder="Ex : DMD-2025-483920"
                           required
                           autofocus>
                </div>

                <button type="submit" class="btn btn-primary btn-full btn-lg">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/>
                    </svg>
                    Rechercher
                </button>

            </form>
        </div>

        <p style="text-align:center; margin-top:20px; font-size:13px; color:var(--muted);">
            Vous pouvez aussi
            <a href="${pageContext.request.contextPath}/devis/add-multi"
               style="color:var(--brand); text-decoration:none; font-weight:500">créer un nouveau devis</a>.
        </p>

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

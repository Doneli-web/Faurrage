<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="pageTitle" value="Liste des demandes" scope="request"/>
<c:set var="pageActive" value="demandes" scope="request"/>
<%@ include file="_navbar.jsp" %>

<main class="page-main">

    <div class="page-header">
        <div class="page-header-inner" style="display:flex; align-items:flex-start; justify-content:space-between; gap:24px; flex-wrap:wrap;">
            <div>
                <nav class="breadcrumb">
                    <a href="${pageContext.request.contextPath}/">Accueil</a>
                    <span class="breadcrumb-sep">›</span>
                    <span>Demandes</span>
                </nav>
                <h1 class="page-title">Toutes les demandes</h1>
                <p class="page-subtitle">
                    <c:choose>
                        <c:when test="${not empty demandes}">${fn:length(demandes)} demande(s) enregistrée(s)</c:when>
                        <c:otherwise>Aucune demande pour le moment</c:otherwise>
                    </c:choose>
                </p>
            </div>
            <a href="${pageContext.request.contextPath}/demande/add" class="btn btn-primary" style="margin-top:4px">
                <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
                Nouvelle demande
            </a>
        </div>
    </div>

    <div class="content-area">

        <%-- Barre de filtrage rapide --%>
        <div style="display:flex; align-items:center; gap:12px; margin-bottom:20px;">
            <div style="position:relative; flex:1; max-width:360px;">
                <svg style="position:absolute; left:12px; top:50%; transform:translateY(-50%); pointer-events:none; color:var(--muted);"
                     width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/>
                </svg>
                <input type="text" id="searchInput"
                       placeholder="Filtrer par référence, client, lieu…"
                       style="padding-left:38px; padding-right:14px;">
            </div>
        </div>

        <c:choose>
            <c:when test="${empty demandes}">
                <div class="table-wrap">
                    <div class="empty-state">
                        <svg width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18M8 14h.01M12 14h.01M16 14h.01M8 18h.01M12 18h.01M16 18h.01"/></svg>
                        <h3>Aucune demande</h3>
                        <p>Créez votre première demande pour commencer.</p>
                        <a href="${pageContext.request.contextPath}/demande/add"
                           class="btn btn-primary" style="margin-top:20px; display:inline-flex">
                            + Nouvelle demande
                        </a>
                    </div>
                </div>
            </c:when>
            <c:otherwise>
                <div class="table-wrap">
                    <table id="demandeTable">
                        <thead>
                            <tr>
                                <th>Référence</th>
                                <th>Client</th>
                                <th>Lieu</th>
                                <th>Commune</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${demandes}" var="d">
                                <tr>
                                    <td>
                                        <span class="badge badge-blue">${d.reference}</span>
                                    </td>
                                    <td>
                                        <div style="font-weight:500">${d.client.nom} ${d.client.prenom}</div>
                                    </td>
                                    <td style="color:var(--muted)">${d.lieu}</td>
                                    <td style="color:var(--muted)">${d.commune.libelle}</td>
                                    <td>
                                        <div style="display:flex; gap:8px; flex-wrap:wrap;">
                                            <a href="${pageContext.request.contextPath}/devis/liste?reference=${d.reference}"
                                               class="btn btn-ghost" style="padding:6px 12px; font-size:13px">
                                                Voir devis
                                            </a>
                                            <a href="${pageContext.request.contextPath}/demande/edit/${d.id}"
                                               class="btn btn-ghost" style="padding:6px 12px; font-size:13px">
                                                Modifier
                                            </a>
                                            <a href="${pageContext.request.contextPath}/demande/delete/${d.id}"
                                               class="btn btn-danger"
                                               style="padding:6px 12px; font-size:13px"
                                               onclick="return confirm('Supprimer la demande ${d.reference} ?')">
                                                Supprimer
                                            </a>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>

                <p class="text-muted" style="margin-top:12px; text-align:right" id="countLabel">
                    ${fn:length(demandes)} résultat(s)
                </p>
            </c:otherwise>
        </c:choose>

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
    const searchInput = document.getElementById("searchInput");
    const table       = document.getElementById("demandeTable");
    const countLabel  = document.getElementById("countLabel");

    if (searchInput && table) {
        searchInput.addEventListener("input", function () {
            const q   = this.value.toLowerCase();
            const rows = table.querySelectorAll("tbody tr");
            let visible = 0;
            rows.forEach(row => {
                const match = row.textContent.toLowerCase().includes(q);
                row.style.display = match ? "" : "none";
                if (match) visible++;
            });
            if (countLabel) countLabel.textContent = visible + " résultat(s)";
        });
    }
</script>

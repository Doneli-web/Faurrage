<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Devis de la demande" scope="request"/>
<c:set var="pageActive" value="recherche" scope="request"/>
<%@ include file="_navbar.jsp" %>

<main class="page-main">

    <div class="page-header">
        <div class="page-header-inner" style="display:flex; align-items:flex-start; justify-content:space-between; gap:24px; flex-wrap:wrap;">
            <div>
                <nav class="breadcrumb">
                    <a href="${pageContext.request.contextPath}/devis/search">Recherche</a>
                    <span class="breadcrumb-sep">›</span>
                    <span>Devis</span>
                </nav>
                <h1 class="page-title">Devis — <span style="color:var(--brand)">${reference}</span></h1>
                <p class="page-subtitle">Détail des devis associés à cette demande.</p>
            </div>
            <a href="${pageContext.request.contextPath}/devis/add-multi"
               class="btn btn-primary" style="margin-top:4px">
                <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
                    <line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/>
                </svg>
                Nouveau devis
            </a>
        </div>
    </div>

    <div class="content-area">

        <c:choose>

            <c:when test="${empty listDevis}">
                <div class="table-wrap">
                    <div class="empty-state">
                        <svg width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
                            <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8Z"/>
                            <polyline points="14 2 14 8 20 8"/><line x1="8" y1="13" x2="16" y2="13"/>
                            <line x1="8" y1="17" x2="16" y2="17"/>
                        </svg>
                        <h3>Aucun devis trouvé</h3>
                        <p>Cette demande ne possède pas encore de devis.</p>
                        <a href="${pageContext.request.contextPath}/devis/add-multi"
                           class="btn btn-primary" style="margin-top:20px; display:inline-flex">
                            + Créer un devis
                        </a>
                    </div>
                </div>
            </c:when>

            <c:otherwise>
                <c:forEach items="${listDevis}" var="item">

                    <div style="margin-bottom:32px;">

                        <%-- En-tête du groupe --%>
                        <div style="display:flex; align-items:center; justify-content:space-between;
                                    margin-bottom:12px; flex-wrap:wrap; gap:8px;">
                            <div style="display:flex; align-items:center; gap:10px;">
                                <span class="badge badge-blue" style="font-size:13px; padding:5px 14px;">
                                    ${item.devis.type.libelle}
                                </span>
                                <c:if test="${not empty item.devis.description}">
                                    <span style="font-size:13px; color:var(--muted)">${item.devis.description}</span>
                                </c:if>
                            </div>

                            <%-- Calcul du total du groupe --%>
                            <span style="font-size:15px; font-weight:600; color:var(--brand-dark)">
                                Total :
                                <c:set var="groupTotal" value="0"/>
                                <c:forEach items="${item.devisDetail}" var="d">
                                    <c:set var="groupTotal" value="${groupTotal + d.quantite * d.prix_unitaire}"/>
                                </c:forEach>
                                ${groupTotal} Ar
                            </span>
                        </div>

                        <div class="table-wrap">
                            <table>
                                <thead>
                                    <tr>
                                        <th>Libellé</th>
                                        <th style="text-align:right">Quantité</th>
                                        <th style="text-align:right">Prix unitaire</th>
                                        <th style="text-align:right">Montant</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${item.devisDetail}" var="detail">
                                        <tr>
                                            <td style="font-weight:500">${detail.libelle}</td>
                                            <td style="text-align:right; color:var(--muted)">${detail.quantite}</td>
                                            <td style="text-align:right; color:var(--muted)">
                                                ${detail.prix_unitaire} Ar
                                            </td>
                                            <td style="text-align:right; font-weight:600; color:var(--brand-dark)">
                                                ${detail.quantite * detail.prix_unitaire} Ar
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>

                    </div>

                </c:forEach>
            </c:otherwise>

        </c:choose>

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

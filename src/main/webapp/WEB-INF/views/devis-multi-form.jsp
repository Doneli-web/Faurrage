<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Création devis multiple" scope="request"/>
<c:set var="pageActive" value="devis" scope="request"/>
<%@ include file="_navbar.jsp" %>

<style>
    /* Styles spécifiques à cette page */
    .client-info-box {
        background: var(--brand-light);
        color: var(--brand-dark);
        border: 1px solid #bfdbfe;
        border-radius: var(--radius);
        padding: 12px 16px;
        font-size: 14px;
        margin-top: 10px;
        display: none;
        animation: fadeIn .2s ease;
    }
    @keyframes fadeIn { from { opacity:0; transform:translateY(-4px); } to { opacity:1; transform:translateY(0); } }

    .client-info-box.loading {
        color: var(--brand);
        font-style: italic;
    }
    .client-info-box.error {
        background: #fef2f2; color: var(--danger); border-color: #fecaca;
    }

    .total-bar {
        background: var(--brand-light);
        border: 1px solid #bfdbfe;
        border-radius: var(--radius-lg);
        padding: 16px 24px;
        display: flex; align-items: center; justify-content: space-between;
        margin: 20px 0;
    }
    .total-bar span:first-child { font-size: 14px; color: var(--muted); }
    .total-bar .total-value { font-size: 22px; font-weight: 600; color: var(--brand-dark); }

    /* Inline table inputs */
    .line-table td input {
        border: 1px solid var(--border);
        border-radius: 7px;
        padding: 8px 10px;
        font-size: 13px;
        background: var(--bg);
        width: 100%;
        min-width: 80px;
        transition: border-color .15s;
    }
    .line-table td input:focus { border-color: var(--brand); outline:none; background:white; }
    .line-table td { padding: 10px 12px; vertical-align: middle; }
    .line-table td:last-child { width: 48px; text-align:center; }

    .montant-cell { font-weight: 600; color: var(--brand-dark); font-size: 14px; }
</style>

<main class="page-main">

    <div class="page-header">
        <div class="page-header-inner">
            <nav class="breadcrumb">
                <a href="${pageContext.request.contextPath}/demande/list">Demandes</a>
                <span class="breadcrumb-sep">›</span>
                <span>Création devis multiple</span>
            </nav>
            <h1 class="page-title">Création de devis multiple</h1>
            <p class="page-subtitle">Associez plusieurs lignes de devis à une demande existante.</p>
        </div>
    </div>

    <div class="content-area">

        <form action="${pageContext.request.contextPath}/devis/save-multiple" method="post">

            <%-- Infos générales --%>
            <div class="card" style="margin-bottom:24px">
                <p class="form-section-title" style="margin-bottom:20px">Informations générales</p>

                <div class="form-row">

                    <div class="form-group" style="margin-bottom:0">
                        <label>Référence demande <span class="required">*</span></label>
                        <input type="text"
                               id="reference"
                               name="reference"
                               placeholder="Ex : DMD-2025-483920"
                               required autocomplete="off">
                        <div id="clientInfo" class="client-info-box"></div>
                    </div>

                    <div class="form-group" style="margin-bottom:0">
                        <label>Type de devis <span class="required">*</span></label>
                        <select name="devis.type.id" required>
                            <option value="">— Choisir —</option>
                            <c:forEach items="${types}" var="t">
                                <option value="${t.id}">${t.libelle}</option>
                            </c:forEach>
                        </select>
                    </div>

                </div>
            </div>

            <%-- Lignes de devis --%>
            <div class="card">
                <p class="form-section-title" style="margin-bottom:20px">Lignes de devis</p>

                <div class="table-wrap" style="box-shadow:none; border-radius:var(--radius);">
                    <table class="line-table">
                        <thead>
                            <tr>
                                <th style="min-width:200px">Libellé</th>
                                <th style="min-width:100px; text-align:right">Quantité</th>
                                <th style="min-width:130px; text-align:right">Prix unitaire (Ar)</th>
                                <th style="min-width:120px; text-align:right">Montant</th>
                                <th></th>
                            </tr>
                        </thead>
                        <tbody id="tbody"></tbody>
                    </table>
                </div>

                <button type="button"
                        class="btn btn-success"
                        style="margin-top:16px"
                        onclick="addRow()">
                    <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
                        <line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/>
                    </svg>
                    Ajouter une ligne
                </button>

                <div class="total-bar">
                    <span>Total général</span>
                    <span class="total-value"><span id="grandTotal">0.00</span> Ar</span>
                </div>

                <button type="submit" class="btn btn-primary btn-full btn-lg">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <path d="M20 6 9 17l-5-5"/>
                    </svg>
                    Enregistrer le devis
                </button>
            </div>

        </form>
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

<script src="${pageContext.request.contextPath}/js/script.js" defer></script>

<script>
    /* ── Recherche client par référence ─────────── */
    let debounceTimer;
    document.getElementById("reference").addEventListener("input", function () {
        clearTimeout(debounceTimer);
        const box = document.getElementById("clientInfo");
        const ref = this.value.trim();
        if (ref.length < 6) { box.style.display = "none"; return; }

        box.className = "client-info-box loading";
        box.style.display = "block";
        box.textContent = "Recherche en cours…";

        debounceTimer = setTimeout(() => {
            fetch("${pageContext.request.contextPath}/devis/reference/client?reference=" + encodeURIComponent(ref))
                .then(r => r.json())
                .then(client => {
                    if (client) {
                        box.className = "client-info-box";
                        box.innerHTML =
                            "<strong>" + client.nom + " " + client.prenom + "</strong>" +
                            (client.email ? " &mdash; " + client.email : "");
                    } else {
                        box.className = "client-info-box error";
                        box.textContent = "Aucune demande trouvée pour cette référence.";
                    }
                })
                .catch(() => {
                    box.className = "client-info-box error";
                    box.textContent = "Erreur lors de la recherche.";
                });
        }, 400);
    });

    /* ── Lignes de devis ─────────────────────────── */
    let rowIndex = 0;

    function addRow() {
        const i = rowIndex++;
        const tbody = document.getElementById("tbody");
        const tr = document.createElement("tr");
        tr.id = "row-" + i;
        tr.innerHTML =
            '<td><input type="text" name="devisDetails[' + i + '].libelle" placeholder="Description du poste" required></td>' +
            '<td><input type="number" step="0.01" min="0" id="qty-' + i + '" name="devisDetails[' + i + '].quantite"' +
            '          oninput="updateRow(' + i + ')" placeholder="0" required></td>' +
            '<td><input type="number" step="0.01" min="0" id="prix-' + i + '" name="devisDetails[' + i + '].prix_unitaire"' +
            '          oninput="updateRow(' + i + ')" placeholder="0" required></td>' +
            '<td class="montant-cell" id="montant-' + i + '" style="text-align:right">0.00 Ar</td>' +
            '<td><button type="button" onclick="removeRow(' + i + ')" title="Supprimer"' +
            '    style="background:none;border:none;cursor:pointer;color:var(--danger);padding:4px;font-size:18px;">×</button></td>';
        tbody.appendChild(tr);
    }

    function removeRow(i) {
        const row = document.getElementById("row-" + i);
        if (row) row.remove();
        updateTotal();
    }

    function updateRow(i) {
        const q = parseFloat(document.getElementById("qty-" + i)?.value) || 0;
        const p = parseFloat(document.getElementById("prix-" + i)?.value) || 0;
        const m = (q * p).toFixed(2);
        const cell = document.getElementById("montant-" + i);
        if (cell) cell.textContent = parseFloat(m).toLocaleString("fr-FR") + " Ar";
        updateTotal();
    }

    function updateTotal() {
        let total = 0;
        document.querySelectorAll(".montant-cell").forEach(cell => {
            total += parseFloat(cell.textContent.replace(/[^0-9.,]/g, "").replace(",", ".")) || 0;
        });
        document.getElementById("grandTotal").textContent = total.toLocaleString("fr-FR", { minimumFractionDigits: 2 });
    }

    /* Ajouter une première ligne au chargement */
    addRow();
</script>

/* ============================================================
   script.js — Devis multi-form
   Gestion des lignes de devis + recherche client par référence
   ============================================================ */

"use strict";

/* ── État ────────────────────────────────────────────────── */
let rowIndex  = 0;
let debounce  = null;

/* ── Init ────────────────────────────────────────────────── */
document.addEventListener("DOMContentLoaded", () => {
    addRow();
    bindReference();
});

/* ── Recherche client ────────────────────────────────────── */
function bindReference() {
    const input    = document.getElementById("reference");
    const infoBox  = document.getElementById("clientInfo");
    if (!input || !infoBox) return;

    input.addEventListener("input", () => {
        clearTimeout(debounce);
        const ref = input.value.trim();

        if (ref.length === 0) {
            hideBox(infoBox);
            return;
        }

        if (ref.length < 4) {
            showBox(infoBox, "idle", "Continuez à saisir la référence…");
            return;
        }

        showBox(infoBox, "loading", "Recherche en cours…");
        debounce = setTimeout(() => fetchClient(ref, infoBox), 500);
    });

    input.addEventListener("blur", () => {
        if (input.value.trim() === "") hideBox(infoBox);
    });
}

async function fetchClient(reference, box) {
    try {
        const res = await fetch(
            `${window.location.origin}/springMVC/devis/reference/client`,
            {
                method:  "POST",
                headers: { "Content-Type": "application/x-www-form-urlencoded" },
                body:    "reference=" + encodeURIComponent(reference),
            }
        );

        if (!res.ok) throw new Error("Réponse serveur : " + res.status);

        const client = await res.json();

        if (!client || !client.id) {
            showBox(box, "error", "Aucune demande trouvée pour cette référence.");
            return;
        }

        const adresse = client.adresse ? escHtml(client.adresse) : "<em>Non renseignée</em>";
        showBox(box, "success", `
            <span>${escHtml(client.nom)} ${escHtml(client.prenom)}</span>
            <span class="client-info-sep">·</span>
            <span class="client-info-addr">${adresse}</span>
        `);

    } catch (err) {
        console.error("[fetchClient]", err);
        showBox(box, "error", "Erreur de connexion au serveur.");
    }
}

/* ── Helpers affichage box ───────────────────────────────── */
function showBox(box, state, html) {
    box.className = "client-info-box " + state;
    box.innerHTML = html;
    box.style.display = "flex";
}
function hideBox(box) {
    box.style.display = "none";
    box.className = "client-info-box";
    box.innerHTML = "";
}

/* ── Lignes de devis ─────────────────────────────────────── */
function addRow() {
    const tbody = document.getElementById("tbody");
    if (!tbody) return;

    const i  = rowIndex++;
    const tr = document.createElement("tr");
    tr.id    = "row-" + i;
    tr.dataset.index = i;

    tr.innerHTML = `
        <td>
            <input type="text"
                   name="devisDetails[${i}].libelle"
                   placeholder="Description du poste"
                   required>
        </td>
        <td>
            <input type="number"
                   step="0.01" min="0"
                   class="qty"
                   name="devisDetails[${i}].quantite"
                   placeholder="0"
                   required>
        </td>
        <td>
            <input type="number"
                   step="0.01" min="0"
                   class="prix"
                   name="devisDetails[${i}].prix_unitaire"
                   placeholder="0"
                   required>
        </td>
        <td class="montant-cell" data-raw="0">—</td>
        <td>
            <button type="button"
                    class="btn-row-delete"
                    aria-label="Supprimer cette ligne"
                    onclick="removeRow(${i})">
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none"
                     stroke="currentColor" stroke-width="2.5" aria-hidden="true">
                    <line x1="18" y1="6" x2="6" y2="18"/>
                    <line x1="6"  y1="6" x2="18" y2="18"/>
                </svg>
            </button>
        </td>
    `;

    tbody.appendChild(tr);
    bindRowEvents(tr);

    /* Focus libellé de la nouvelle ligne */
    tr.querySelector("input[type=text]").focus();
}

function removeRow(i) {
    const row = document.getElementById("row-" + i);
    if (!row) return;

    /* Micro-animation de sortie */
    row.style.transition = "opacity .15s, transform .15s";
    row.style.opacity    = "0";
    row.style.transform  = "translateX(8px)";
    setTimeout(() => { row.remove(); recalcTotal(); }, 150);
}

function bindRowEvents(tr) {
    tr.querySelector(".qty").addEventListener("input",  () => recalcRow(tr));
    tr.querySelector(".prix").addEventListener("input", () => recalcRow(tr));
}

function recalcRow(tr) {
    const qty  = parseFloat(tr.querySelector(".qty").value)  || 0;
    const prix = parseFloat(tr.querySelector(".prix").value) || 0;
    const montant = qty * prix;

    const cell = tr.querySelector(".montant-cell");
    cell.dataset.raw = montant;
    cell.textContent = montant > 0
        ? fmtAr(montant)
        : "—";

    recalcTotal();
}

function recalcTotal() {
    let total = 0;
    document.querySelectorAll(".montant-cell").forEach(cell => {
        total += parseFloat(cell.dataset.raw) || 0;
    });
    const el = document.getElementById("grandTotal");
    if (el) el.textContent = fmtAr(total);
}

/* ── Formatage ───────────────────────────────────────────── */
function fmtAr(n) {
    return n.toLocaleString("fr-FR", { minimumFractionDigits: 2, maximumFractionDigits: 2 }) + " Ar";
}
function escHtml(str) {
    return String(str)
        .replace(/&/g, "&amp;")
        .replace(/</g, "&lt;")
        .replace(/>/g, "&gt;")
        .replace(/"/g, "&quot;");
}
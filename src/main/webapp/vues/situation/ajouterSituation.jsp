<%@page contentType="text/html" pageEncoding="UTF-8"%>
<jsp:include page="/vues/commun.jsp" />
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group"><h1><i class="las la-fire"></i> Ajouter une situation</h1></div>
            <a href="${pageContext.request.contextPath}/ServletSituation/lister" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
        </div>
    </div>
    <div class="page-content">
        <div class="form-card" style="max-width:600px;">
            <form method="post" action="${pageContext.request.contextPath}/ServletSituation/ajouter">
                <div class="form-grid">
                    <div class="form-group full">
                        <label><i class="las la-tag"></i> Libellé *</label>
                        <input type="text" name="libelle" required placeholder="ex: Feu de voiture, Accident de la route...">
                    </div>
                    <div class="form-group full">
                        <label><i class="las la-comment-alt"></i> Description</label>
                        <textarea name="description" rows="3" placeholder="Description de la situation..." style="width:100%;padding:10px;border:1px solid var(--border);border-radius:var(--radius-sm);font-family:inherit;font-size:14px;resize:vertical;"></textarea>
                    </div>
                </div>
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/ServletSituation/lister" class="btn btn-secondary">Annuler</a>
                    <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Enregistrer</button>
                </div>
            </form>
        </div>
    </div>
</main>
</body></html>

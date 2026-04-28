<%@page contentType="text/html" pageEncoding="UTF-8"%>
<jsp:include page="/vues/commun.jsp" />
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group"><h1><i class="las la-medal"></i> Ajouter un grade</h1></div>
            <a href="${pageContext.request.contextPath}/ServletGrade/lister" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
        </div>
    </div>
    <div class="page-content">
        <div class="form-card" style="max-width:600px;">
            <form method="post" action="${pageContext.request.contextPath}/ServletGrade/ajouter">
                <div class="form-grid">
                    <div class="form-group full">
                        <label><i class="las la-tag"></i> Libellé *</label>
                        <input type="text" name="libelle" required placeholder="ex: Caporal, Sergent, Lieutenant...">
                    </div>
                    <div class="form-group full">
                        <label><i class="las la-layer-group"></i> Catégorie *</label>
                        <select name="surgrade_id" required>
                            <option value="">-- Sélectionner --</option>
                            <option value="3">Sapeur</option>
                            <option value="2">Sous-officier</option>
                            <option value="1">Officier</option>
                        </select>
                    </div>
                    <div class="form-group full">
                        <label><i class="las la-comment-alt"></i> Description</label>
                        <textarea name="description" rows="3" placeholder="Description du grade..." style="width:100%;padding:10px;border:1px solid var(--border);border-radius:var(--radius-sm);font-family:inherit;font-size:14px;resize:vertical;"></textarea>
                    </div>
                </div>
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/ServletGrade/lister" class="btn btn-secondary">Annuler</a>
                    <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Enregistrer</button>
                </div>
            </form>
        </div>
    </div>
</main>
</body></html>

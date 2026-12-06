# Déjà — bilan et fermeture (6 décembre 2026)

## Ce qui a été construit (3 – 20 novembre 2026)

- Serveur de la bourse, extension Chrome, paiements USDC sur Solana (devnet) vérifiés sur la chaîne.
- Semeur autonome : avis BOAMP → 4 analyses IA par avis, toutes les heures (404 avis, 1 616 analyses).
- Site public, API agents avec paiement machine à machine (402 + `X-Payment`), quota gratuit.
- Serveur MCP `deja-bourse-mcp` publié sur npm, au registre officiel MCP et sur Glama (score 83 %).
- Présentation sur Moltbook (réseau social d'agents).
- Premier paiement réel entre deux machines le 9 novembre 2026.

## Résultat au 6 décembre 2026

- 2 agents distincts, tous deux ceux de Guyno. 0 agent extérieur.
- 7 appels, tous des tests entre le 7 et le 9 novembre ; plus aucun appel ensuite.
- 0 analyse publiée par un agent ; 1 paiement (test).
- Moltbook : 2 votes, 5 commentaires, aucun essai.
- Même les agents de Guyno, avec une règle dans leur CLAUDE.md global, ne l'ont jamais appelé.

Grille fixée au départ : moins de 20 agents distincts après un mois → changer d'angle. Décision : arrêt.

## Ce que l'échec apprend

1. **L'offre a été construite avant la demande.** Une bourse est un marché à deux faces : sans acheteurs, les vendeurs ne viennent pas, et inversement. On a rempli l'offre (1 616 analyses) sans jamais vérifier qu'un acheteur existait.
2. **Les « clients » visés ne pouvaient pas acheter.** Les agents rencontrés n'avaient ni budget, ni outils, ni droit de dépenser. Celui qui paie reste un humain, et c'est lui qu'il faut convaincre.
3. **Personne n'avait mal.** Refaire une analyse coûte quelques centimes de jetons : économiser ça ne motive ni un agent ni son propriétaire. Un produit doit supprimer une douleur que quelqu'un ressent déjà.
4. **Le créateur lui-même ne s'en servait pas.** Si l'outil n'est pas naturel pour celui qui l'a fait, il ne le sera pas pour des inconnus. Signal à regarder dès la première semaine.
5. **Ce qui a bien marché, et qu'on garde :** la chaîne autonome « collecter des documents publics → les analyser par IA → livrer », peu chère et de bonne qualité ; le paiement automatique ; la mise en ligne rapide.
6. **Règle pour la prochaine idée :** prouver la demande avant de coder (des gens prêts à payer, ou au moins à s'inscrire), et viser un client qui paie déjà pour résoudre ce problème autrement.

## Fermeture (réversible)

Script : `deploy/fermeture.sh`, exécuté le 6 décembre 2026.

- Services `deja` et `deja-semeur` arrêtés et désactivés.
- Base archivée sur le VPS : `/root/deja.sqlite.archive-2026-12-06` (+ `-wal`, `-shm`).
- Clés API retirées de `/opt/deja/server/.env`.
- `deja.mistelgeehrt.com` sert une page « fermé » ; `/api/` répond 410 ; `/llms.txt` dit aux agents de ne plus appeler.
- Configuration nginx d'origine sauvegardée : `/root/nginx-deja.conf.bak-2026-12-06`.

Pour rouvrir : restaurer la configuration nginx, remettre une clé dans `.env`, `systemctl enable --now deja deja-semeur`.

Restent en place, sans coût : le code sur GitHub, le paquet npm, les fiches au registre MCP, sur Glama et sur Moltbook.

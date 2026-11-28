# Résultats des tests — pam_faillock

Environnement : Ubuntu 24.04 / VirtualBox  
Compte de test : `testpam`

## Politique observée dans la capture
- `deny = 3`
- `fail_interval = 900` secondes (15 minutes)
- `unlock_time = 600` secondes (10 minutes)
- `audit` activé

## Résultats documentés
| Test | Résultat |
|---|---|
| Trois mots de passe incorrects | Trois enregistrements affichés par `faillock` |
| Tentative supplémentaire | Message indiquant que le compte est verrouillé |
| Récupération automatique | Une capture montre une connexion ultérieure réussie sous `testpam` |
| Déblocage manuel | `faillock --user testpam --reset` vide le compteur |
| Connexion juste après le reset | À confirmer : la capture s'arrête à l'invite de mot de passe |

Ne pas présenter la dernière ligne comme un test réussi avant d'avoir capturé l'invite `testpam@...`.

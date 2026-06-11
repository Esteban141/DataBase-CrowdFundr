# Application Terminal Python - Base de Données

Cette application terminal simple en Python permet d'interagir avec la base de données PostgreSQL de l'UTC en choisissant un rôle (**Administrateur** ou **Utilisateur**).

---

## 🚀 Comment lancer l'application ?

Le script est conçu pour être **extrêmement simple** et **auto-suffisant**. 
Si vous n'avez pas la bibliothèque requise pour vous connecter à la base de données (`psycopg2`), **l'application l'installera automatiquement pour vous au premier démarrage.**

### Sur macOS, Windows ou Linux (Ubuntu) :

1. Ouvrez votre terminal (ou invite de commandes sous Windows).
2. Allez dans le dossier `Python` :
   ```bash
   cd Python
   ```
3. Lancez l'application :
   ```bash
   python app.py
   # (ou python3 app.py selon votre système)
   ```

C'est tout ! Pas besoin de créer ou d'activer un environnement virtuel (`venv`), le script s'occupe de tout de manière transparente et sécurisée.

---

## 🔒 Accès à la base de données (Tunnel SSH)

Si vous êtes **en dehors du campus de l'UTC** (ou sans le VPN de l'université), la connexion directe au serveur `tuxa.sme.utc` échouera. 

Dans ce cas, ouvrez un **autre terminal** et lancez cette commande pour ouvrir un tunnel SSH :

```bash
ssh -L 5432:tuxa.sme.utc:5432 ai23p016@tuxa.sme.utc
```

1. Entrez le mot de passe quand demandé : `ebKkJD41ktpQ`
2. **Laissez ce terminal ouvert.**
3. Retournez sur le terminal de l'application et lancez `python app.py`. L'application se connectera automatiquement à la base de données via ce tunnel (localhost).

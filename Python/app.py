import sys
import psycopg2

# Configuration par défaut
DEFAULT_DB_CONFIG = {
    "host": "tuxa.sme.utc",
    "port": "5432",
    "database": "dbai23p016",
    "user": "ai23p016",
    "password": "ebKkJD41ktpQ"
}

def print_banner():
    print("""
=============================================================
                                    PLATFORME COLLABORATIVE
=============================================================
    """)

def print_table(headers, rows):
    """Affiche les résultats d'une requête sous forme de tableau propre."""
    if not rows:
        print("\nAucun résultat trouvé.\n")
        return
    
    # Conversion de toutes les cellules en str
    str_rows = [[str(cell) if cell is not None else "NULL" for cell in row] for row in rows]
    
    # Calcul de la largeur de chaque colonne
    widths = [max(len(h), max(len(row[i]) for row in str_rows)) for i, h in enumerate(headers)]
    
    # Lignes de séparation et en-tête
    border = "+" + "+".join("-" * (w + 2) for w in widths) + "+"
    print(f"\n{border}")
    print("| " + " | ".join(h.ljust(widths[i]) for i, h in enumerate(headers)) + " |")
    print(border)
    
    # Contenu
    for row in str_rows:
        print("| " + " | ".join(row[i].ljust(widths[i]) for i in range(len(row))) + " |")
    print(f"{border}\n")

def test_connection(config):
    """Teste la connexion avec la configuration fournie."""
    try:
        return psycopg2.connect(
            host=config["host"],
            port=config["port"],
            database=config["database"],
            user=config["user"],
            password=config["password"],
            connect_timeout=3
        )
    except psycopg2.OperationalError:
        return None

def get_connection():
    """Gère la connexion initiale avec fallback."""
    config = DEFAULT_DB_CONFIG.copy()
    
    print(f"Connexion au serveur de base de données...")
    print(f"Tentative de connexion directe à {config['host']}:{config['port']}...")
    
    conn = test_connection(config)
    if conn:
        print(f"Connexion réussie à {config['host']} !")
        return conn
        
    print(f"Échec de la connexion directe à {config['host']}.")
    
    config["host"] = "localhost"
    conn = test_connection(config)
    if conn:
        print("Connexion réussie via le tunnel SSH (localhost) !")
        return conn
        
    print("Échec de la connexion via localhost.")
    return None

def execute_query(conn, sql, params=None):
    """Exécute une requête SQL et retourne les en-têtes et les lignes."""
    try:
        with conn.cursor() as cur:
            cur.execute(sql, params)
            if cur.description:
                headers = [desc[0] for desc in cur.description]
                rows = cur.fetchall()
                return headers, rows
            else:
                conn.commit()
                return ["Statut"], [["Requête exécutée avec succès sans retour de données."]]
    except Exception as e:
        conn.rollback()
        return ["Erreur SQL"], [[str(e)]]

def menu_admin(conn):
    tables = [
        "Utilisateur", "Membre", "Incubateur", "Projet", "Projet_Tech", 
        "Projet_Art", "Projet_Social", "ONG", "Soutient", "Collaboration", 
        "Contribution", "Avis", "Expediteur", "Contrepartie", 
        "Contrepartie_numerique", "Contrepartie_physique"
    ]
    
    while True:
        print("\n--- MENU ADMINISTRATEUR ---")
        print("1. Afficher le contenu d'une table (SELECT * FROM ...)")
        print("2. Q1 : Projets artistiques de Carlos Gomez et Jan Novak ayant dépassé leur objectif")
        print("3. Q2 : Moyenne des notes (Projets Sociaux de 'Digital Resilience Fund' avec contributions > 50€)")
        print("4. Q3 : Réclamations physiques via 'Logistique Défense Express' par projet")
        print("5. Exécuter une requête SQL personnalisée libre")
        print("6. Retour au menu principal")
        
        choix = input("\nOption Admin > ").strip()
        
        if choix == "1":
            print("\nChoisissez une table :")
            for idx, table in enumerate(tables, 1):
                print(f"{idx:2d}. {table}")
            
            t_choix = input("\nTable (nom ou numéro) > ").strip()
            table_name = None
            if t_choix.isdigit():
                num = int(t_choix)
                if 1 <= num <= len(tables):
                    table_name = tables[num - 1]
            elif t_choix in tables:
                table_name = t_choix
                
            if table_name:
                print(f"\nExécution de: SELECT * FROM {table_name};")
                headers, rows = execute_query(conn, f"SELECT * FROM {table_name};")
                print_table(headers, rows)
            else:
                print("Table invalide.")
                
        elif choix == "2":
            sql = """
            SELECT p.id_projet, p.titre, p.objectifFinancier, SUM(c.montant) AS total_recolte
            FROM Projet p
            JOIN Projet_Art pa ON p.id_projet = pa.id_projet
            JOIN Contribution c ON p.id_projet = c.id_projet
            WHERE p.id_projet IN (
                SELECT col.id_projet FROM Collaboration col 
                JOIN Membre m ON col.id_personne = m.id_personne WHERE m.nom = 'Gomez' AND m.prenom = 'Carlos'
            ) AND p.id_projet IN (
                SELECT col.id_projet FROM Collaboration col 
                JOIN Membre m ON col.id_personne = m.id_personne WHERE m.nom = 'Novak' AND m.prenom = 'Jan'
            )
            GROUP BY p.id_projet, p.titre, p.objectifFinancier
            HAVING SUM(c.montant) > p.objectifFinancier;
            """
            print("\nExécution de Q1 (Projets artistiques Gomez & Novak + Objectif dépassé) :")
            headers, rows = execute_query(conn, sql)
            print_table(headers, rows)
            
        elif choix == "3":
            sql = """
            SELECT p.id_projet, p.titre, ROUND(AVG(a.note)::numeric, 2) AS moyenne_notes
            FROM Projet p
            JOIN Projet_Social ps ON p.id_projet = ps.id_projet
            JOIN Soutient s ON p.id_projet = s.id_projet
            JOIN ONG o ON s.numEnregistrement = o.numEnregistrement
            JOIN Avis a ON p.id_projet = a.id_projet
            WHERE o.nom = 'Digital Resilience Fund'
              AND EXISTS (
                  SELECT 1 FROM Contribution con
                  WHERE con.id_projet = p.id_projet AND con.id_personne = a.id_personne AND con.montant > 50.00
              )
            GROUP BY p.id_projet, p.titre;
            """
            print("\nExécution de Q2 (Projets Sociaux de Digital Resilience Fund + contributions > 50€) :")
            headers, rows = execute_query(conn, sql)
            print_table(headers, rows)
            
        elif choix == "4":
            sql = """
            SELECT p.id_projet, p.titre, i.nom AS nom_incubateur, COUNT(DISTINCT con.id_personne) AS nb_utilisateurs_transporteur
            FROM Projet p
            JOIN Incubateur i ON p.id_incubateur = i.id_incubateur
            JOIN Contribution con ON p.id_projet = con.id_projet
            JOIN Contrepartie c ON con.id_contribution = c.id_contribution
            JOIN Contrepartie_physique cp ON c.id_contrepartie = cp.id_contrepartie
            JOIN Expediteur e ON cp.id_expediteur = e.id_expediteur
            WHERE e.nom = 'Logistique Défense Express'
            GROUP BY p.id_projet, p.titre, i.nom
            ORDER BY nb_utilisateurs_transporteur DESC;
            """
            print("\nExécution de Q3 (Contreparties via Logistique Défense Express) :")
            headers, rows = execute_query(conn, sql)
            print_table(headers, rows)
            
        elif choix == "5":
            print("\nEntrez votre requête SQL libre (terminez avec ';' ou Entrée vide pour exécuter) :")
            query_lines = []
            while True:
                line = input("> ")
                query_lines.append(line)
                if not line or line.strip().endswith(";"):
                    break
            sql_custom = " ".join(query_lines).strip()
            if sql_custom:
                headers, rows = execute_query(conn, sql_custom)
                print_table(headers, rows)
                
        elif choix == "6":
            break
        else:
            print("Choix invalide. Veuillez saisir un nombre entre 1 et 6.")

def menu_utilisateur(conn):
    user_id_str = input("\nEntrez votre ID utilisateur [101] : ").strip()
    user_id = int(user_id_str) if user_id_str.isdigit() else 101
            
    headers, rows = execute_query(conn, "SELECT nom, pseudo FROM Utilisateur WHERE id_personne = %s;", (user_id,))
    if not rows:
        print(f"\nL'utilisateur {user_id} n'a pas été trouvé.")
        username = f"Utilisateur {user_id}"
    else:
        username = f"{rows[0][0]} ({rows[0][1]})"
        print(f"\nBonjour {username} (ID: {user_id}) !")
        
    while True:
        print(f"\n--- MENU UTILISATEUR ({username}) ---")
        print("1. Afficher mes contributions")
        print("2. Afficher mes contreparties obtenues")
        print("3. Afficher mes avis laissés")
        print("4. Afficher mes projets soutenus")
        print("5. Afficher mon résumé global")
        print("6. Retour au menu principal")
        
        choix = input("\nOption Utilisateur > ").strip()
        
        if choix == "1":
            headers, rows = execute_query(conn, "SELECT * FROM Contribution WHERE id_personne = %s;", (user_id,))
            print_table(headers, rows)
        elif choix == "2":
            sql = """
            SELECT c.id_contrepartie, con.id_projet, con.montant, con.date_heure
            FROM Contrepartie c
            JOIN Contribution con ON c.id_contribution = con.id_contribution
            WHERE con.id_personne = %s;
            """
            headers, rows = execute_query(conn, sql, (user_id,))
            print_table(headers, rows)
        elif choix == "3":
            headers, rows = execute_query(conn, "SELECT * FROM Avis WHERE id_personne = %s;", (user_id,))
            print_table(headers, rows)
        elif choix == "4":
            sql = """
            SELECT DISTINCT p.* FROM Projet p
            JOIN Contribution con ON p.id_projet = con.id_projet
            WHERE con.id_personne = %s;
            """
            headers, rows = execute_query(conn, sql, (user_id,))
            print_table(headers, rows)
        elif choix == "5":
            sql = """
            SELECT p.id_projet, p.titre AS titre_projet, con.id_contribution, con.montant, con.date_heure, c.id_contrepartie, a.note, a.commentaire
            FROM Contribution con
            JOIN Projet p ON con.id_projet = p.id_projet
            LEFT JOIN Contrepartie c ON con.id_contribution = c.id_contribution
            LEFT JOIN Avis a ON (con.id_projet = a.id_projet AND con.id_personne = a.id_personne)
            WHERE con.id_personne = %s;
            """
            headers, rows = execute_query(conn, sql, (user_id,))
            print_table(headers, rows)
        elif choix == "6":
            break
        else:
            print("Choix invalide. Saisissez un nombre entre 1 et 6.")

def main():
    print_banner()
    conn = get_connection()
    if not conn:
        return
    
    try:
        while True:
            print("\nVeuillez choisir votre rôle :")
            print("1. Administrateur")
            print("2. Utilisateur")
            print("3. Quitter")
            
            choix = input("\nRôle > ").strip()
            
            if choix == "1":
                menu_admin(conn)
            elif choix == "2":
                menu_utilisateur(conn)
            elif choix == "3":
                print("\nAu revoir !")
                break
            else:
                print("Choix invalide. Veuillez saisir 1, 2 ou 3.")
    finally:
        conn.close()
        print("Connexion à la base de données fermée.")

if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        print("\nInterruption détectée. Fermeture.")
        sys.exit(0)
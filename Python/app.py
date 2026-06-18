import sys
import os
import psycopg2

# Configurations des deux bases de données
CONFIG_ORIGINAL = {
    "name": "Base Originale",
    "is_normalized": False,
    "host": "tuxa.sme.utc",
    "port": "5432",
    "database": "dbai23p016",
    "user": "ai23p016",
    "password": "ebKkJD41ktpQ"
}


CONFIG_NORMALIZED = {
    "name": "Base Normalisée",
    "is_normalized": True,
    "host": "tuxa.sme.utc",
    "port": "5432",
    "database": "dbai23p017",
    "user": "ai23p017",
    "password": "2lPsNqyEex8Q"
}

def print_banner():
    print("""
app.py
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
    except psycopg2.OperationalError as e:
        print(f"  [Détail Erreur] {str(e).strip()}")
        return None

def get_connection(config):
    """Gère la connexion initiale avec fallback."""
    print(f"\nConnexion à {config['name']}...")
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

def menu_admin(conn, config):
    is_normalized = config["is_normalized"]
    
    if is_normalized:
        tables = [
            "Personne", "Utilisateur", "Membre", "Incubateur", "Projet", "Projet_Tech", 
            "Projet_Art", "Projet_Social", "ONG", "Soutient", "Collaboration", 
            "Contribution", "Avis", "Expediteur", "Contrepartie", 
            "Contrepartie_numerique", "Contrepartie_physique"
        ]
    else:
        tables = [
            "Utilisateur", "Membre", "Incubateur", "Projet", "Projet_Tech", 
            "Projet_Art", "Projet_Social", "ONG", "Soutient", "Collaboration", 
            "Contribution", "Avis", "Expediteur", "Contrepartie", 
            "Contrepartie_numerique", "Contrepartie_physique"
        ]
    
    while True:
        print(f"\n--- MENU ADMINISTRATEUR ({config['name']}) ---")
        print("1. Afficher le contenu d'une table (SELECT * FROM ...)")
        print("2. Q1 : Projets artistiques de Carlos Gomez et Jan Novak ayant dépassé leur objectif")
        print("3. Q2 : Moyenne des notes (Projets Sociaux de 'Digital Resilience Fund' avec contributions > 50€)")
        print("4. Q3 : Nombre de réclamations physiques via 'Logistique Défense Express' par projet")
        print("5. UPDATE - Modifier une donnée dans une table")
        print("6. DELETE - Supprimer une donnée dans une table")
        print("7. INSERT - Ajouter une donnée dans une table")
        print("8. Exécuter une requête SQL personnalisée libre")
        print("9. [DANGER] Réinitialiser la Base de Données (RESET)")
        print("10. Retour au choix du rôle")
        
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
            print("\nRecherche de projets artistiques ayant dépassé leur objectif avec deux collaborateurs spécifiques.")
            print("\n--- Liste des Collaborateurs ---")
            if is_normalized:
                h_c, r_c = execute_query(conn, "SELECT DISTINCT nom, prenom FROM Personne ORDER BY nom;")
            else:
                h_c, r_c = execute_query(conn, "SELECT DISTINCT nom, prenom FROM Membre ORDER BY nom;")
                
            for idx, row in enumerate(r_c, 1):
                print(f"{idx:2d}. {row[0]} {row[1]}")
                
            idx1 = input("\nNuméro du collaborateur 1 [1] : ").strip() or "1"
            idx2 = input("Numéro du collaborateur 2 [2] : ").strip() or "2"
            
            n1, p1 = r_c[int(idx1) - 1] if idx1.isdigit() and 1 <= int(idx1) <= len(r_c) else ("Gomez", "Carlos")
            n2, p2 = r_c[int(idx2) - 1] if idx2.isdigit() and 1 <= int(idx2) <= len(r_c) else ("Novak", "Jan")
            
            if is_normalized:
                sql = """
                SELECT p.id_projet, p.titre, p.objectifFinancier, SUM(c.montant) AS total_recolte
                FROM Projet p
                JOIN Projet_Art pa ON p.id_projet = pa.id_projet
                JOIN Contribution c ON p.id_projet = c.id_projet
                JOIN Collaboration col1 ON p.id_projet = col1.id_projet
                JOIN Personne pers1 ON col1.id_personne = pers1.id_personne AND pers1.nom = %s AND pers1.prenom = %s
                JOIN Collaboration col2 ON p.id_projet = col2.id_projet
                JOIN Personne pers2 ON col2.id_personne = pers2.id_personne AND pers2.nom = %s AND pers2.prenom = %s
                GROUP BY p.id_projet, p.titre, p.objectifFinancier
                HAVING SUM(c.montant) > p.objectifFinancier;
                """
            else:
                sql = """
                SELECT p.id_projet, p.titre, p.objectifFinancier, SUM(c.montant) AS total_recolte
                FROM Projet p
                JOIN Projet_Art pa ON p.id_projet = pa.id_projet
                JOIN Contribution c ON p.id_projet = c.id_projet
                WHERE p.id_projet IN (
                    SELECT col.id_projet FROM Collaboration col 
                    JOIN Membre m ON col.id_personne = m.id_personne WHERE m.nom = %s AND m.prenom = %s
                ) AND p.id_projet IN (
                    SELECT col.id_projet FROM Collaboration col 
                    JOIN Membre m ON col.id_personne = m.id_personne WHERE m.nom = %s AND m.prenom = %s
                )
                GROUP BY p.id_projet, p.titre, p.objectifFinancier
                HAVING SUM(c.montant) > p.objectifFinancier;
                """
            print("\nExécution de Q1...")
            headers, rows = execute_query(conn, sql, (n1, p1, n2, p2))
            print_table(headers, rows)
            
        elif choix == "3":
            print("\nRecherche de projets sociaux avec des ONG et contributions minimales spécifiques.")
            print("\n--- Liste des ONG ---")
            h_o, r_o = execute_query(conn, "SELECT numEnregistrement, nom FROM ONG ORDER BY nom;")
            
            for idx, row in enumerate(r_o, 1):
                print(f"{idx:2d}. {row[1]}")
                
            ong_idx = input("\nNuméro de l'ONG [1] : ").strip() or "1"
            if ong_idx.isdigit() and 1 <= int(ong_idx) <= len(r_o):
                ong = r_o[int(ong_idx) - 1][1]
            else:
                ong = r_o[0][1] if r_o else "Digital Resilience Fund"
                
            montant = input("Montant minimum de contribution [50.00] : ").strip() or "50.00"
            try:
                montant_float = float(montant)
            except ValueError:
                montant_float = 50.00
                
            if is_normalized:
                sql = """
                SELECT p.id_projet, p.titre, ROUND(AVG(a.note)::numeric, 2) AS moyenne_notes
                FROM Projet p
                JOIN Projet_Social ps ON p.id_projet = ps.id_projet
                JOIN Soutient s ON p.id_projet = s.id_projet
                JOIN ONG o ON s.numEnregistrement = o.numEnregistrement
                JOIN Avis a ON p.id_projet = a.id_projet
                JOIN Contribution con ON a.id_projet = con.id_projet AND a.id_personne = con.id_personne
                WHERE o.nom = %s AND con.montant > %s
                GROUP BY p.id_projet, p.titre;
                """
            else:
                sql = """
                SELECT p.id_projet, p.titre, ROUND(AVG(a.note)::numeric, 2) AS moyenne_notes
                FROM Projet p
                JOIN Projet_Social ps ON p.id_projet = ps.id_projet
                JOIN Soutient s ON p.id_projet = s.id_projet
                JOIN ONG o ON s.numEnregistrement = o.numEnregistrement
                JOIN Avis a ON p.id_projet = a.id_projet
                WHERE o.nom = %s
                  AND EXISTS (
                      SELECT 1 FROM Contribution con
                      WHERE con.id_projet = p.id_projet AND con.id_personne = a.id_personne AND con.montant > %s
                  )
                GROUP BY p.id_projet, p.titre;
                """
            print("\nExécution de Q2...")
            headers, rows = execute_query(conn, sql, (ong, montant_float))
            print_table(headers, rows)
            
        elif choix == "4":
            print("\nRecherche de projets par expéditeur de contrepartie physique.")
            print("\n--- Liste des Expéditeurs ---")
            h_e, r_e = execute_query(conn, "SELECT id_expediteur, nom FROM Expediteur ORDER BY nom;")
            
            for idx, row in enumerate(r_e, 1):
                print(f"{idx:2d}. {row[1]}")
                
            e_idx = input("\nNuméro de l'expéditeur [1] : ").strip() or "1"
            if e_idx.isdigit() and 1 <= int(e_idx) <= len(r_e):
                expediteur = r_e[int(e_idx) - 1][1]
            else:
                expediteur = r_e[0][1] if r_e else "Logistique Défense Express"
            
            sql = """
            SELECT p.id_projet, p.titre, i.nom AS nom_incubateur, COUNT(DISTINCT con.id_personne) AS nb_utilisateurs_transporteur
            FROM Projet p
            JOIN Incubateur i ON p.id_incubateur = i.id_incubateur
            JOIN Contribution con ON p.id_projet = con.id_projet
            JOIN Contrepartie c ON con.id_contribution = c.id_contribution
            JOIN Contrepartie_physique cp ON c.id_contrepartie = cp.id_contrepartie
            JOIN Expediteur e ON cp.id_expediteur = e.id_expediteur
            WHERE e.nom = %s
            GROUP BY p.id_projet, p.titre, i.nom
            ORDER BY nb_utilisateurs_transporteur DESC;
            """
            print("\nExécution de Q3...")
            headers, rows = execute_query(conn, sql, (expediteur,))
            print_table(headers, rows)

        elif choix == "5":
            print("\nChoisissez une table pour la mise à jour :")
            for idx, table in enumerate(tables, 1):
                print(f"{idx:2d}. {table}")
            
            t_choix = input("\nTable (nom ou numéro) > ").strip()
            table_name = None
            if t_choix.isdigit() and 1 <= int(t_choix) <= len(tables):
                table_name = tables[int(t_choix) - 1]
            elif t_choix in tables:
                table_name = t_choix
                
            if table_name:
                sql_pk = """
                SELECT kcu.column_name
                FROM information_schema.table_constraints tco
                JOIN information_schema.key_column_usage kcu 
                  ON kcu.constraint_name = tco.constraint_name
                  AND kcu.constraint_schema = tco.constraint_schema
                WHERE tco.constraint_type = 'PRIMARY KEY' AND LOWER(kcu.table_name) = LOWER(%s);
                """
                h_pk, r_pk = execute_query(conn, sql_pk, (table_name,))
                if not r_pk or h_pk[0] == "Erreur SQL":
                    print(f"Impossible de détecter la clé primaire pour {table_name}.")
                    continue
                    
                pks = [row[0] for row in r_pk]
                
                print(f"\n--- Identification de la ligne dans {table_name} ---")
                pk_values = []
                where_clauses = []
                for pk in pks:
                    val = input(f"Valeur de la clé primaire [{pk}] : ").strip()
                    pk_values.append(val)
                    where_clauses.append(f"{pk} = %s")
                    
                where_str = " AND ".join(where_clauses)
                sql_check = f"SELECT * FROM {table_name} WHERE {where_str};"
                h_row, r_row = execute_query(conn, sql_check, tuple(pk_values))
                
                if not r_row or h_row[0] == "Erreur SQL":
                    print(f"\nAucune ligne trouvée avec ces identifiants.")
                    continue
                    
                current_data = dict(zip(h_row, r_row[0]))
                
                print(f"\n--- Modification des champs de {table_name} ---")
                print("(Laissez vide pour conserver la valeur actuelle, tapez 'NULL' pour vider le champ)")
                update_clauses = []
                update_values = []
                
                for col in h_row:
                    if col in pks:
                        continue # On verrouille la modification de la clé primaire
                        
                    curr_val = current_data[col]
                    new_val = input(f"{col} [actuel: {curr_val}] > ").strip()
                    
                    if new_val != "":
                        if new_val.upper() == "NULL":
                            update_clauses.append(f"{col} = NULL")
                        else:
                            update_clauses.append(f"{col} = %s")
                            update_values.append(new_val)
                            
                if update_clauses:
                    sql_update = f"UPDATE {table_name} SET {', '.join(update_clauses)} WHERE {where_str};"
                    print(f"\nExécution de l'UPDATE...")
                    h_res, r_res = execute_query(conn, sql_update, tuple(update_values + pk_values))
                    print_table(h_res, r_res)
                else:
                    print("\nAucune modification saisie.")
            else:
                print("Table invalide.")

        elif choix == "6":
            print("\nChoisissez une table pour la suppression :")
            for idx, table in enumerate(tables, 1):
                print(f"{idx:2d}. {table}")
            
            t_choix = input("\nTable (nom ou numéro) > ").strip()
            table_name = None
            if t_choix.isdigit() and 1 <= int(t_choix) <= len(tables):
                table_name = tables[int(t_choix) - 1]
            elif t_choix in tables:
                table_name = t_choix
                
            if table_name:
                sql_pk = """
                SELECT kcu.column_name
                FROM information_schema.table_constraints tco
                JOIN information_schema.key_column_usage kcu 
                  ON kcu.constraint_name = tco.constraint_name
                  AND kcu.constraint_schema = tco.constraint_schema
                WHERE tco.constraint_type = 'PRIMARY KEY' AND LOWER(kcu.table_name) = LOWER(%s);
                """
                h_pk, r_pk = execute_query(conn, sql_pk, (table_name,))
                if not r_pk or h_pk[0] == "Erreur SQL":
                    print(f"Impossible de détecter la clé primaire pour {table_name}.")
                    continue
                    
                pks = [row[0] for row in r_pk]
                
                print(f"\n--- Suppression dans la table {table_name} ---")
                print(f"ATTENTION : Les données dépendantes seront supprimées en cascade !")
                
                pk_values = []
                where_clauses = []
                for pk in pks:
                    val = input(f"Valeur de la clé primaire [{pk}] à supprimer : ").strip()
                    pk_values.append(val)
                    where_clauses.append(f"{pk} = %s")
                    
                where_str = " AND ".join(where_clauses)
                
                confirm = input(f"\nÊtes-vous sûr de vouloir supprimer cette ligne ? (O/N) : ").strip().lower()
                if confirm in ['o', 'oui', 'y', 'yes']:
                    sql_delete = f"DELETE FROM {table_name} WHERE {where_str};"
                    print(f"\nExécution du DELETE...")
                    h_res, r_res = execute_query(conn, sql_delete, tuple(pk_values))
                    print_table(h_res, r_res)
                else:
                    print("Suppression annulée.")
            else:
                print("Table invalide.")
            
        elif choix == "7":
            print("\nChoisissez une table pour l'insertion :")
            for idx, table in enumerate(tables, 1):
                print(f"{idx:2d}. {table}")
            
            t_choix = input("\nTable (nom ou numéro) > ").strip()
            table_name = None
            if t_choix.isdigit() and 1 <= int(t_choix) <= len(tables):
                table_name = tables[int(t_choix) - 1]
            elif t_choix in tables:
                table_name = t_choix
                
            if table_name:
                h, r = execute_query(conn, f"SELECT * FROM {table_name} LIMIT 0;")
                if h and h[0] != "Erreur SQL":
                    print(f"\n--- Nouvelle insertion dans {table_name} ---")
                    print("(Appuyez sur Entrée pour laisser le champ vide, ce qui activera le SERIAL/NULL)")
                    
                    cols_to_insert = []
                    placeholders = []
                    values = []
                    
                    for col in h:
                        val = input(f"{col} > ").strip()
                        cols_to_insert.append(col)
                        if val == "":
                            placeholders.append("DEFAULT")
                        else:
                            placeholders.append("%s")
                            values.append(val)
                            
                    cols_str = ", ".join(cols_to_insert)
                    placeholders_str = ", ".join(placeholders)
                    sql = f"INSERT INTO {table_name} ({cols_str}) VALUES ({placeholders_str});"
                    
                    print(f"\nExécution de l'INSERT...")
                    h_res, r_res = execute_query(conn, sql, tuple(values))
                    print_table(h_res, r_res)
                else:
                    print("Impossible de récupérer la structure de la table.")
            else:
                print("Table invalide.")
                
        elif choix == "8":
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
                
        elif choix == "9":
            print("\n--- RÉINITIALISATION DE LA BASE DE DONNÉES ---")
            confirm = input("ATTENTION : Cette action va effacer toutes les données et recréer les tables. Confirmer ? (O/N) : ").strip().upper()
            if confirm in ['O', 'OUI', 'Y', 'YES']:
                base_dir = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
                folder = "Normalisation" if is_normalized else "SQL"
                
                if is_normalized:
                    file_tables_name = "1_tables.sql"
                else:
                    file_tables_name = "1_tables_v2_serial.sql"
                    
                file_tables = os.path.join(base_dir, folder, file_tables_name)
                file_data = os.path.join(base_dir, folder, "2_data.sql")
                
                try:
                    with open(file_tables, 'r', encoding='utf-8') as f:
                        sql_tables = f.read()
                    with open(file_data, 'r', encoding='utf-8') as f:
                        sql_data = f.read()
                        
                    cur = conn.cursor()
                    print(f"Exécution de {folder}/{file_tables_name}...")
                    cur.execute(sql_tables)
                    conn.commit()
                    print("Tables recréées avec succès.")
                    
                    print(f"Exécution de {folder}/2_data.sql...")
                    cur.execute(sql_data)
                    conn.commit()
                    print("Données insérées avec succès.")
                    cur.close()
                except Exception as e:
                    conn.rollback()
                    print(f"Erreur lors de la réinitialisation : {e}")
            else:
                print("Annulé.")
                
        elif choix == "10":
            break
        else:
            print("Choix invalide. Veuillez saisir un nombre entre 1 et 10.")

def menu_utilisateur(conn, config):
    is_normalized = config["is_normalized"]
    
    user_id_str = input("\nEntrez votre ID utilisateur [101] : ").strip()
    user_id = int(user_id_str) if user_id_str.isdigit() else 101
            
    if is_normalized:
        sql_check = "SELECT p.nom, u.pseudo FROM Utilisateur u JOIN Personne p ON u.id_personne = p.id_personne WHERE u.id_personne = %s;"
    else:
        sql_check = "SELECT nom, pseudo FROM Utilisateur WHERE id_personne = %s;"
        
    headers, rows = execute_query(conn, sql_check, (user_id,))
    if not rows or "Erreur" in headers[0]:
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
        print("6. Ajouter une Collaboration")
        print("7. Ajouter une Contribution")
        print("8. Ajouter un Avis")
        print("9. Retour au choix du rôle")
        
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
            if is_normalized:
                sql = """
                SELECT u.id_personne, pers.nom AS nom_utilisateur, pers.prenom AS prenom_utilisateur, u.pseudo, u.mail, pers.dateNaissance, p.id_projet, p.titre AS titre_projet, con.id_contribution, con.montant AS montant_contrib, con.date_heure AS date_contrib, c.id_contrepartie, cn.format AS format_numerique, cn.taille AS taille_numerique_mo, cp.poidsEstime AS poids_physique_kg, cp.fraisLivraison, e.nom AS nom_expediteur, a.note AS note_attribuee, a.date AS date_avis, a.commentaire AS commentaire_laisse
                FROM Utilisateur u
                JOIN Personne pers ON u.id_personne = pers.id_personne
                LEFT JOIN Contribution con ON u.id_personne = con.id_personne
                LEFT JOIN Projet p ON con.id_projet = p.id_projet
                LEFT JOIN Contrepartie c ON con.id_contribution = c.id_contribution
                LEFT JOIN Contrepartie_numerique cn ON c.id_contrepartie = cn.id_contrepartie
                LEFT JOIN Contrepartie_physique cp ON c.id_contrepartie = cp.id_contrepartie
                LEFT JOIN Expediteur e ON cp.id_expediteur = e.id_expediteur
                LEFT JOIN Avis a ON u.id_personne = a.id_personne AND p.id_projet = a.id_projet
                WHERE u.id_personne = %s;
                """
            else:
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
            print("\n--- Ajouter une Collaboration ---")
            h_p, r_p = execute_query(conn, "SELECT id_projet, titre, dateLancement FROM Projet ORDER BY id_projet;")
            
            for idx, row in enumerate(r_p, 1):
                print(f"{idx:2d}. [Projet {row[0]}] {row[1]}")
                
            p_idx = input("\nNuméro du projet (dans la liste ci-dessus) : ").strip()
            if p_idx.isdigit() and 1 <= int(p_idx) <= len(r_p):
                projet_id = r_p[int(p_idx) - 1][0]
            else:
                print("Choix invalide.")
                continue
            
            role = input("Votre rôle dans l'équipe : ").strip()
            
            sql = "INSERT INTO Collaboration (id_personne, id_projet, role) VALUES (%s, %s, %s);"
            print("\nExécution...")
            h, r = execute_query(conn, sql, (user_id, projet_id, role))
            print_table(h, r)
            
        elif choix == "7":
            print("\n--- Ajouter une Contribution ---")
            h_p, r_p = execute_query(conn, "SELECT id_projet, titre, objectifFinancier FROM Projet ORDER BY id_projet;")
            
            for idx, row in enumerate(r_p, 1):
                print(f"{idx:2d}. [Projet {row[0]}] {row[1]}")
                
            p_idx = input("\nNuméro du projet (dans la liste ci-dessus) : ").strip()
            if p_idx.isdigit() and 1 <= int(p_idx) <= len(r_p):
                projet_id = r_p[int(p_idx) - 1][0]
            else:
                print("Choix invalide.")
                continue
            
            montant = input("Montant de la contribution : ").strip()
            
            # id_contribution est un SERIAL, on l'omet pour le laisser s'incrémenter
            sql = "INSERT INTO Contribution (id_personne, id_projet, montant, date_heure) VALUES (%s, %s, %s, CURRENT_TIMESTAMP);"
            print("\nExécution...")
            h, r = execute_query(conn, sql, (user_id, projet_id, montant))
            print_table(h, r)
            
        elif choix == "8":
            print("\n--- Ajouter un Avis ---")
            
            # Afficher uniquement les projets auxquels l'utilisateur a participé
            sql_participated = """
            SELECT DISTINCT p.id_projet, p.titre 
            FROM Projet p
            WHERE p.id_projet IN (SELECT id_projet FROM Contribution WHERE id_personne = %s)
               OR p.id_projet IN (SELECT id_projet FROM Collaboration WHERE id_personne = %s)
            ORDER BY p.id_projet;
            """
            h_chk, r_chk = execute_query(conn, sql_participated, (user_id, user_id))
            
            if not r_chk or (h_chk and "Erreur" in str(h_chk[0])):
                print("\n[Refusé] Vous n'avez participé à aucun projet (aucune Contribution ni Collaboration trouvée).")
                print("Vous ne pouvez donc pas laisser d'avis.")
                continue
                
            print("\nProjets auxquels vous avez participé (éligibles pour un avis) :")
            for idx, row in enumerate(r_chk, 1):
                print(f"{idx:2d}. [Projet {row[0]}] {row[1]}")
            
            p_idx = input("\nNuméro du projet évalué (dans la liste) : ").strip()
            if p_idx.isdigit() and 1 <= int(p_idx) <= len(r_chk):
                projet_id = r_chk[int(p_idx) - 1][0]
            else:
                print("Choix invalide.")
                continue
                
            note = input("Note (1 à 5) : ").strip()
            commentaire = input("Commentaire : ").strip()
            
            sql = "INSERT INTO Avis (id_personne, id_projet, note, date, commentaire) VALUES (%s, %s, %s, CURRENT_DATE, %s);"
            print("\nExécution...")
            h, r = execute_query(conn, sql, (user_id, projet_id, note, commentaire))
            print_table(h, r)
                
        elif choix == "9":
            break
        else:
            print("Choix invalide. Saisissez un nombre entre 1 et 9.")

def main():
    print_banner()
    
    while True:
        print("\nVeuillez choisir la base de données cible :")
        print("1. Base Originale")
        print("2. Base Normalisée")
        print("3. Quitter")
        
        db_choix = input("\nOption BD > ").strip()
        
        if db_choix == "1":
            config = CONFIG_ORIGINAL.copy()
        elif db_choix == "2":
            config = CONFIG_NORMALIZED.copy()
        elif db_choix == "3":
            print("\nAu revoir !")
            sys.exit(0)
        else:
            print("Choix invalide.")
            continue
            
        conn = get_connection(config)
        if not conn:
            continue
        
        try:
            while True:
                print(f"\n--- RÔLE POUR {config['name'].upper()} ---")
                print("1. Administrateur")
                print("2. Utilisateur")
                print("3. Changer de Base de Données")
                
                choix = input("\nRôle > ").strip()
                
                if choix == "1":
                    menu_admin(conn, config)
                elif choix == "2":
                    menu_utilisateur(conn, config)
                elif choix == "3":
                    break
                else:
                    print("Choix invalide. Veuillez saisir 1, 2 ou 3.")
        finally:
            conn.close()
            print("\nConnexion à la base de données fermée.")

if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        print("\nInterruption détectée. Fermeture.")
        sys.exit(0)

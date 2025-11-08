# Manejo de Excel y búsqueda NLP de los Post
import pandas as pd
from modules.nlp_module2 import NLPRecommender

def load_posts_excel(path):
    return pd.read_excel(path, engine='openpyxl')

def populate_treeview(tree, df):
    tree.delete(*tree.get_children())
    for _, row in df.iterrows():
        tree.insert('', 'end', values=(row['userid'], row['genero'], row['edad'], row['ciudad'], row['post']))

#  Recupero el registro seleccionado en el treeview
def get_selected_post(tree):
    
    # Recupero colecionn de todos los seleccioandos
    seleccion = tree.selection()
    if not seleccion:
        return None
    
    # recupero el registro
    item = tree.item(seleccion[0])['values']
    
    # recupero la columna Post del comentario 
    return item[4]


# Realiza el proceso NPL conla clase NLPRecomendr
def suggest_movies_from_post(post_text, catalog_df, top_n=10):
    recommender = NLPRecommender(catalog_df)
    return recommender.recomendar(post_text, top_n)

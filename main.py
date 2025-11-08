 #********************************************************************
# Agente NLP Recomendacion a usaurios - Proyecto de Ciencia de Datos 2
# Autores: Lic. Luis Alberto Turbí Mella, MA
#           Lic. Irene Lorenzo
#           Ing. Alvin Luperón
# Fecha: 275 de noviembre 2025
# Versión: 2.1 (Corrección de Scope de Estilos)
# Descripción: Aplicación de escritorio con Tkinter para recomendaciones
#           utilizando modelos de Machine Learning y Deep Learning.
#**********************************************************************
#  VERSION MEJORADA

import tkinter as tk
from tkinter import ttk, filedialog, messagebox
import threading
import pandas as pd
from matplotlib.backends.backend_tkagg import FigureCanvasTkAgg
import matplotlib.pyplot as plt
from ttkbootstrap import Style
from datetime import datetime
import fitz  # PyMuPDF para exportar a PDF
from modules import post_nlp_module, nlp_module2, db_module
from PIL import Image, ImageTk# Manejo de imágenes
import random
import string
import time
import os
from typing import List, Dict, Any, Optional, Tuple

class NLPApp(tk.Tk):
    def __init__(self):
        super().__init__()
        self.title("App NLP con EDA y Excel")
        self.state('zoomed')
        self.iconbitmap('assets/LogoTurbiSoftSolutions2025.ico')
        Style(theme="superhero")  # cyborg,united,superhero,darkly

        self.csv_path = tk.StringVar()
        self.df = None
        self.dfPeliculas = None

        # Barra de estado y progreso
        self.status = tk.Label(self, text="Listo", bd=1, relief=tk.SUNKEN, anchor="w")
        self.status.pack(side=tk.BOTTOM, fill=tk.X)
        self.progress = ttk.Progressbar(self, orient="horizontal", length=300, mode="determinate")
        self.progress.pack(side=tk.BOTTOM, pady=5)

        # Notebook con pestañas
        self.notebook = ttk.Notebook(self)
        self.tab_busqueda = ttk.Frame(self.notebook)
        self.tab_eda = ttk.Frame(self.notebook)
        self.tab_excel = ttk.Frame(self.notebook)
        self.notebook.add(self.tab_busqueda, text="Búsqueda de Recomendaciones")
        self.notebook.add(self.tab_eda, text="EDA al DataSet")
        self.notebook.add(self.tab_excel, text="Excel Posts para recomendaciones")
        self.notebook.pack(fill=tk.BOTH, expand=True)

        # --- TAB BÚSQUEDA ---
        tk.Label(self.tab_busqueda, text="Ruta del archivo CSV:").pack()
        tk.Entry(self.tab_busqueda, textvariable=self.csv_path, width=50).pack()
        tk.Button(self.tab_busqueda, text="Cargue le Archvio SCV de Películas", command=self.load_csv).pack(pady=5)
        self.search_text = tk.StringVar()
        tk.Entry(self.tab_busqueda, textvariable=self.search_text, width=50).pack()
        tk.Button(self.tab_busqueda, text="Buscar notas de preferencias del Usuario para recomendar", command=self.start_search).pack(pady=5)
        # cuadricula
        self.tree = ttk.Treeview(self.tab_busqueda, columns=("ID", "Título", "Sinopsis", "Clasificación", "Score"), show="headings")
        for col in ("ID", "Título", "Sinopsis", "Clasificación", "Score"):
            self.tree.heading(col, text=col)
        self.tree.pack(fill=tk.BOTH, expand=True)
        tk.Button(self.tab_busqueda, text="Guardar todas las recomendaciones en la BD MySQL", command=self.save_all).pack(pady=5)

        # --- TAB EDA ---
        tk.Button(self.tab_eda, text="Ejecutar EDA", command=self.start_eda).pack(pady=5)
        self.stats_text = tk.Text(self.tab_eda, height=15)
        self.stats_text.pack(fill=tk.BOTH, expand=True)
        self.graph_frame = tk.Frame(self.tab_eda)
        self.graph_frame.pack(fill=tk.BOTH, expand=True)
        tk.Button(self.tab_eda, text="Exportar EDA a PDF", command=self.export_eda_pdf).pack(pady=5)

        # --- TAB EXCEL ---
        tk.Button(self.tab_excel, text="Cargar Archvio de Excel con Posts", command=self.load_excel).pack(pady=5)
        #Cuadricula
        self.tree_posts = ttk.Treeview(self.tab_excel, columns=("userid", "genero", "edad", "ciudad", "post"), show="headings")
        for col in ("userid", "genero", "edad", "ciudad", "post"):
            self.tree_posts.heading(col, text=col)
        self.tree_posts.pack(fill=tk.BOTH, expand=True)
        tk.Button(self.tab_excel, text="Realizar Búsqueda de Recomendaciones ", command=self.search_from_post).pack(pady=5)
        

    def load_csv(self):
        path = filedialog.askopenfilename(filetypes=[("CSV Files", "*.csv")])
        if path:
            self.csv_path.set(path)
            self.df = pd.read_csv(path)
            self.dfPeliculas = self.df.copy() # Copia de pelicula


    def start_search(self):
        threading.Thread(target=self.run_search).start()
        

    def run_search(self):
        self.config(cursor="wait")
        self.progress.start()
        self.status.config(text="Buscando...")
        try:
            recommender = nlp_module2.NLPRecommender(self.df)
            resultados = recommender.recomendar(self.search_text.get(), top_n=10)
            self.after(0, lambda: self.update_table(resultados))
        finally:
            self.after(0, lambda: self.progress.stop())
            self.after(0, lambda: self.config(cursor=""))
            self.after(0, lambda: self.status.config(text="Listo"))

    def update_table(self, resultados):
        self.tree.delete(*self.tree.get_children())
        for _, row in resultados.iterrows():
            self.tree.insert('', 'end', values=(row['ID_Película'], row['Título'], row['Sinopsis_ES'], row['ClasifAudiencia'], round(row['Score'], 3)))

    def save_all(self):
        try:
            
            # valido cargo el DataSet
            content = self.csv_path.get()
            content = content.strip()                   
            if content =="":
                messagebox.showerror("Error de Validación", "¡Debe cargar el archivo o Dataset no puede estar vacío!")
                self.notebook.select = self.tab_busqueda
                return  
            
                       
            # valido se digito una busqueda
            content = self.search_text.get()
            content = content.strip()                   
            if content =="":
                messagebox.showerror("Error de Validación", "¡El cuadro de Busqueda no puede estar vacío!")
                return    
                
                
                
            nRegistros = db_module.save_all_suggestions(self.tree, usuario="usuario_demo")
            if nRegistros == 0:
                    messagebox.showerror("Advertencia", "No se pudieron grabar las sugerencias en la BD.")
                    return
            else:
                    messagebox.showinfo("Exito!!", f"Se grabaron {nRegistros} sugerencias en la BD!! ")
                    return
                
        except Exception as err:
             messagebox.showerror("Error",f"Error durante la inserción por lotes: {err}")
        #    En caso de error, es crucial que se deshaga la transacción o se registre el error.
             raise # Propagar el error
            
            
        finally:
            self.after(0, lambda: self.progress.stop())
            self.after(0, lambda: self.status.config(text="Grabado completo"))
            self.after(0, lambda: self.config(cursor=""))

    def start_eda(self):
        threading.Thread(target=self.run_eda).start()

    def run_eda(self):
        self.config(cursor="wait")
        self.progress.start()
        self.status.config(text="Analizando EDA...")
        try:
            df = self.df
            stats = f"INFO:{df.info()} DESCRIBE:{df.describe(include='all')} NULOS:{df.isnull().sum()}  DUPLICADOS:{df.duplicated().sum()}"
            
            self.after(0, lambda: self.stats_text.delete('1.0', tk.END))
            self.after(0, lambda: self.stats_text.insert(tk.END, stats))

            fig, axes = plt.subplots(1, 2, figsize=(10, 4))
            df['ClasifAudiencia'].value_counts().plot(kind='bar', ax=axes[0])
            axes[0].set_title('Clasificación Audiencia')
            df['Título'].str.len().hist(ax=axes[1], bins=20)
            axes[1].set_title('Longitud de Títulos')

            for widget in self.graph_frame.winfo_children():
                widget.destroy()
            canvas = FigureCanvasTkAgg(fig, master=self.graph_frame)
            canvas.draw()
            canvas.get_tk_widget().pack(fill=tk.BOTH, expand=True)
            
        finally:
            self.after(0, lambda: self.progress.stop())
            self.after(0, lambda: self.config(cursor=""))
            self.after(0, lambda: self.status.config(text="Listo"))

    def export_eda_pdf(self):
        pdf = fitz.open()
        text = self.stats_text.get('1.0', tk.END)
        page = pdf.new_page()
        page.insert_text((50, 50), text)
        pdf.save('assets/eda_report.pdf')
        messagebox.showinfo("Éxito", "EDA exportado a PDF en assets/eda_report.pdf")

    def load_excel(self):
        path = filedialog.askopenfilename(filetypes=[("Excel Files", "*.xlsx")])
        if path:
            df_posts = post_nlp_module.load_posts_excel(path)
            
            # manipulo la Cuadricula
            post_nlp_module.populate_treeview(self.tree_posts, df_posts)


    # Busqueda de Post de Peliculas, desde Excel
    def search_from_post(self):
        # paso la cuadricula con todos los registro
        
    # valido cargo el DataSet
        content = self.csv_path.get()
        content = content.strip()                   
        if content =="":
                messagebox.showerror("Error de Validación", "¡Debe cargar el archivo o Dataset de Peliculas, no puede estar vacío!")
                self.notebook.select = self.tab_busqueda
                return 
    
        content = self.tab_excel.ath.get()
        content = content.strip()                   
        if content =="":
                messagebox.showerror("Error de Validación", "¡Debe cargar el archivo o Dataset de Peliculas, no puede estar vacío!")
                self.notebook.select = self.tab_excel
                return 
    
        post_text = post_nlp_module.get_selected_post(self.tree_posts)
        if not post_text:
            messagebox.showwarning("Aviso", "Seleccione un registro del Excel")
            return
        
        # resulto o sugerencias
        resultados = post_nlp_module.suggest_movies_from_post(post_text, self.dfPeliculas)
        #
        self.update_table(resultados)
        
        
  
       
    # --- (8) CIERRE DE LA APLICACIÓN ---
    # al clicker boton cerrar de la ventana windows, no el button Salir    
    def on_closing(self):
        """Maneja el evento de cierre de ventana."""
        if messagebox.askyesno("Confirmar Salida", "¿Está seguro de que desea salir?"):
            self.master.destroy()
            
    
    def generate_random_username(self, length: int = 8, include_digits: bool = True, include_uppercase: bool = False) -> str:
        """
        Genera una cadena alfanumérica aleatoria de una longitud específica.

        Utiliza letras minúsculas (a-z) por defecto, y puede incluir dígitos (0-9)
        y letras mayúsculas (A-Z) según los argumentos.

        Args:
            length (int): La longitud deseada de la cadena. Por defecto es 8.
            include_digits (bool): Si True, incluye dígitos (0-9).
            include_uppercase (bool): Si True, incluye letras mayúsculas (A-Z).

        Returns:
            str: La cadena aleatoria generada.
        """
        # Define la base de caracteres (letras minúsculas)
        characters = string.ascii_lowercase

        # Añade dígitos si se solicita
        if include_digits:
            characters += string.digits

        # Añade letras mayúsculas si se solicita
        if include_uppercase:
            characters += string.ascii_uppercase

        # Asegura que la longitud sea positiva
        if length <= 0:
            return ""

        # Usa random.choice para seleccionar 'length' caracteres de la cadena 'characters'
        # y luego usa ''.join() para unirlos en una sola cadena.
        random_string = ''.join(random.choice(characters) for i in range(length))

        return random_string

    
    # Método para cerrar la aplicación    
    def salir(self):
        """Cierra la ventana."""
        try:
            if hasattr(self, 'master') and self.master is not None: # Verifica que master existe
                self.master.destroy()
        except Exception as e:
            print(f"Error al cerrar la ventana: {e}")
   
            

if __name__ == "__main__":
    app = NLPApp()
    app.mainloop()

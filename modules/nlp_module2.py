# NLP avanzado con TF-IDF y similitud coseno
import pandas as pd
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.metrics.pairwise import cosine_similarity
import nltk

class NLPRecommender:
    def __init__(self, df):
        # self.df = df.fillna('')
        
        # viejo
        self.dfPeliculas = df.copy()
        if 'Texto_NLP_ES' not in self.dfPeliculas.columns:
            raise ValueError("El DataFrame no contiene la columna 'Texto_NLP_ES'")
        
        
        nltk.download('stopwords')
        from nltk.corpus import stopwords

        spanish_stopwords = stopwords.words('spanish')
        self.vectorizer = TfidfVectorizer(stop_words=spanish_stopwords)           
        
        # nuevo
        # self.vectorizer = TfidfVectorizer()
        self.tfidf_matrix = self.vectorizer.fit_transform(self.dfPeliculas['Texto_NLP_ES'].astype(str))

    def recomendar(self, query, top_n=10):
        query_vec = self.vectorizer.transform([query])
        sim_scores = cosine_similarity(query_vec, self.tfidf_matrix).flatten()
        self.dfPeliculas['Score'] = sim_scores
        return self.dfPeliculas.sort_values(by='Score', ascending=False).head(top_n)[['ID_Película','Título','Sinopsis_ES','ClasifAudiencia','Score']]

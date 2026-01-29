import re

def tokenize(sentence):
    parts = re.split(r'[^a-zA-Z]+', sentence)
    parts = [p.lower() for p in parts if p]
    return parts


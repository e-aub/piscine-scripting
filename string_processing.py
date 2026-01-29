import re

def tokenize(sentence):
    parts = re.split(r'[^a-zA-Z0-9]+', sentence)
    parts = [p.lower() for p in parts if p]
    return parts


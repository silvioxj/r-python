# Aula demonstrativa de Python | Uma queda foi recuperada?
# Introdução à Programação para Estatística e Ciência de Dados
# Autoria do livro
# Érika Fialho Morais Xavier
# Nyedja Fialho Morais Barbosa
# Sílvio Fernando Alves Xavier Júnior
# Vladimir Costa de Alencar
# Salve vendas.csv junto deste arquivo e execute-o com Python 3.
# No Colab, use o caderno introdutório para fazer esta mesma aula por etapas.

from pathlib import Path
import csv

# 1. Abra o arquivo. Cada linha vira um dicionário com os campos mes e total.
arquivo = Path(__file__).with_name("vendas.csv")
with arquivo.open(encoding="utf-8-sig", newline="") as entrada:
    vendas = list(csv.DictReader(entrada))
print(vendas)

# 2. A tabela está em ordem cronológica. A leitura traz os totais como texto.
# int converte cada total para um número inteiro antes da subtração.
for i in range(1, len(vendas)):
    anterior = vendas[i - 1]
    atual = vendas[i]
    diferenca = int(atual["total"]) - int(anterior["total"])
    print(anterior["mes"], "→", atual["mes"], diferenca)

# 3. Compare abril com fevereiro, o mês anterior à queda.
recuperacao = int(vendas[3]["total"]) - int(vendas[1]["total"])
print("Abril em relação a fevereiro:", recuperacao)

# De fevereiro a março foram vendidas 15 unidades a menos. Em abril, 35 a mais
# que em março. O saldo em relação a fevereiro é de 20 unidades.
# Desafio: qual total em abril teria recuperado exatamente a perda de março?

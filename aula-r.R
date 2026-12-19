# Aula demonstrativa de R | Um mês muito bom compensa os outros?
# Introdução à Programação para Estatística e Ciência de Dados
# Autoria do livro
# Érika Fialho Morais Xavier
# Nyedja Fialho Morais Barbosa
# Sílvio Fernando Alves Xavier Júnior
# Vladimir Costa de Alencar
# Guarde este roteiro e vendas.csv na mesma pasta. Abra um projeto nessa pasta
# no RStudio. Selecione uma linha de cada vez e use Ctrl+Enter ou Cmd+Enter.

# 1. Leia a tabela. Antes de somar, confirme se há uma linha por mês.
vendas <- read.csv("vendas.csv")
print(vendas)
stopifnot(nrow(vendas) == 4, !anyDuplicated(vendas$mes))

# 2. A meta da loja é de 150 unidades em cada mês.
# O símbolo $ seleciona uma coluna. Qual mês ficou exatamente na meta?
meta <- 150
vendas$saldo <- vendas$total - meta
print(vendas)

# 3. Um saldo igual a zero conta como meta atingida.
# O teste produz uma resposta por mês. A soma conta os resultados verdadeiros.
atingiu <- vendas$saldo >= 0
print(vendas$mes[atingiu])
print(sum(atingiu))

# 4. A meta do período é a soma das quatro metas mensais.
# Um saldo negativo indica quantas unidades faltaram, em sinal negativo.
print(sum(vendas$saldo))

# Confira: fevereiro e abril atingiram a meta. Faltaram 25 unidades no período.
# Desafio: troque a meta por 140. É possível superar a meta do quadrimestre
# sem atingir a meta em todos os meses? Justifique com a tabela.

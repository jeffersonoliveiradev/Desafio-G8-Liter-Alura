# 📚 LiterAlura - Catálogo de Livros

<div align="center">

![Java](https://img.shields.io/badge/Java-17%2B-orange?style=for-the-badge&logo=java)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.2.0-brightgreen?style=for-the-badge&logo=spring-boot)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Database-blue?style=for-the-badge&logo=postgresql)
![API](https://img.shields.io/badge/API-Gutendx-yellow?style=for-the-badge)

**Uma aplicação completa para gerenciar seu catálogo pessoal de livros**

[🚀 Como Executar](#-como-executar) • [📖 Funcionalidades](#-funcionalidades) • [🛠️ Tecnologias](#️-tecnologias) • [📋 Pré-requisitos](#-pré-requisitos)

</div>

---

## 📖 Sobre o Projeto

O **LiterAlura** é uma aplicação Java desenvolvida com Spring Boot que permite criar e gerenciar um catálogo pessoal de livros. A aplicação consome dados da API Gutendx (Project Gutenberg) para buscar informações sobre livros e autores, persistindo essas informações em um banco PostgreSQL para consultas futuras.

### 🎯 Objetivo

Demonstrar a integração entre:
- ✅ **APIs REST externas** (Gutendx)
- ✅ **Persistência de dados** com JPA/Hibernate  
- ✅ **Interface de console** interativa
- ✅ **Boas práticas** de desenvolvimento Java

---

## ⚠️ **IMPORTANTE: VERSÃO DO JAVA**

### 🔴 **JAVA 17+ É OBRIGATÓRIO**

```bash
❌ Java 8, 11, 16 → NÃO FUNCIONARÁ
✅ Java 17, 18, 19, 20, 21+ → FUNCIONARÁ
```

**Por que Java 17+?**
- Spring Boot 3.2.0 requer Java 17 mínimo
- Utiliza HttpClient moderno do Java 11+
- Records (Java 14+) são usados nos DTOs

### 🔧 Verificar sua versão:
```bash
java -version
```

**Downloads recomendados:**
- [Eclipse Temurin](https://adoptium.net/) (Recomendado)
- [Oracle JDK](https://www.oracle.com/java/technologies/downloads/)

---

## 📖 Funcionalidades

### 🔍 **1. Buscar Livro pelo Título**
- Consulta a API Gutendx em tempo real
- Salva livro e autor no banco PostgreSQL
- Evita duplicatas automaticamente

### 📚 **2. Listar Livros Registrados**
- Exibe todos os livros salvos localmente
- Mostra título, autor, idioma e downloads

### 👨‍💼 **3. Listar Autores Registrados**
- Lista autores com suas informações completas
- Mostra livros associados a cada autor

### 📅 **4. Autores Vivos em Determinado Ano**
- Consulta personalizada por período histórico
- Exemplo: "1800" → retorna Jane Austen

### 🌍 **5. Livros por Idioma**
- Filtro por código de idioma (pt, en, es, fr)
- Exemplo: "pt" → "Dom Casmurro"

### 📊 **6. Estatísticas (Bonus)**
- Total de livros e autores cadastrados
- Top 10 livros mais baixados

---

## 🛠️ Tecnologias

| Tecnologia | Versão | Uso |
|------------|--------|-----|
| **Java** | 17+ | Linguagem principal |
| **Spring Boot** | 3.2.0 | Framework web |
| **Spring Data JPA** | - | Persistência |
| **PostgreSQL** | - | Banco de dados |
| **Jackson** | - | Serialização JSON |
| **Maven** | - | Gerenciamento de dependências |

---

## 📋 Pré-requisitos

### ✅ **Obrigatórios:**
- **Java 17+** (CRÍTICO)
- **PostgreSQL** 
- **Maven**

### 🔧 **Recomendados:**
- IntelliJ IDEA ou Eclipse
- Git

---

## 🚀 Como Executar

### 1️⃣ **Clone o Repositório**
```bash
git clone https://github.com/VictorHs3/Desafio-G8-Liter-Alura-.git
cd Desafio-G9-Liter-Alura-
```

### 2️⃣ **Configure o PostgreSQL**
```sql
CREATE DATABASE literalura;
```

### 3️⃣ **Configure application.properties**
```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/literalura
spring.datasource.username=seu_usuario
spring.datasource.password=sua_senha
```

### 4️⃣ **Execute a Aplicação**
```bash
mvn clean install
mvn spring-boot:run
```

### 5️⃣ **Use o Menu Interativo**
```
===============================================
******* BEM-VINDO AO LITERALURA! *******
===============================================

1- Buscar livro pelo título
2- Listar livros registrados  
3- Listar autores registrados
4- Listar autores vivos em um determinado ano
5- Listar livros em um determinado idioma

0- Sair
===============================================
```

---

## 🎮 Exemplo de Uso

### 📚 **Buscar "Dom Casmurro":**
1. Escolha opção `1`
2. Digite: `Dom Casmurro`
3. Sistema busca na API Gutendx
4. Salva no banco: título, autor (Machado de Assis), idioma (pt)

### 📚 **Buscar "Emma":**
1. Escolha opção `1`
2. Digite: `Emma`
3. Salva: Jane Austen, nascimento: 1775, falecimento: 1817

### 🔍 **Consultar autores vivos em 1800:**
1. Escolha opção `4`
2. Digite: `1800`
3. Resultado: Jane Austen (1775-1817) ✅

---

## 📁 Estrutura do Projeto

```
src/main/java/com/alura/literalura/
├── 📂 model/
│   ├── Autor.java              # Entidade JPA
│   ├── Livro.java              # Entidade JPA
│   ├── DadosAutor.java         # DTO API
│   ├── DadosLivro.java         # DTO API
│   └── DadosResposta.java      # DTO API
├── 📂 repository/
│   ├── AutorRepository.java    # Consultas JPA
│   └── LivroRepository.java    # Consultas JPA
├── 📂 service/
│   ├── LivroService.java       # Lógica de negócio
│   ├── ConsumoApi.java         # Cliente HTTP
│   └── ConverteDados.java      # JSON ↔ Object
├── 📂 principal/
│   └── Principal.java          # Interface console
└── LiteraluraApplication.java  # Main class
```

---

## 🌐 API Externa

### 🔗 **Gutendx API (Project Gutenberg)**
- **Base URL:** `https://gutendx.com/books/`
- **Busca:** `?search={titulo}`
- **Exemplo:** `https://gutendx.com/books/?search=Dom%20Casmurro`

### 📋 **Estrutura da Resposta:**
```json
{
  "results": [
    {
      "title": "Dom Casmurro",
      "authors": [
        {
          "name": "Machado de Assis",
          "birth_year": 1839,
          "death_year": 1908
        }
      ],
      "languages": ["pt"],
      "download_count": 1234
    }
  ]
}
```

---

## 🚨 Resolução de Problemas

### ❌ **Erro: "Unsupported class file major version"**
```
CAUSA: Java 8/11/16 sendo usado
SOLUÇÃO: Instale Java 17+
```

### ❌ **Erro: "java.lang.NoSuchMethodError: HttpClient"**
```
CAUSA: HttpClient não existe em Java 8
SOLUÇÃO: Atualize para Java 17+
```

### ❌ **Erro: Spring Boot não inicia**
```
CAUSA: Spring Boot 3.x requer Java 17+
SOLUÇÃO: Use Java 17+ ou downgrade Spring Boot
```

### 🔧 **Scripts de Verificação:**
```bash
# Windows
verificar-java.bat

# Linux/Mac  
./verificar-java.sh
```

---

## 🎓 Aprendizados

Este projeto demonstra:
- ✅ **Consumo de APIs REST** com HttpClient
- ✅ **Mapeamento Objeto-Relacional** com JPA
- ✅ **Relacionamentos** entre entidades (OneToMany, ManyToOne)
- ✅ **Consultas personalizadas** com Spring Data JPA
- ✅ **Tratamento de JSON** com Jackson
- ✅ **Interface de usuário** em console
- ✅ **Boas práticas** de Clean Code e SOLID

---

## 🤝 Contribuição

Este projeto foi desenvolvido como parte do **Challenge Alura** para demonstrar habilidades em:
- Desenvolvimento Java moderno
- Integração com APIs externas  
- Persistência de dados
- Interface de usuário

---

## 📄 Licença

Este projeto é para fins educacionais - **Challenge Alura Oracle ONE**.



---

<div align="center">

### 🌟 **Se este projeto foi útil, deixe uma ⭐!**

**Java 17+ • Spring Boot • PostgreSQL • API Gutendx**

</div>
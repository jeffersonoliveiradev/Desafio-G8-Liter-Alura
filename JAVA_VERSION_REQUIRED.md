# ⚠️ JAVA 17+ OBRIGATÓRIO

## 🔴 **ATENÇÃO: VERSÃO CRÍTICA**

Esta aplicação **REQUER JAVA 17 OU SUPERIOR** para funcionar.

```
❌ Java 8  - NÃO FUNCIONA
❌ Java 11 - NÃO FUNCIONA  
❌ Java 16 - NÃO FUNCIONA
✅ Java 17 - FUNCIONA
✅ Java 21 - FUNCIONA
```

## 🔍 **Como Verificar sua Versão:**

Execute no terminal:
```bash
java -version
```

### ❌ **Se aparecer isto (INCOMPATÍVEL):**
```
java version "1.8.0_441"     # Java 8
java version "11.0.19"       # Java 11
java version "16.0.2"        # Java 16
```

### ✅ **Se aparecer isto (COMPATÍVEL):**
```
java version "17.0.7"        # Java 17 ✅
java version "21.0.1"        # Java 21 ✅
```

## 📥 **Download Java 17:**

### Windows:
1. **Eclipse Temurin (Recomendado):**
   - https://adoptium.net/temurin/releases/
   - Escolha: Java 17 LTS → Windows → x64 → JDK

2. **Oracle JDK:**
   - https://www.oracle.com/java/technologies/downloads/
   - Escolha: Java 17

### Configuração Windows:
1. Instale o Java 17
2. Configure variáveis de ambiente:
   - `JAVA_HOME` = `C:\Program Files\Eclipse Adoptium\jdk-17.0.7.7-hotspot`
   - Adicione `%JAVA_HOME%\bin` ao PATH
3. Reinicie o terminal
4. Teste: `java -version`

## 🚨 **Erros Comuns:**

### Erro 1: "Unsupported class file major version"
```
CAUSA: Tentando executar código Java 17+ com Java 8/11
SOLUÇÃO: Instale Java 17+
```

### Erro 2: "java.lang.NoSuchMethodError: java.net.http.HttpClient"
```
CAUSA: HttpClient não existe em Java 8
SOLUÇÃO: Atualize para Java 17+
```

### Erro 3: Spring Boot não inicia
```
CAUSA: Spring Boot 3.x requer Java 17 mínimo
SOLUÇÃO: Use Java 17+ ou downgrade para Spring Boot 2.7.x
```

## ⚡ **Alternativa: Maven com Java 17**

Se você tem múltiplas versões de Java:

```bash
# Configure Maven para usar Java 17 específico
export JAVA_HOME=/path/to/java17
mvn clean spring-boot:run
```

## 🎯 **Resumo:**

1. ✅ Baixe Java 17+
2. ✅ Configure JAVA_HOME  
3. ✅ Reinicie terminal/IDE
4. ✅ Confirme com `java -version`
5. ✅ Execute a aplicação

**SEM JAVA 17+, A APLICAÇÃO NÃO FUNCIONARÁ!**

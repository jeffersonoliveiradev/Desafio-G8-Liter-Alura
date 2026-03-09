#!/bin/bash

echo "==============================================="
echo "    VERIFICAÇÃO DA VERSÃO DO JAVA"
echo "==============================================="
echo

echo "Verificando versão do Java..."
JAVA_VERSION=$(java -version 2>&1 | head -n 1 | cut -d'"' -f2)

echo
echo "Versão encontrada: $JAVA_VERSION"
echo

# Verificar se é Java 8 ou anterior
if [[ $JAVA_VERSION =~ ^1\.[0-8]\. ]]; then
    echo "❌ INCOMPATÍVEL: Java 8 ou anterior"
    echo "   Esta aplicação requer Java 17+"
    COMPATIBLE=false

# Verificar se é Java 9-16
elif [[ $JAVA_VERSION =~ ^1[0-6]\. ]]; then
    echo "❌ INCOMPATÍVEL: Java 9-16"
    echo "   Esta aplicação requer Java 17+"
    COMPATIBLE=false

# Verificar se é Java 17+
elif [[ $JAVA_VERSION =~ ^1[7-9]\. ]] || [[ $JAVA_VERSION =~ ^[2-9][0-9]\. ]]; then
    echo "✅ COMPATÍVEL: Java 17+"
    COMPATIBLE=true

else
    echo "⚠️ Não foi possível determinar a versão"
    COMPATIBLE=false
fi

echo

if [ "$COMPATIBLE" = true ]; then
    echo "==============================================="
    echo "  JAVA COMPATÍVEL - PODE EXECUTAR A APLICAÇÃO"
    echo "==============================================="
    echo
    echo "Para executar a aplicação:"
    echo "  mvn clean spring-boot:run"
    echo
else
    echo "==============================================="
    echo "     JAVA INCOMPATÍVEL - ATUALIZAÇÃO NECESSÁRIA"
    echo "==============================================="
    echo
    echo "Downloads recomendados:"
    echo "  Eclipse Temurin: https://adoptium.net/"
    echo "  Oracle JDK:      https://oracle.com/java/technologies/downloads/"
    echo
    echo "Escolha Java 17 LTS ou superior"
    echo
    
    # Verificar se SDKMAN está disponível
    if command -v sdk &> /dev/null; then
        echo "Você tem SDKMAN instalado! Para instalar Java 17:"
        echo "  sdk install java 17.0.7-tem"
        echo "  sdk use java 17.0.7-tem"
        echo
    fi
fi

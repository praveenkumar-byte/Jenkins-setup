#!/bin/bash

set -e

echo "🔍 Checking current Java version..."

CURRENT_JAVA=$(java -version 2>&1 | head -n 1)

echo "Current Java: $CURRENT_JAVA"

if echo "$CURRENT_JAVA" | grep -q "21"; then
    echo "✅ Java 21 already installed. No action needed."
else
    echo "⚠️ Java 21 not found. Installing/upgrading to Java 21..."

    sudo apt update -y

    echo "☕ Installing OpenJDK 21..."
    sudo apt install -y openjdk-21-jdk

    echo "🔧 Setting Java 21 as default..."
    sudo update-alternatives --install /usr/bin/java java /usr/lib/jvm/java-21-openjdk-amd64/bin/java 1
    sudo update-alternatives --set java /usr/lib/jvm/java-21-openjdk-amd64/bin/java

    echo "🔍 Verifying Java version..."
    java -version
fi

echo "🎯 Java setup complete."

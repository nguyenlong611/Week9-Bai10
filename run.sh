#!/bin/bash
echo "--- Step 1: Compiling & Dependencies ---"
mvn clean compile -q || { echo "❌ Build Failed! Check pom.xml dependencies."; exit 1; }
echo -e "\n--- Step 2: Running Unit Tests ---"
mvn test || { echo "❌ Tests Failed! Read the log above to debug."; exit 1; }

echo -e "\n✅ All checks passed! Ready to push."
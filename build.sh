#!/bin/bash
echo "Compiling..."
javac src/main/java/com/example/HelloDevOps.java
echo "Running Tests..."
java -cp src/main/java:src/test/java com.example.HelloDevOpsTest
echo "Creating JAR..."
jar cfe app.jar com.example.HelloDevOps -C src/main/java .

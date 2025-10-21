#!/bin/bash
echo "🔍 PROJECT VERIFICATION SCRIPT"
echo "================================"

echo "1. Checking project structure..."
if [ -d "backend" ] && [ -d "infra" ] && [ -d "manifests" ] && [ -d "monitoring" ]; then
    echo "   ✅ Project structure: OK"
else
    echo "   ❌ Missing directories"
fi

echo "2. Checking application..."
cd backend
if [ -f "main.py" ] && [ -f "database.py" ] && [ -f "Dockerfile" ]; then
    echo "   ✅ Application files: OK"
else
    echo "   ❌ Missing application files"
fi

echo "3. Checking Docker build..."
if docker build -q -t test-verification . > /dev/null 2>&1; then
    echo "   ✅ Docker build: OK"
else
    echo "   ❌ Docker build failed"
fi

echo "4. Checking infrastructure..."
cd ../infra
if [ -f "main.tf" ] && [ -f "variables.tf" ]; then
    echo "   ✅ Terraform configs: OK"
else
    echo "   ❌ Missing Terraform files"
fi

echo "5. Checking Kubernetes manifests..."
cd ../manifests
if ls *.yaml > /dev/null 2>&1; then
    echo "   ✅ Kubernetes manifests: OK"
    echo "   Found: $(ls *.yaml | tr '\n' ' ')"
else
    echo "   ❌ No Kubernetes manifests found"
fi

echo "6. Checking CI/CD pipeline..."
cd ..
if [ -f ".github/workflows/ci-cd.yml" ]; then
    echo "   ✅ CI/CD pipeline: OK"
else
    echo "   ❌ CI/CD pipeline missing"
fi

echo ""
echo "🎉 VERIFICATION COMPLETE!"
echo "Your project is ready for portfolio presentation!"

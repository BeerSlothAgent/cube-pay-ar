#!/bin/bash

# Fix Supabase keys in AR Viewer repo
echo "🔐 Fixing hardcoded Supabase keys in AR Viewer repo..."

OLD_ANON="your_supabase_anon_key_here"
NEW_ANON="your_supabase_anon_key_here"

OLD_SERVICE="your_supabase_service_role_key_here"
NEW_SERVICE="your_supabase_service_role_key_here"

# Find all files with old keys and replace them (excluding backup files)
echo "Scanning for files with old keys..."
find . -type f \( -name "*.js" -o -name "*.mjs" -o -name "*.ts" -o -name "*.tsx" -o -name "*.html" -o -name "*.md" -o -name ".env.local" \) \
  ! -path "./node_modules/*" ! -path "./.git/*" ! -name "*.backup" ! -name "*backup*" \
  -exec grep -l "$OLD_ANON\|$OLD_SERVICE" {} \; | while read file; do
    echo "Updating: $file"
    sed -i "s|$OLD_ANON|$NEW_ANON|g" "$file"
    sed -i "s|$OLD_SERVICE|$NEW_SERVICE|g" "$file"
done

echo "✅ Key replacement complete in AR Viewer repo!"
#!/usr/bin/env bash
set -euo pipefail

echo "1/4 Checking repository boundaries..."
forbidden_files="$(git ls-files | grep -E '(^|/)(config\.local\.php|\.env([^/]*)?|[^/]+\.(sql|pem|key))$|^(var|images|uploads|backups)/' || true)"
if [[ -n "$forbidden_files" ]]; then
  echo "Forbidden runtime, secret or data files are tracked:"
  echo "$forbidden_files"
  exit 1
fi

echo "2/4 Looking for common private-key signatures..."
if git grep -nE 'BEGIN (RSA |OPENSSH |EC )?PRIVATE KEY' -- . ':!tools/validate.sh'; then
  echo "Possible private key detected."
  exit 1
fi

echo "3/4 Linting PHP files..."
while IFS= read -r php_file; do
  php -l "$php_file" >/dev/null
done < <(git ls-files '*.php')

echo "4/4 Validating add-on manifest and shell scripts..."
php -r '
  $file = "app/addons/demo_storefront_tools/addon.xml";
  if (simplexml_load_file($file) === false) {
      fwrite(STDERR, "Invalid XML: {$file}\n");
      exit(1);
  }
'
while IFS= read -r shell_file; do
  bash -n "$shell_file"
done < <(git ls-files 'tools/*.sh')

echo "Validation passed: code-only policy, secrets scan, PHP, XML and shell syntax."

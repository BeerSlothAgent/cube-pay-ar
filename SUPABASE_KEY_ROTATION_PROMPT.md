# 🔐 URGENT: Supabase Key Rotation Required - Security Remediation

## Context

GitHub Security Alert detected exposed Supabase Service Role Keys in the repository. Immediate key rotation and file updates are required to resolve this security vulnerability.

## Compromised Keys (REPLACE THESE)

**OLD COMPROMISED KEYS (issued January 2025 - `iat: 1750680159`):**

- ANON KEY: `your_supabase_anon_key_here`
- SERVICE ROLE KEY: `your_supabase_service_role_key_here`

## New Secure Keys (USE THESE)

**NEW ROTATED KEYS (issued October 2025 - `iat: 1761473300`):**

- ANON KEY: `your_supabase_anon_key_here`
- SERVICE ROLE KEY: `your_supabase_service_role_key_here`

## Project Information

- **Supabase Project**: `ncjbwzibnqrbrvicdmec.supabase.co`
- **Repository**: `agentsphere-full-web-man-US`
- **Owner**: `petrkrulis2022`
- **Branch**: `main`

## Required Actions

### 1. Update .env File

Replace the Supabase keys in `.env` with the new secure keys:

```env
VITE_SUPABASE_URL=https://ncjbwzibnqrbrvicdmec.supabase.co
VITE_SUPABASE_ANON_KEY=your_supabase_anon_key_here
VITE_SUPABASE_SERVICE_ROLE_KEY=your_supabase_service_role_key_here
```

### 2. Search and Replace Hardcoded Keys

**Critical**: Search the entire repository for any hardcoded instances of the OLD compromised keys and replace them.

**Search patterns to look for:**

- `your_supabase_anon_key_here`
- `your_supabase_service_role_key_here`
- Timestamp patterns: `1750680159` (old key timestamp)

### 3. Convert Hardcoded Keys to Environment Variables

For any JavaScript/TypeScript files with hardcoded keys, convert them to use environment variables:

**Pattern to replace:**

```javascript
const supabaseServiceKey = "hardcoded_key_here";
```

**Replace with:**

```javascript
import dotenv from "dotenv";
dotenv.config();

const supabaseServiceKey = process.env.VITE_SUPABASE_SERVICE_ROLE_KEY;
if (!supabaseServiceKey) {
  console.error(
    "❌ VITE_SUPABASE_SERVICE_ROLE_KEY environment variable is required"
  );
  process.exit(1);
}
```

### 4. Files Already Updated (Reference)

These files have been properly updated and use environment variables:

- ✅ `apply_migration.js` - uses `process.env.VITE_SUPABASE_SERVICE_ROLE_KEY`
- ✅ `check_revolut_agents.mjs` - uses `process.env.VITE_SUPABASE_ANON_KEY`
- ✅ `unified-agentsphere-prompt.md` - updated to use placeholder values

### 5. Files to Check for Hardcoded Keys

Search these file types for any remaining hardcoded keys:

- `*.js`, `*.mjs`, `*.ts`, `*.tsx`
- `*.md` (documentation files)
- `*.json` (config files)
- `*.yml`, `*.yaml` (CI/CD configs)
- Any migration or database scripts

### 6. Verification Commands

After updates, verify no old keys remain:

```bash
# Search for old compromised keys
grep -r "1750680159" .
grep -r "your_supabase_anon_key_here" .
grep -r "your_supabase_service_role_key_here" .

# Verify new keys are in place
grep -r "1761473300" .
```

## Security Best Practices

1. **Never commit .env files** - ensure `.gitignore` includes `.env`
2. **Use environment variables** - replace all hardcoded keys with `process.env` references
3. **Validate environment variables** - add error handling for missing env vars
4. **Documentation placeholders** - use placeholder values in documentation, not real keys

## Important Notes

- ⚠️ The old keys have been exposed in public repository and must be treated as compromised
- 🔄 New keys were generated October 26, 2025 with fresh expiration dates
- 🎯 Focus only on keys for project `ncjbwzibnqrbrvicdmec` (this project)
- 📋 Other Supabase projects in the codebase (e.g., `hlrvcjjmwxzqixzwgktd`, `jqajtdtrlujksoxftyvb`) are different projects
- 🔐 After updates, disable the old keys in Supabase dashboard to permanently revoke access

## Success Criteria

- [ ] All hardcoded instances of OLD keys replaced with NEW keys or environment variables
- [ ] `.env` file updated with new secure keys
- [ ] All JavaScript files use `process.env` instead of hardcoded keys
- [ ] Documentation files use placeholder values
- [ ] Verification commands return no matches for old key patterns
- [ ] GitHub security alert resolved

## Emergency Contact

If you encounter issues during this security remediation, prioritize:

1. **Complete the key replacement** - security cannot wait
2. **Test application functionality** - ensure new keys work
3. **Verify old keys are fully removed** - use grep commands above

This is a **CRITICAL SECURITY ISSUE** that requires immediate attention. Do not delay implementation.

// Prints a bcrypt hash of ADMIN_PASSWORD. The hash is saved and reused while the
// password is unchanged: a new hash on every start would sign everyone out.
const fs = require('fs');
const { createRequire } = require('module');
// bcryptjs ships inside n8n; resolve it from there.
const bcrypt = createRequire('/usr/local/lib/node_modules/n8n/package.json')('bcryptjs');

const file = '/home/node/.n8n/.admin-password-hash';
const password = process.env.ADMIN_PASSWORD;

if (password.length < 8) {
  console.error('ADMIN_PASSWORD must be at least 8 characters');
  process.exit(1);
}

let hash = fs.existsSync(file) ? fs.readFileSync(file, 'utf8') : '';
if (!hash || !bcrypt.compareSync(password, hash)) {
  hash = bcrypt.hashSync(password, 10);
  fs.writeFileSync(file, hash, { mode: 0o600 });
}
process.stdout.write(hash);

local claims = {
  email_verified: false,
} + std.extVar('claims');

{
  identity: {
    traits: {
      // Allowing unverified email addresses enables account
      // enumeration attacks, especially if the value is used for
      // e.g. verification or as a password login identifier.
      //
      // Therefore we only return the email if it (a) exists and (b) is marked verified
      // by GitHub.
      [if 'email' in claims && claims.email_verified then 'email' else null]: claims.email,
      
      // GitHub doesn't provide separate first/last name, so we'll use the full name
      [if 'name' in claims then 'name' else null]: {
        first: if std.length(std.split(claims.name, ' ')) > 0 then std.split(claims.name, ' ')[0] else claims.name,
        last: if std.length(std.split(claims.name, ' ')) > 1 then std.join(' ', std.split(claims.name, ' ')[1:]) else '',
      },
    },
  },
}

/**
 * Post-login Action:
 * 1. Adds email, email_verified, and identity_provider to the access token
 *    under the configured claims namespace.
 * 2. Enforces Tier 1 account conflict: denies sign-in if another verified
 *    account exists with the same email on a different connection. Never
 *    links accounts.
 * 3. Fails closed if the Auth0 Management API cannot be reached.
 */
exports.onExecutePostLogin = async (event, api) => {
  const namespace = event.secrets.CLAIMS_NAMESPACE;
  if (!namespace || !namespace.endsWith('/')) {
    api.access.deny('Server configuration error: invalid claims namespace.');
    return;
  }

  const email = event.user.email;
  const emailVerified = Boolean(event.user.email_verified);
  const strategy = event.connection && event.connection.strategy ? event.connection.strategy : '';

  if (email && emailVerified) {
    let matchingUsers;
    try {
      const token = await getManagementToken(
        event.secrets.MGMT_DOMAIN,
        event.secrets.MGMT_CLIENT_ID,
        event.secrets.MGMT_CLIENT_SECRET,
      );
      matchingUsers = await findUsersByEmail(event.secrets.MGMT_DOMAIN, token, email);
    } catch (_err) {
      // Fail closed: if the Management API is unreachable, deny sign-in rather
      // than risking a silent Tier 1 account conflict across identity providers.
      api.access.deny('Unable to verify account status right now. Please try again shortly.');
      return;
    }

    const currentConnection = event.connection && event.connection.name;
    const conflict = matchingUsers.some((user) => {
      if (user.user_id === event.user.user_id || !user.email_verified) {
        return false;
      }
      const identities = Array.isArray(user.identities) ? user.identities : [];
      return identities.some((id) => id.connection !== currentConnection);
    });

    if (conflict) {
      api.access.deny(
        'An account with this email already exists using a different sign-in method. Please sign in with your original provider.',
      );
      return;
    }
  }

  api.accessToken.setCustomClaim(`${namespace}email`, email || '');
  api.accessToken.setCustomClaim(`${namespace}email_verified`, emailVerified);
  api.accessToken.setCustomClaim(`${namespace}identity_provider`, strategy);
};

async function getManagementToken(domain, clientId, clientSecret) {
  const response = await fetch(`https://${domain}/oauth/token`, {
    method: 'POST',
    headers: { 'content-type': 'application/json' },
    body: JSON.stringify({
      grant_type: 'client_credentials',
      client_id: clientId,
      client_secret: clientSecret,
      audience: `https://${domain}/api/v2/`,
    }),
  });

  if (!response.ok) {
    throw new Error(`Token request failed with status ${response.status}`);
  }

  const body = await response.json();
  if (!body.access_token) {
    throw new Error('Token response missing access_token');
  }
  return body.access_token;
}

async function findUsersByEmail(domain, token, email) {
  const url = `https://${domain}/api/v2/users-by-email?email=${encodeURIComponent(email)}`;
  const response = await fetch(url, {
    method: 'GET',
    headers: { authorization: `Bearer ${token}` },
  });

  if (!response.ok) {
    throw new Error(`User lookup failed with status ${response.status}`);
  }

  return response.json();
}

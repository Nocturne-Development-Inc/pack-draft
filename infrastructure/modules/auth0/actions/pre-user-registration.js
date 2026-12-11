/**
 * Pre-user-registration Action:
 * Blocks sign-ups from common disposable email domains.
 */
const DISPOSABLE_DOMAINS = new Set([
  '10minutemail.com',
  'guerrillamail.com',
  'mailinator.com',
  'sharklasers.com',
  'tempmail.com',
  'throwaway.email',
  'trashmail.com',
  'yopmail.com',
]);

exports.onExecutePreUserRegistration = async (event, api) => {
  const email = (event.user.email || '').trim().toLowerCase();
  const atIndex = email.lastIndexOf('@');
  if (atIndex === -1) {
    return;
  }

  const domain = email.slice(atIndex + 1);
  if (DISPOSABLE_DOMAINS.has(domain)) {
    api.access.deny('disposable_email', 'Disposable email addresses are not allowed.');
  }
};

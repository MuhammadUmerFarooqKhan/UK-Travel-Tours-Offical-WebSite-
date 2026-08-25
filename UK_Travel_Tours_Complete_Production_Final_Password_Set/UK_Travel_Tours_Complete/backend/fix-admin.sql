UPDATE users
SET
  password_hash = 'cPancaOVIfo4PnTKfOUrMMrVUIjNo6dB11eVO6MAclI',
  password_salt = 'Zcwfdo0M48knA09h1AbTHQAWl3DkHeHL3fRemSMozZY',
  iterations = 100000,
  password_algo = 'PBKDF2-SHA256'
WHERE email = 'admin@uktraveltours.com';
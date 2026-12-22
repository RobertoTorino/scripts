aws transfer describe-user \
--server-id s-0115b2f187c74ac59 \
--user-name aria-non-prod

aws transfer describe-user \
--server-id s-2ef6b41970594fe88 \
--user-name aria-accaws transfer describe-user \
--server-id s-8a1d9419d8ab4ca1b \
--user-name aria-prod

aws transfer describe-host-key \
--server-id s-8a1d9419d8ab4ca1b \
--host-key-id hostkey-544d2a64b5f349188

sftp -o IdentitiesOnly=Yes -i <key-name> username@server

sftp -o IdentitiesOnly=Yes -i DePersgroepSf-ssh-key.pub aria-non-prod@s-0115b2f187c74ac59ssh-keygen -lf DePersgroepSf-ssh-key_2.pub

2048 SHA256:fCflPDfl8mj4/Ofcn1jSvWyeYeUzoWm7KU7eAdZOBQg no comment (RSA)

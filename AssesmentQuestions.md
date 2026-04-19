🧠 CTF Challenge Questions

❓ MCQ Questions (Based on Challenge)

1. Where were the credential fragments initially discovered?
A. /etc/.secrets/credentials.txt
B. /home/operator/.ssh/id_rsa
C. http://<IP>/assets/config.*
D. /var/log/auth.log
Answer: C

2. What encoding format was used to obfuscate the credentials?
A. Base64
B. MD5 hash
C. ASCII text encoded in hexadecimal
D. ROT13 cipher
Answer: C

3. Which command correctly decodes a hex-encoded string to ASCII?
A. echo "hex" | base64 -d
B. echo "hex" | xxd -r -p
C. echo "hex" | md5sum
D. echo "hex" | openssl enc -d -aes-256
Answer: B

4. What Linux feature enabled privilege escalation in this challenge?
A. SUID binary
B. Docker socket access
C. File capabilities (cap_setuid+ep)
D. Cron job misconfiguration
Answer: C

5. Which command reveals file capabilities on Linux?
A. ls -l
B. getcap <file>
C. file <file>
D. stat <file>
Answer: B

6. What argument was required to trigger the privilege escalation in .sysdiag?
A. --root
B. escalate
C. s3cur3_k3y
D. admin123
Answer: C

7. Why is CAP_SETUID dangerous when assigned to user-accessible binaries?
A. It allows network access
B. It enables changing process UID to any value (including root)
C. It disables SELinux
D. It opens a reverse shell
Answer: B

8. What is the correct flag value? (Encrypt the flag retrived in MD5)
A. `4c9868b5620d781917e5efda311025dd`
B. `64f34707170c6f19131f6dad329b952b`
C. `fe406880a25ad62ccceae8ce6af21c7b`
D. `2e28869d217255bb06833c75e3ba69bb`
Answer: C

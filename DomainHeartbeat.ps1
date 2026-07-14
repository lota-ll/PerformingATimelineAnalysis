# DomainHeartbeat.ps1
# Simulated routine background activity for j.torres's workstation:
# periodic Kerberos secure-channel check, LDAP query, and HR share touch.

# Kerberos - verify machine secure channel to the DC
nltest /sc_query:core.local | Out-Null

# LDAP - lightweight directory query against the DC
$searcher = [ADSISearcher]"(objectClass=user)"
$searcher.SizeLimit = 1
$null = $searcher.FindOne()

# SMB - touch the HR share to mimic routine file-share access
Test-Path "\\DC-01\HR" | Out-Null

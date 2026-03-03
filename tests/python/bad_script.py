# bad_script.py
# This script violates several linting and security rules
import os
print('This line is too long and will trigger a lint error because it exceeds the maximum line length set in the configuration file, and also uses a print statement which is discouraged in some contexts.')
os.system('rm -rf /')  # Dangerous pattern for Bandit

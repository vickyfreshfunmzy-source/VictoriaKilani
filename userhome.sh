#/bin/bash
nextisfile=0
filepath=/etc/passwd
login=$(whoami)
for arg in "$@"
do
   if [[ $arg == "-f" ]]
   then
      nextisfile=1
   else
      if [[ $nextisfile -eq 1 ]]
      then
      	filepath=$arg
        nextisfile=0
      elif [[ $arg == "--help" ]] || [[ $arg == "--usage" ]]
      then
      	echo "./userhome.sh [-f filepath] username (by default it is current user)
      	shows user home directory from file filepath (by default it is /etc/passwd)
      	"
      	exit 0
      else
	login=$arg
      fi
   fi
done

if  [[ ! -e "$filepath" ]]
then
   echo "file not find" >&2
   exit 2
fi
line=$(grep "^$login:" "$filepath")
if [[ $line == "" ]] ##check if there is a user with the name
then
   echo "user not find" >&2
   exit 1
fi
echo $line | cut -d ":" -f 6

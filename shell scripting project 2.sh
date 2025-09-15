# Monitoring free disk space 
df
df -H
df -H | egrep -v "Filesystem|tmpfs" 
df -H | egrep -v "Filesystem|tmpfs" | grep "vda1"
#monitoring free space
FU=$(df -H | egrep -v "Filesystem|tmpfs" | grep "vda1" | awk '{print $5}' | tr -d %)
if [[ $FU -ge 80 ]]
then
echo "warning, disk space is low"
else
echo "all good"
fi
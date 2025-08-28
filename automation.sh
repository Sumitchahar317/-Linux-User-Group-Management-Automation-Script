#!/bin/bash


echo " 1. Create new user "
echo " 2. Delete the user "
echo " 3. Create group " 
echo " 4. Delete group " 
echo " 5. Set password expiry " 
read -p "Enter the choice : " choice

case $choice in

1)
  read -p "Enter the name of user: " usr
   if id "$usr" &>/dev/null ; then
                echo "user $usr already exist!!!!"

  else
                read -p "Enter the name of group (leave blank if not want to add in any group): "  grp
           if [ -n "$grp" ]; then
                   groupadd $grp
                  useradd -m -g $grp $usr
                  echo "user $usr added under $grp group "

            else
                useradd -m $usr
               echo "user $usr added with default group " 
                fi fi ;;

2)
        read -p "Enter the name of the user: " usr
            if id "$usr" &>/dev/null ; then
                userdel -r $usr
              echo "$usr is deleted " 
        else
                echo "user $usr is not present" 
                fi ;;
3)
        read -p "Enter the groupname: " grp
        if getent group "$grp" &>/dev/null ; then
                echo "Group $grp is already present in system "
        else
            groupadd $grp
                echo "Group $grp added "
            fi ;;

4)   read -p "Enter the name of group: " grp
      if getent group "$grp" &>/dev/null ; then
          groupdel $grp
                echo "Group $grp is deleted !!"
        else
        echo "Group $grp is not present "
      fi ;;
5)
        read -p "Enter the name of user: " usr
         if id "$usr" &>/dev/null ; then
                 read -p "Enter the no of days: " day
                  chage -M $day $usr
                echo "Password for $usr will expire every $day days" 
          else
                 echo "User $usr is not present "
                fi ;;
*)
        echo "Invalid input "
         ;;

 esac

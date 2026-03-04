#!/bin/bash

REPORT_DIR="SocialReports"
DB_FILE="report_database.csv"
PASSWORD="1234"

mkdir -p "$REPORT_DIR"
touch "$DB_FILE"

clear
echo "===== SANDesh SOCIAL REPORTER PRO ====="
read -p "Enter Password: " pass

if [ "$pass" != "$PASSWORD" ]; then
    echo "Wrong Password!"
    exit
fi

while true
do
clear
echo "===== MAIN MENU ====="
echo "1. Create Report"
echo "2. View Reports"
echo "3. Search Report"
echo "4. Delete Report"
echo "5. Exit"
read -p "Choose option: " choice

case $choice in

1)
    echo "Select Platform:"
    echo "1. Facebook"
    echo "2. Instagram"
    echo "3. TikTok"
    read -p "Choose (1/2/3): " platform

    if [ "$platform" = "1" ]; then
        platform_name="Facebook"
    elif [ "$platform" = "2" ]; then
        platform_name="Instagram"
    elif [ "$platform" = "3" ]; then
        platform_name="TikTok"
    else
        echo "Invalid platform!"
        sleep 2
        continue
    fi

    read -p "Profile/Post Link: " link
    read -p "Reason: " reason
    read -p "Reported By: " user

    id=$(date +%s)
    file="$REPORT_DIR/report_$id.txt"

    echo "Report ID: $id" >> "$file"
    echo "Platform: $platform_name" >> "$file"
    echo "Link: $link" >> "$file"
    echo "Reason: $reason" >> "$file"
    echo "Reported By: $user" >> "$file"
    echo "Date: $(date)" >> "$file"

    echo "$id,$platform_name,$link,$reason,$user,$(date)" >> "$DB_FILE"

    echo "Report Saved Successfully!"
    read -p "Press Enter to continue..."
;;

2)
    ls "$REPORT_DIR"
    read -p "Press Enter to continue..."
;;

3)
    read -p "Enter keyword to search: " key
    grep -r "$key" "$REPORT_DIR"
    read -p "Press Enter to continue..."
;;

4)
    read -p "Enter Report ID to delete: " delid
    rm -f "$REPORT_DIR/report_$delid.txt"
    sed -i "/$delid/d" "$DB_FILE"
    echo "Report Deleted!"
    read -p "Press Enter to continue..."
;;

5)
    exit
;;

*)
    echo "Invalid Option!"
    sleep 2
;;

esac
done
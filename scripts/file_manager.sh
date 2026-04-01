#!/bin/bash
mkdir -p logs
File_log="logs/file_manager.log"

#Predefined the commands and filename from arguments

FUNCTION=$1
FILENAME=$2
RENAME=$3

#using the switch/case statement
#
case $FUNCTION in 
	"create")
		if [ -f "$FILENAME" ]; then
			echo "File '$FILENAME' already exist." | tee -a "$File_log" # the 'tee' helps to display on the terminal screen and write to the log at thesame time
		       #Flag '-a' appends to the existing file this prevents overriding the file contents
		else
			touch "$FILENAME" #create a new file
			echo "$(date):Created File '$FILENAME')" >> "$File_log"
			echo "File '$FILENAME' created successfully"
		fi
		;;


	"delete")
		if [ -f "$FILENAME" ]; then
			rm "$FILENAME"
			echo "$(date): Deleted File '$FILENAME' " >> "$File_log"			echo " File '$FILENAME' was deleted successfully"
		else
			echo "File '$FILENAME' cannot be found!"
		fi
		;;

	"list")
		echo "Listing the contents"
		ls -F
		echo "$(date): Listing directory contents logged" >> "$FILE_log"

		;;

	"rename")
		if [ -f '$FILENAME' ]; then
			mv "$FILENAME" "$RENAME"
			echo "$(date): Renamed '$FILENAME' to '$RENAME'" >> "$File_log"
			echo "Renamed '$FILENAME' to '$RENAME'."
		else
			echo "File '$FILENAME' is not found"
		fi

		;;


	*)# default condition
		echo "Usage: $0 {create|delete|list|rename} [filename] [newname]
		;;
esac


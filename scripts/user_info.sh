#!/bin/bash
mkdir -p logs
echo "User registration"

#Asking for the user's name
#
echo "Welcome to my first bash assignments at TS DevOps Training"
echo "Let's get to know you and take your information, Thank you!"

while true; do
        read -p "What is your name?" name
        #ensure name is not empty
	if [ -z "$name" ]; then
		echo "Name cannot be empty"
        
	  #To ensure that user enter a valid name using RegEx
        elif [[ ! "$name" =~ ^[a-zA-Z[:space:]]+$ ]]; then
                echo "Invalid input, name can only be letters"

        else
                break    
        fi
done


#Asking for the user's age
#
#and validating the user's input
while true; do
	read -p "How old are you?" age
	if [[ "$age" =~ ^[0-9]+$ ]]; then #Using a RegEx  for validating user's input
		break
	else
		echo "Age must be in number"	
	fi
done
#
#Here to categorize the age
#
if [ "$age" -lt 18 ]; then
	category="Minor"
elif [ "$age" -le 65 ]; then
	category="Adult"
else
	category="Senior"
fi

#Asking for the user's country
#
while true; do
      	read -p "What is your nationality?" country
	#To ensure that country is not empty using flag -z by checkin the lenght of the user's input is not zero
	#
        if [[ -z "$country" ]]; then
                echo "Country cannot be empty"
	
	#To ensure that user enter a valid country name using RegEx
	elif [[ ! "$country" =~ ^[a-zA-Z[:space:]]+$ ]]; then
		echo "Invalid input, country can only be letters"

        else
                break    
        fi
done
{
	echo "The date created: $(date)"
	echo "Enchantee!, Nice to meet you!  $name"
	echo "Below are your details"
	echo "Name: $name "
	echo "Age: $age and you are $category "
	echo "Country: $country"
} >> logs/user_info.log

echo "Your details have successfully saved in the logs folder"

#!/bin/bash

checkingPrime(){

	read -p "Enter a number for prime checking: " num
	if [ $num -lt 2 ]; then
		echo "$num is not a prime number"
		return
	fi

	for((i=2; i*i<=num; i++)); do
		if [ $((num % i)) -eq 0 ]; then
			echo "$num is not a prime number"
			return
		fi
	done

	echo "$num is a prime number"

}


leapchecker(){

	read -p "Enter a year to check: " year
	if [ $((year % 400)) -eq 0 ]; then
		echo "$year is a leap year"
	elif [ $((year % 100)) -eq 0 ]; then
		echo "$year is not a leap year"
	elif [ $((year % 4)) -eq 0 ]; then
		echo "$year is a leap year"
	else
		echo "$year is not a leap year"
	fi
}


sumseriessummation(){
	read -p "Enter a number for sum checking: " n

	summation=$(( n * (n + 1) / 2 ))
	echo "The summation of the series from 1 to $n is : $summation"

}



while true; do
	echo -e "\n\n\t\t*******************\t\t"
	echo -e "\t\t--------Menu-------\t\t"
	echo -e "\t\t********************\t\t"
	echo -e "\t\t\t1. Prime"
	echo -e "\t\t\t2. Leap Year"
	echo -e "\t\t\t3. Printing Sum series (1 - n)"

	echo -e "\t\t\t0. Exit\n"

	read -p "Enter a option to choose (0-3) :" c

	case $c in
		1) checkingPrime ;;
		2) leapchecker ;;
		3) sumseriessummation ;;
		0) echo "Exiting...";
			exit 0 ;;
		*) echo "Invalid Choice , try again" ;;
	esac
done

#!/bin/bash

i="y"

while [ "$i" == "y" ]
do
    echo "Enter the first number:"
    read a

    echo "Enter the second number:"
    read b

    echo "1. Addition"
    echo "2. Subtraction"
    echo "3. Division"
    echo "4. Multiplication"
    echo "Choose your option:"
    read opt

    case $opt in
        1)
            sum=$((a + b))
            echo "Sum: $sum"
            ;;
        2)
            sum=$((a - b))
            echo "Difference: $sum"
            ;;
        3)
            if [ "$b" -eq 0 ]; then
                echo "Error: Division by zero not allowed."
            else
                sum=$(echo "scale=2; $a / $b" | bc)
                echo "Division: $sum"
            fi
            ;;
        4)
            sum=$((a * b))
            echo "Product: $sum"
            ;;
        *)
            echo "Invalid option"
            ;;
    esac

    echo "Do you want to continue? (y/n)"
    read i
done


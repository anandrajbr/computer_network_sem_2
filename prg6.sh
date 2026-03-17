
#!/bin/bash

echo "enter the number:"
read a

i=2
f=0

while [ $i -lt $a ]
do
    s=$((a % i))

    if [ $s -eq 0 ]
    then 
        f=1 
        break 
    fi

    i=$((i + 1))
done

if [ $f -eq 1 ]
then
    echo "not prime"
else
    echo "prime number"
fi


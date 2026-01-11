#!/bin/bash
# SHEBANG MUST BE 1ST LINE! source: me

# for fruit in {"apple", "orange", "watermelon", "grape", "pear"}; 
# above line prints braces AND commas!!

for fruit in apple orange watermelon grape pear
do
echo $fruit
done

num_list=(1 2 3 4 5)
for all_numbers in "${num_list[@]}";
do
echo $all_numbers
done

veggie_list=("tomato" "lettuce" "carrot" "cabbage" "onion" "pickle" "olive" "mushroom")
for veggie in "${veggie_list[@]}";
do
echo $veggie
done


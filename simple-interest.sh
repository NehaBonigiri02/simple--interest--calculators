#!/bin/bash
# Simple Interest Calculator
# Formula: SI = (Principal * Rate * Time) / 100

echo "=== Simple Interest Calculator ==="

read -p "Enter the principal amount: " principal
read -p "Enter the rate of interest (% per year): " rate
read -p "Enter the time period (in years): " time

si=$(echo "scale=2; ($principal * $rate * $time) / 100" | bc)
total=$(echo "scale=2; $principal + $si" | bc)

echo "-----------------------------------"
echo "Principal      : $principal"
echo "Rate of Interest: $rate%"
echo "Time Period    : $time years"
echo "Simple Interest: $si"
echo "Total Amount   : $total"

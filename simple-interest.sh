#!/usr/bin/env bash
# simple-interest.sh - calculate simple interest

if [ "$#" -ne 3 ]; then
  echo "Usage: ./simple-interest.sh <principal> <rate> <time>"
  exit 1
fi

P=$1
R=$2
T=$3

SI=$(awk -v p="$P" -v r="$R" -v t="$T" 'BEGIN{printf "%.2f", p*r*t/100}')
total=$(awk -v p="$P" -v si="$SI" 'BEGIN{printf "%.2f", p+si}')

echo "Principal: $P"
echo "Rate: $R%"
echo "Time: $T years"
echo "Simple Interest: $SI"
echo "Total Amount: $total"

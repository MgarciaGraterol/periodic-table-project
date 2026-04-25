#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"
if [[ -z $1 ]]; then
  echo "Please provide an element as an argument."
else
  if [[ $1 =~ ^[0-9]+$ ]]; then
    WHERE="elements.atomic_number = $1"
  else
    WHERE="symbol = '$1' OR name = '$1'"
  fi
  DATA=$($PSQL "SELECT atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements JOIN properties USING(atomic_number) JOIN types USING(type_id) WHERE $WHERE")
  if [[ -z $DATA ]]; then
    echo "I could not find that element in the database."
  else
    echo "$DATA" | while IFS="|" read ID NAME SYM TYPE MASS MELT BOIL
    do
      echo "The element with atomic number $ID is $NAME ($SYM). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
    done
  fi
fi
# 1
# 2
# 3
# 4

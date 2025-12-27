#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.
#Insert into teams table
awk "NR>1" games.csv | cat | while IFS=',' read year round winner opponent winner_goals opponent_goals
do
  #Check winner
  check_winner=$($PSQL "SELECT name FROM teams WHERE name='$winner'")
  if [[ -z "$check_winner" ]]
  then
    $PSQL "INSERT INTO teams(name) VALUES('$winner')"
  fi
  #Check opponent
  check_opponent=$($PSQL "SELECT name FROM teams WHERE name='$opponent'")
  if [[ -z "$check_opponent" ]]
  then
    $PSQL "INSERT INTO teams(name) VALUES('$opponent')"
  fi
done
#Insert into games table
awk "NR>1" games.csv | cat | while IFS=',' read year round winner opponent winner_goals opponent_goals
do
  #Get winner_id
  win_team=$($PSQL "SELECT team_id FROM teams WHERE name='$winner'")
  #Get opponent_id
  opponent_team=$($PSQL "SELECT team_id FROM teams WHERE name='$opponent'")
  $PSQL "INSERT INTO games(year,round,winner_goals,opponent_goals,winner_id,opponent_id) VALUES($year,'$round',$winner_goals,$opponent_goals,$win_team,$opponent_team)"
done
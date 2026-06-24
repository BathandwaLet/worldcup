#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.
# year,round,winner,opponent,winner_goals,opponent_goals
#insert teams first
cat games.csv | while IFS=',' read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  #Deal with the years first
  if [[ $YEAR != year ]]
  then
    # winning team first
    WINNERS=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")
    #if not
    if [[ -z $WINNERS ]]
    then
      INSERT_TEAM=$($PSQL "INSERT INTO teams(name) VALUES('$WINNER')")
    fi

    # opponents next
    OPPONENTS=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")
    #if not
    if [[ -z $OPPONENTS ]]
    then
      INSERT_TEAM=$($PSQL "INSERT INTO teams(name) VALUES('$OPPONENT')")
    fi

    WINNER_ID=$($PSQL"SELECT team_id FROM teams WHERE name='$WINNER'")
    OPPONENT_ID=$($PSQL"SELECT team_id FROM teams WHERE name='$OPPONENT'")

    INSERT_GAMES=$($PSQL"INSERT INTO games(year,round,winner_id,opponent_id,winner_goals,opponent_goals) VALUES($YEAR, '$ROUND', $WINNER_ID, $OPPONENT_ID, $WINNER_GOALS, $OPPONENT_GOALS)")
  fi
done
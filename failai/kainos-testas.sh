#!/usr/bin/env bash


PASS=0
FAIL=0

#tikrina be argumento

KODAS=0
TEST=$(./kaina.sh 2>/dev/null)
KODAS=$?

if [[ $KODAS -eq 2 ]]; then
	echo "✅ be argumentu teisingai, kodas: $KODAS"
	(( PASS ++ ))
else
	echo "❌ be argumentu neteisingai, kodas: $KODAS"
	(( FAIL++ ))
fi


#tikrina 0min

TEST=$(./kaina.sh 0)

if [[ $TEST -eq 0 ]]; then
	echo "✅ 0min: $TEST"
	(( PASS ++ ))
else
	echo "❌ 0min: laukta 0, gauta $TEST"
	(( FAIL++ ))
fi


#tikrina 30min

TEST=$(./kaina.sh 30)

if [[ $TEST -eq 0 ]]; then
	echo "✅ 30min: $TEST"
	(( PASS ++ ))
else
	echo "❌ 30min: laukta 0, gauta $TEST"
	(( FAIL++ ))
fi


#tikrina 31min

TEST=$(./kaina.sh 31)

if [[ $TEST -eq 2 ]]; then
	echo "✅ 31min: $TEST"
	(( PASS ++ ))
else
	echo "❌ 31min: laukta 2, gauta $TEST"
	(( FAIL++ ))
fi


#tikrina 120min

TEST=$(./kaina.sh 120)

if [[ $TEST -eq 2 ]]; then
	echo "✅ 120min: $TEST"
	(( PASS ++ ))
else
	echo "❌ 120min: laukta 2, gauta $TEST"
	(( FAIL++ ))
fi


#tikrina 121min

TEST=$(./kaina.sh 121)

if [[ $TEST -eq 5 ]]; then
	echo "✅ 121min: $TEST"
	(( PASS ++ ))
else
	echo "❌ 121min: laukta 5, gauta $TEST"
	(( FAIL++ ))
fi

#jeigu nors vienas testas nepraeina isveda klaidos koda
if [[ $FAIL -eq 0 ]]; then
	echo "Kainos patikros pavyko"
	exit 0
else
	exit 1
fi

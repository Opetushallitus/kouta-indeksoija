#!/usr/bin/env bash
echo "Checking for confusing dependencies..."
# Jos riippuvuuksien resoluutio epäonnistuu (esim. puuttuva GITHUB_TOKEN), tarkistus ei saa mennä läpi.
if ! tree=$(lein deps :tree 2>&1); then
    echo "$tree"
    echo "lein deps :tree failed, could not check for confusing dependencies."
    exit 1
fi
output=$(echo "$tree" | sed -n '/confusing dependencies/,$p')
if [ -n "$output" ]; then
    echo "$output"
    exit 1
else
    echo "No confusing dependencies found."
fi

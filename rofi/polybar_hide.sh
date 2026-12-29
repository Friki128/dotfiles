#!/bin/bash

pid=$(pgrep -x polybar)
hook="$1"
echo "test"
if [ -n "$pid" ]; then
  if [ "$hook" = "1" ]; then
    	echo "Show"
	xdo hide -n polybar
  elif [ "$hook" = "2" ]; then
    	echo "hide"
	xdo show -n polybar
  fi
fi

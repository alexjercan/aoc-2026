#!/usr/bin/env bash
set +o errexit
set +o pipefail
set +o nounset

usage() {
    echo "Usage: $0 [-h | --help] [--year <year>] <day>"
    echo
    echo "Options:"
    echo "  -h, --help      Show this help message and exit."
    echo "  --year <year>   Choose the year to download the input for; default 2025."
    echo "  day             Download the given day."
    echo
    echo "Environment:"
    echo "  AOC_SESSION=... The Set-Cookie from the AoC Website"
}

day=0
year=2026
while [[ $# -gt 0 ]]; do
    case "$1" in
        -h|--help)
            usage
            exit 0
            ;;
        --year)
            if [ -z "$2" ]; then
                echo "$1"
                echo "$2"
                usage
                exit 1
            fi
            year="$2"
            shift
            shift
            ;;
        *)
            day="$1"
            shift
            ;;
    esac
done

if [ -z "$day" ]; then
    usage
    exit 1
fi

if [ -z "$AOC_SESSION" ]; then
    usage
    exit 1
fi

mkdir -p input
filename=input/day$(printf "%02d" "$day").input

curl -sS -o "$filename" -b "session=$AOC_SESSION" https://adventofcode.com/"$year"/day/"$day"/input

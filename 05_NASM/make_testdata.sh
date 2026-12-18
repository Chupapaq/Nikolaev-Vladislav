#!/bin/sh
set -eu
SIG='\272\255\360\015\126\061\122'
mkdir -p testdata/sub extra
if [ -f testdata/noaccess.bin ]; then chmod 600 testdata/noaccess.bin; fi
printf 'Hello, world!\n' > testdata/clean.txt
head -c 10000 /dev/urandom > testdata/random.bin
: > testdata/empty.bin
printf '\272\255\360\015\126\061' > testdata/partial.bin
printf "$SIG" > testdata/exact.bin
{ head -c 5000 /dev/zero; printf "$SIG"; head -c 100 /dev/zero; } > testdata/infected.bin
printf "xx\272\255$SIG" > testdata/tricky.bin
printf "$SIG" > testdata/noaccess.bin
chmod 000 testdata/noaccess.bin
printf "$SIG" > testdata/sub/hidden.bin
printf "$SIG$SIG--$SIG" > extra/multi.bin
echo "Test data created in ./testdata"

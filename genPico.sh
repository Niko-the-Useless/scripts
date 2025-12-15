#!/bin/zsh
NAME=$1
BOARD=$2

if [ -z "$NAME" ]; then
  echo "needs project name"
  exit 1
fi

mkdir $NAME
cd $NAME
mkdir lib

echo "cmake_minimum_required(VERSION 3.13...3.27)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
set(PICO_SDK_PATH=\"/home/niko/projects/pico/pico-sdk\")
include(pico_sdk_import.cmake)
project($NAME C CXX ASM)
pico_sdk_init()
add_executable($NAME $NAME.c)
link_directories(lib)
target_link_libraries($NAME pico_stdlib)
pico_add_extra_outputs($NAME)" >CMakeLists.txt

cp /home/niko/projects/pico/pico-sdk/external/pico_sdk_import.cmake .

echo "#include <pico/stdlib.h>">$NAME.c
if [ -z "$BOARD" ]; then
  echo "building for pico"
  cmake -S . -B build
else
  echo "building for $BOARD"
  cmake -S . -B build -DPICO_BOARD=$BOARD
fi

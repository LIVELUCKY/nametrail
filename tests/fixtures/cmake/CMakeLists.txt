cmake_minimum_required(VERSION 3.20)
project(books)

set(BOOK_SOURCES main.cpp)
option(BOOK_TESTS "Build the tests" ON)

function(add_book name)
  add_library(${name} STATIC book.cpp)
endfunction()

macro(log_book)
  message("book")
endmacro()

add_executable(book_app ${BOOK_SOURCES})
target_link_libraries(book_app PRIVATE book_core)
add_book(book_core)

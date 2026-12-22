-module(book_store).
-behaviour(gen_server).
-export([fetch/1]).

-define(TIMEOUT, 5000).
-record(book, {id, title}).
-type id() :: integer().

fetch(Id) ->
    helper(Id),
    lists:map(fun decode/1, [Id]).

helper(0) -> ok;
helper(_) -> error.

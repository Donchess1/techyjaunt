// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.28;


contract to_do {
    struct Todo {
                    string actions;
                    bool done;
                }
    mapping(address => Todo[]) private todos;

    function create_todo (string calldata _actions) external{
        Todo[msg.sender].push(Todo({actions = _actions;
        done = false;
        }));
    }

    function view_todo() external view returns (Todo[] memory) {
        return Todo[msg.sender];
    }

    function mark_done(uint _index) external {
        require(_index < todos[msg.sender].length, "Invalid index");
        todos[msg.sender][_index].done = true;
    }

//    With the use of an example, explain the difference between a struct and a mapping.
//Struct is used to create an array of dictionaries (values:keys) e.g. creation of todo objects
//while mapping is used to tag two data types for easy referencing e.g. linking a todo list to individual users
}
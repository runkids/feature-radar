# Route, Then Load

## Context
Six separate skills shared instructions through a sibling directory. Users could not remember the names, and a skill installed alone was missing files.

## Pattern
Use one skill whose main file only decides the route. Keep each workflow in its own reference file inside the same skill directory, and read it after the route is known.

## Why It Matters
New workflows can be added without a new name to remember or a longer main file. Everything a workflow needs is installed with it.

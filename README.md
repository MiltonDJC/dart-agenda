# dart-agenda

## Description

This is a project I used to learn and reinforce dart fundamentals (null-safety, basic data types, data structures and functions). Additionally, I experimented with  unit testing for the first time using `test` package.

## Requirements
* Dart SDK installed (>=3.0.0)


## How to run?
1. Clone the project into your workspace.
2. Open the terminal and navigate to the project folder:

```bash
cd dart_agenda
```

3. Run:
```bash
dart run
```
## How to test?
1. Staying at `dart_agenda` path.
3. Run:
```bash
dart test
```
## Example uses
### Add a new task:
```bash 
# (user input)
Task/Event name: flutter

# (system prompt)
Type 'pending' or 'completed'. 

# (user input)
Task state: pending

# (system prompt)
Task/Event successfully added
```
### Show all tasks:
```bash
# (system prompt)
1. dart => complete
2. flutter => pending
3. study maths => completed
```
### Change task state:
```bash
# (user input)
Task/Event name that you want to change its state: flutter

# (system prompt)
Type 'pending' or 'completed'

# (user input)
New State: completed

# (system prompt)
Successful change.
```

### Remove task:
```bash
# (user input)
Write the name of the task/event you want to remove: flutter

# (system prompt)
Task/Event successfully removed.
```

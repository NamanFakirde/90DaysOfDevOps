# Day 21 – Shell Scripting Cheat Sheet: Build Your Own Reference Guide

# Quick Reference Table

| Topic | Key Syntax | Example |
|-------|-----------|---------|
| Make Executable | `chmod +x file` | `chmod +x file.log` |
| Run script | `./script.sh` | `./log_analyzer.sh` | 
| Comment | `# comment` | `echo "Hi" # inline comment` |
| Read Input | `read VAR` | `read USER` | 
| File Test | `[ -f file ]` | `[ -d /home ]` |
| Variable | `VAR="value"` | `NAME="DevOps"` |
| Argument | `$1`, `$2` | `./script.sh arg1` |
| If | `if [ condition ]; then [body] fi` | `if [ -f file.txt ]; then echo "File exist" fi` |
| For loop | `for i in list; do [body] done` | `for i in 1 2 3; do echo $1 done` |
| For loop (C-type) | `for ((i=1;i<=3;i++))`  |  `for ((i=1;i<=3;i++)); do touch f$i; done` |
| Until | `until [ condition ] do .. done` | `until [ $i -eq 5 ] do echo $i ((i++)) done` |
| Function | `name() { ... }` | `greet() { echo "Hi"; }` |
| Grep | `grep pattern file` | `grep -i "error" log.txt` |
| Awk | `awk '{print $1}' file` | `awk -F: '{print $1}' /etc/passwd` |
| Sed | `sed 's/old/new/g' file` | `sed -i 's/foo/bar/g' config.txt` |
| Case | `case variable in a);; b);; *);; esac` | `case $num in a);; b);; *);; esac` |
| Sort | `sort file` | `sort -n log.txt` |
| Tr | `tr option [set1] [set2] < file` | `tr [a-z] [A-Z] < file` |
| Wc | `wc option file` | `wc -wcl log.txt` |
| Head | `head -n file` | `head -10 log.txt` |
| Tail | `tail -n file` | `tail -10 log.txt` |

--- 

# Task 1: Basics

## 1. Shebang (`#!/bin/bash`) — what it does and why it matters
- It is a character sequence written at the very beginning of a script file.
- It explicitly tells the OS which program to use to read and execute the rest of the script.
- If it is not specified than `/bin/sh` the default interpreter will be used.
- **Example:**
    ```bash
    #!/bin/bash
    echo "Hello Everyone"
    ```
## 2. Running a script — `chmod +x`, `./script.sh`, `bash script.sh`
- **chmod +x script.sh**: This is used to give executable permission to the file.
- **./scripts**: Execute a script.
- **bash scripts**: Run the script directly with bash, ignoring shebang.

## 3. Comments — single line (`#`) and inline
- comments are notes that you add to explain what your code does.The script ignores comments,but they are essential for making scripts easier to read and  maintain for yourself and others.

- **Single-line comments start with #. Inline comments come after a command.**
- **Exmaple**:
    ```bash
    # This is a single-line comment
    echo "Hello"  # This prints Hello (Inline comment)
    ```

## 4. Variables — declaring, using, and quoting (`$VAR`, `"$VAR"`, `'$VAR'`)
- **Declaring**: Store a value in a name (no spaces around =)
- **Example**: 
    ```bash
        NAME="NAMAN"
    ```
- **Using**: Add `$` before the variable name to get its value.
- **Example**:
    ```bash
    echo $NAME      # Prints NAMAN
    ```
- **Quoting**:
 - **Double quotes " "**: Variable is replaced with its value.
    ```bash
    echo "Hello $NAME"   # Prints Hello NAMAN
    ```
 - **Single quotes ' '** : Variable is not replaced.
    ```bash
    echo 'Hello $NAME'   # Prints Hello $NAME as it is
    ```

## 5. Reading user input — `read`
- The read command reads user input and stores it in a variable to use it later.
- **Example**:
    ```bash   
    read -p "Enter your name:" NAME      # Enter your name: Naman
    echo "Hello, $NAME"                  # Hello Naman
    ```

## 6. Command-line arguments — `$0`, `$1`, `$#`, `$@`, `$?`
- Command-line arguments are info passed to script directly without asking for input later.
- **$0**: script name itself is 0th argument. 
- **$1**: first argument to the script.
- **$#**: total number of argument to the script.
- **$@**: print all arguments.
- **$?**: last command exit status.
- **Example:**
    ```bash
    > ./script.sh Naman DevOps 

        echo "What you are running:" $0         # scripts
        echo "Name:" $1                         # Naman
        echo "How many arguments:" $#           # 2 
        echo "What arguments:" $@               # Naman DevOps
        ls /DevOps                              
        echo $?                                 # 0 (success); 2 (failed)
    ```

---

# Task 2: Operators and Conditionals

## 1. String comparisons — `=`, `!=`, `-z`, `-n`
- **=** : Chech if string is exactly same.
- **!=** : Check if string is not equal.
- **-z** : Check if string is empty
- **-n** : Check if string is not empty.
- **Example:**
    ```bash
        a="Hello"
        b="Hello"

        # "=' operation
        if [ "$a" = "$b" ];then
            echo "Both strings are equal"
        fi

        # "!=" operation
        if [ "$a" != "$b" ];then
            echo "Both strings are not equal: $?"   # This will give FALSE as pt
        fi

        # "-z" operation
        if [ "$a" -z "$b" ];then
            echo "Both strings are not empty $?"    # This will give FALSE as output
        fi

        # "-n operation"
        if [ "$a" -n "$b" ];then
            echo "$?"                               # This will give TRUE as output
        fi
    ```

## 2. Integer comparisons — `-eq`, `-ne`, `-lt`, `-gt`, `-le`, `-ge`
- **-eq** : Check if integers are exactly same.
- **-ne** : Check if integers are not equal.
- **-lt** : Check if integers are less than other.
- **-gt** : Check if integers are greater than.
- **-le** : Check if integers are less than or equal.
- **-ge** : Check if integers are greater than or equal.
- **Example**:
    ```bash
    
    a=10
    b=20
    
    # -eq (Equal operator)
    if [ $1 -eq $2 ];then
        echo "True"
    else                                # Output: False
        echo "False"
    fi
    
    # -ne (Not qual operator)
    if [ $1 -ne $2 ];then
        echo "True"
    else                                # Output: True
        echo "False"
    fi
    
    # -lt (less than operator)
    if [ $1 -lt $2 ];then
        echo "True"
    else                                # Output: True
        echo "False"
    fi
    
    # -gt (greater than operator)
    if [ $1 -gt $2 ];then
        echo "True"
    else                                # Output: False
        echo "False"
    fi
    
    # -le (less than or Equal operator)
    if [ $1 -le $2 ];then
        echo "True"
    else                                # Output: True
        echo "False"
    fi
    
    # -ge (greater than or Equal operator)
    if [ $1 -ge $2 ];then
        echo "True"
    else                                # Output: False
        echo "False"
    fi

    ```

## 3. File test operators — `-f`, `-d`, `-e`, `-r`, `-w`, `-x`, `-s`

- **-f** : If file exit and is a regular file.
- **-d** : If file exit and is a directory.
- **-e** : If file exit and is either a file or a directory.
- **-r** : If file exit and is readable
- **-w** : If file exit and is writable.
- **-x** : If file exit and is executable.
- **-s** : If file exit and is not empty i.e size greater than 0.
- **Example:**
    ```bash
    
    read -p "Enter File Name : " fname

    operators=("-f" "-d" "-e" "-r" "-w" "-x" "-s")
    
    for oprt in "${operators[@]}";do
        if [ $oprt $fname ];then
            echo "$oprt $? : True"
        else
            echo "$oprt $? : False"
        fi
    done

    Output:
    Enter File Name : chech.sh
    -f 0 : True
    -d 1 : False
    -e 0 : True
    -r 0 : True
    -w 0 : True
    -x 0 : True
    -s 0 : True
    ```

## 4. `if`, `elif`, `else` syntax
- `if`, `elif` and `else` is used when we have multiple conditions and print output accordingly.
- **Examlpe:**
    ```bash

    a=10
    b=20

    if [ "$1" -eq "$2" ];then
        echo "Equals"
    elif [ "$1" -lt "$2" ];then
        echo "Smaller"
    else
        echo "Greater"
    fi

    # Output:
    Smaller
    ```

## 5. Logical operators — `&&`, `||`, `!`
- **&&** : Runs the next command only if the first command is true.
- **||** : Runs the next command only if the first command is false.
- **!** : Reverses the exit status (0 becomes 1; non-zero becomes 0).
- **Example:**
    ```bash
    # Check if a file exists; print different messages for true/false
    [ -f "app.log" ] && echo "File found" || echo "File missing"
    ```

## 6. Case statements — `case ... esac`
- A case statement is a way to handle multiple conditions instead of using many if/elif blocks.
- **Syntax**:
    ```bash
    case $VARIABLE in
        pattern1)
            # Commands if VARIABLE matches pattern1
            ;;
        pattern2)
            # Commands if VARIABLE matches pattern2
            ;;
        *)
            # Default case (matches anything else)
            ;;
    esac
    ```
- **Example:**
    ```bash
    read -p "Choose from 1,2,3 : " num

    case $num in
            a)
                echo "You Entered 1"
                ;;
            b)
                echo "You Entered 2"
                ;;
            c)
                echo "You Entered 3"
                ;;
            *)
                echo "Invalid option"
                ;;
    esac

    Output:
    Choose from 1,2,3 : 1
    You chose 1

    Choose from 1,2,3 : 0
    Invalid option

---

# Task 3: Loops

## 1. `for` loop — list-based and C-style
- **Regular for loop** iterates over a list of items and **C-style loop** iterates over a numeric counter.
- **C-Style for loop** gives more flexibilty for iterations.
- **Example:**
    ```bash
    fruits=("Apple" "Orange" "Banana" "Watermelon" "Mango" "Musk Melon")
    echo "--- List Based Loop ---"
    for fruit in "${fruits[@]}";do
            echo "$fruit"
    done
    echo -e "\n--- C-style Loop ---"
    for(( i=0; i<=${#fruits[@]}; i++ ));do
            echo ${fruits[$i]}
    done

    OutPut:
    ./loop.sh 
    --- List Based Loop ---
    Apple
    Orange
    Banana
    Watermelon
    Mango
    Musk Melon

    --- C-style Loop ---
    Apple
    Orange
    Banana
    Watermelon
    Mango
    Musk Melon
    ```
## 2. `while` loop
- A **while loop** in a shell script repeatedly executes a block of commands as long as a specified condition evaluates to true.
- **Example:**
    ```bash
    i=5
    while [ $i -gt 0 ]
    do
            echo "$i"
            ((i--))
    done

    Output:
    5
    4
    3
    2
    1
    ```
## 3. `until` loop
- An **until loop** in a shell script repeatedly executes a block of commands as long as a given condition evaluates to false.
- **Example:**
    ```bash
    i=1

    until [ $i -eq 3 ]
    do
        echo $i
        ((i++))
    done

    Output:
    1
    2
    3
    ```
## 4. Loop control — `break`, `continue`
- In shell scripting, **break** exits a loop immediately, while **continue** skips the rest of the current iteration and jumps to the next one.
- **Example:**
    ```bash
    read -p "Enter any num between 1-20 : " n
    for(( i=$n; i<=20 ; i++ ));do
            if [[ $i -le 0 || $i -gt 20 ]]; then
                    echo "Breaking loop: $i not between 1-20" 
                    break;
            fi
            if (( $i%2==0 ));then
                    echo "$i = Even"
                    continue;
            fi
            echo "$i = Odd"
    done

    OutPut:
    Enter any num between 1-20 : 0
    Breaking loop: 0 not between 1-20

    Enter any num between 1-20 : 16
    16 = Even
    17 = Odd
    18 = Even
    19 = Odd
    20 = Even
    ```
## 5. Looping over files — `for file in *.log`
- This will print every file ending with `.log` extension.
- **Example:**
    ```bash
    for file in *.log;do
            echo "$file"
    done
    ```

## 6. Looping over command output — `while read line`
- **Example:**
    ```bash
    cat create_user.sh | while read line;do
    echo "$line"
    done;
    ```
---

# Task 4: Functions

## 1. Defining a function — `function_name() { ... }`
- A function groups a block of reusable code under a single name. You must define a function before you call it in your script.
- It is defined with function name with parentheses
## 2. Calling a function
- To run the function, simply write its name without parentheses.
## 3. Passing arguments to functions — `$1`, `$2` inside functions
- Inside a function, positional parameters ($1, $2, $#, $@) refer to the arguments passed to the function, not the arguments passed to the main script.
## 4. Return values — `return` vs `echo`
- Unlike Python or C, Bash functions cannot return arbitrary data (like strings or large numbers) using the return keyword.
## 5. Local variables — `local`
- By default, all variables in Bash are ****global**—even if you create them inside a function. Use the local keyword to restrict a variable so it only exists inside that function and doesn't accidentally overwrite main script variables.
- **Example:**
    ```bash
    add() {                                                                     # function defining
        local name="Naman"                                                      # local variable
        echo "I am local variable : $name"
        echo -e "Arguments $1 , $2 "                                            # $1 & $2 arguments passed to function
        echo -e "Addition : "$(( $1 + $2 )) 
        return 
    }

    a=1
    b=3
    add $a $b                                                                   # function call
    echo "I am local variable trying to access outside function : $name"        # local variable trying to access outside
    echo "Function return : $? "

    Output:
    I am local variable : Afroz
    Arguments 1 , 3 
    Addition : 4
    I am local variable trying to access outside function :                     # Local variable not accessible outside function
    Function return : 0 

    ```
---

# Task 5: Text Processing Commands

## 1. `grep` — search patterns, `-i`, `-r`, `-c`, `-n`, `-v`, `-E`
- **-i** : ignore case.(Search without caring if letters are uppercase or lowercase.)
- **-r** : recursive search in directories.
- **-c** : count matching lines.
- **-n** : show line numbers.
- **-v** : lines that don’t match.
- **-E** : extended regex
- **Example**:
    ```bash
    # Matches error, Error, ERROR
    grep -i "error" /var/log/syslog 

    # Search for “TODO” in all files under a project folder
    grep -r "TODO" /home/ubuntu/project

    # Count how many times “failed login” appears in auth logs
    grep -c "failed login" /var/log/auth.log

    # Find “sshd” in SSH config and show line numbers
    grep -n "sshd" /etc/ssh/sshd_config

    # Returns everything except lines containing INFO.
    grep -v "INFO" /var/log/syslog

    # Search for lines containing either “error” or “fail”
    grep -E "error|fail" /var/log/syslog

    ```

## 2. `awk` — print columns, field separator, patterns, `BEGIN/END`
- Process and extract text from files or input,especially by columns/fields.
- **Example**:
    ```bash
    # print columns: Extract and display specific columns from text.
    awk '{print $1, $2}' file
    awk '{print $1}' /etc/passwd
    
    # field separator: Specify a custom delimiter instead of default spaces/tabs.
    awk -F":" '{print $1, $3}' file
    awk -F":" '{print $1, $3}' /etc/passwd
    
    # patterns: Perform actions only on lines matching a pattern.
    awk '/pattern/ { action }' file
    awk '/root/ {print $1}' /etc/passwd
    
    # BEGIN/END: Execute actions before or after processing the file
    awk 'BEGIN { ... } { ... } END { ... }' file
    awk 'BEGIN {print "Users list:"} {print $1} END {print "Done"}' /etc/passwd
    ```


## 3. `sed` — substitution, delete lines, in-place edit
- To edit or transform text like replacing,deleting, or modifying lines.
- **Example**:
    ```bash
    # substitution: Substitute first match in a line
    sed 's/pattern/replacement/' file
    sed 's/error/ERROR/' file.txt
    
    # delete lines: Delete line 2.
    sed 'Nd' file
    sed '2d' file.txt

    # In-place edit: Modify the file directly instead of just printing output.
    sed -i 's/pattern/replacement/g' file
    sed -i 's/error/ERROR/g' file.txt
    ```


## 4. `cut` — extract columns by delimiter
- Extract specific columns or fields from text using a delimiter. 
- **-d** : specify the field delimiter.
- **-f** : specify the field/column number(s) to extract.


- **Example**:
    ```bash
    # Extract first column (username) from /etc/passwd
    cut -d ":" -f1 /etc/passwd
    ```

## 5. `sort` — alphabetical, numerical, reverse, unique
- Arrange lines in a file alphabetically,numerically,reverse,or remove duplicates
- **Example:**
    ```bash
    # alphabetical sort
    sort file.txt

    # numerical  sort
    sort -n file.txt

    # reverse sort
    sort -r file.txt

    # unique sort
    sort -u file.txt
    ```

## 6. `uniq` — deduplicate, count
- Removes consecutive duplicate lines,also count occurrences. 
- **Example:**
    ```bash
    # uniq works correctly for all duplicates only if input is sorted.
    sort file.txt | uniq          # remove all duplicates
    sort file.txt | uniq -c       # count occurrences
    uniq -u file.txt              # show only unique lines
    ```

## 7. `tr` — translate/delete characters
- Translates/deletes characters from input.
- translate : `tr [a-z] [A-Z] < sort.txt`
- delete : `tr -d a < sort.txt`
- **Example**:
    ```bash
        echo "hello"     | tr 'a-z' 'A-Z'   # convert to uppercase
        echo "hello 123" | tr -d '0-9'      # delete digits
    ```

## 8. `wc` — line/word/char count
- Provides counts for lines,words, or characters in a file.
- **Example**
    ```bash
        wc -l file.txt    # line count
        wc -w file.txt    # word count
        wc -c file.txt    # character count
    ```

## 9. `head` / `tail` — first/last N lines, follow mode
- Display the first or last N lines of a file; tail -f follows live updates.
- **Example**:
    ```bash
        head -n 5 file.txt                  # first 5 lines
        tail -n 5 file.txt                  # last 5 lines
    ```
---


# Task 6: Useful Patterns and One-Liners
- Find and delete files older than N days : `find . -mtime +4`
- Count lines in all `.log` files : `wc -l file.log`
- Replace a string across multiple files : `sed 's/hello/bye/g' *.txt`
- Check if a service is running : `systemctl status ssh`
- Monitor disk usage with alerts : `df -h | awk '$5>80'`
- Tail a log and filter for errors in real time : `tail -f file.log | grep -i "error"`

---

# Task 7: Error Handling and Debugging

## 1. Exit codes — `$?`, `exit 0`, `exit 1`
- **$?**: Stores a exit status of a last command,script or function.
- **exit 1**: Non-zero indicates failure or a specific error condition.
- **exit 0**: exit if Success
- **Example**:
    ```bash
    #!/bin/bash

    ls myfile.txt

    echo "Exit status of ls command: $?"

    if [ -f myfile.txt ]; then
        echo "File exists"
        exit 0
    else
        echo "File does not exist"
        exit 1
    fi
    ```

    | Command              | Meaning                               |
    | -------------------- | ------------------------------------- |
    | `ls myfile.txt`      | Tries to list the file                |
    | `$?`                 | Shows exit status of the last command |
    | `0`                  | Success (file exists)                 |
    | Non-zero (e.g., `2`) | Error (file does not exist)           |
    | `exit 0`             | Script ends successfully              |
    | `exit 1`             | Script ends with failure              |


## 2. `set -e` — exit on error
-  Exit immediately if a command fails
- **Example:** `set -e` `false` → script stops immediately

## 3. `set -u` — treat unset variables as error
- Error if using an unset variable
- **Example:** `set -u` `echo $name` → error if `name` is not set

## 4. `set -o pipefail` — catch errors in pipes
- Fail if any command in a pipeline fails
- **Example:** `set -o pipefail` `false \| true` → returns failure  

## 5. `set -x` — debug mode (trace execution)
- Debug mode (show commands before running)
- **Example:** `set -x` `echo "Hello"` → prints `+ echo Hello`     

## 6. Trap — `trap 'cleanup' EXIT`
- Run `cleanup` function when script exits
- **Example:** `trap 'cleanup' EXIT` `cleanup() { echo "Cleaning up..."; }` → runs on exit


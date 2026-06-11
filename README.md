# Simple Shell
As the name suggests, this is a simple shell implementation in C.

![Simple Shell Screenshot](artifacts/simplesh.png)


It supports basic shell commands such as `ls`, `cat`, `echo` and many more. Few shell builtins like `cd`, `export`, `source` are supported.


![Builtin source command](artifacts/builtin.png)


Shell redirects via `>` and `>>` are also supported. Though currently you can only redirect a command's output to another file, unlike in fully fledged shell where you can redirect stderr to stdout and vice versa.

Support for pipes is implemented, and you can have pipes of any length.

## Motivation
While reading **Operating Systems: Three Easy Pieces**, I decided to implement a simple shell in C to better understand how process creation and execution work. A shell is a good practice project because it forces you to interact with the *fork* and *exevc* system calls which are the fundamentals building blocks of process creation and execution.

## Build
### MacOS
Check if you have the readline library installed via Homebrew, or just install it directly
```shell
brew install readline
```

#### Compile & run
```shell
make
./shell
```

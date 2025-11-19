#import "lib.typ": project

#show: project.with(
  title: "软件名称 V1.0",
  line-spacing: 9.5pt,
  font-size: 10pt,
  top-edge: 5.6pt,
  font-family: ("Courier New", "SimSun"),
  stroke-padding: 5%,
  secondary-color: rgb("#555"),
  line-count: 50,
)

// You may remove all the contents above
// and put your codes in a single raw block.

=== Python
```python
# Hello World!
print("Hello World!")
```

\
=== Rust
```rust
// Hello World!
println!("Hello World!");
```

\
=== C
```c
// Hello World!
#include <stdio.h>
int main() {
  printf("Hello World!\n");
  return 0;
}
```

\
=== JavaScript
```javascript
// Hello World!
console.log("Hello World!");
```

\
=== TypeScript
```typescript
// Hello World!
const msg: string = "Hello World!";
console.log(msg);
```

\
=== Java
```java
// Hello World!
public class Main {
    public static void main(String[] args) {
        System.out.println("Hello World!");
    }
}
```

\
=== C++
```cpp
// Hello World!
#include <iostream>
int main() {
    std::cout << "Hello World!" << std::endl;
}
```

\
=== Go
```go
// Hello World!
package main
import "fmt"
func main() {
    fmt.Println("Hello World!")
}
```

\
=== Swift
```swift
// Hello World!
print("Hello World!")
```

\
=== Kotlin
```kotlin
// Hello World!
fun main() {
    println("Hello World!")
}
```

\
=== Haskell
```haskell
-- Hello World!
main = putStrLn "Hello World!"
```

\
=== OCaml
```ocaml
(* Hello World! *)
print_endline "Hello World!"
```

\
=== Erlang
```erlang
-module(hello).
-export([hello/0]).

% Hello World!
hello() ->
    io:format("Hello World!~n").
```

\
=== Elixir
```elixir
# Hello World!
IO.puts "Hello World!"
```

\
=== Lua
```lua
-- Hello World!
print("Hello World!")
```

\
=== PHP
```php
<?php
// Hello World!
echo "Hello World!";
```

\
=== Perl
```perl
# Hello World!
print "Hello World!\n";
```

\
=== Ruby
```ruby
# Hello World!
puts "Hello World!"
```

\
=== Brainfuck
```brainfuck
# Hello World!
++++++++++[>+++++++>++++++++++>+++>+<<<<-]>++.>+.+++++++..+++.>++.<<+++++++++++++++.>.+++.------.--------.>+.>.
```

\
=== Bash
```bash
# Hello World!
echo "Hello World!"
```

\
=== PowerShell
```powershell
# Hello World!
Write-Output "Hello World!"
```

\
=== Batch
```bat
@echo off
rem Hello World!
echo Hello World!
```

\
=== Fortran
```fortran
! Hello World!
program hello
  print *, "Hello World!"
end program hello
```

\
=== COBOL
```cobol
IDENTIFICATION DIVISION.
PROGRAM-ID. HELLO.
* Hello World!
PROCEDURE DIVISION.
    DISPLAY "Hello World!".
    STOP RUN.
```

\
=== Assembly (x86 Linux)
```asm
; Hello World!
section .data
    msg db "Hello World!", 0Ah
    len equ $ - msg

section .text
global _start

_start:
    mov eax, 4
    mov ebx, 1
    mov ecx, msg
    mov edx, len
    int 0x80

    mov eax, 1
    xor ebx, ebx
    int 0x80
```

\
=== APL
```apl
⍝ Hello World!
'Hello World!'
```

\
=== R
```r
# Hello World!
print("Hello World!")
```

\
=== MATLAB
```matlab
% Hello World!
disp("Hello World!")
```

\
=== SQL
```sql
-- Hello World!
SELECT 'Hello World!';
```

\
=== Forth
```forth
\ Hello World!
." Hello World!" CR
```

\
=== Scheme
```scheme
; Hello World!
(display "Hello World!") (newline)
```

\
=== Lorem ipsum
#lorem(1024)
// Single line comments start with two slashes.

package main
import "core:fmt"

x: i32 = 42  

// structs 
Person :: struct {
   name: string, 
   age: int, 
   height: f32,
}

// Enums 
Color :: enum {
   RED,
   GREEN,
   BLUE,
   YELLOW,
}

my_color := Color.RED

// add function 
add :: proc( a: int, b: int) -> (int, bool) {
  if b == 0 {
     return 0, false //Division by zero 
  }
     return a/b, true 
}

// divide function 
divide :: proc(a:int, b:int) -> (int, bool) {   
    if b == 0 {
       return 0, false        // Division by zero 
    }

    return a / b, true
}

// main function
main :: proc() {

  fmt.println("Hellope!")  
   
  person1 := Person{
     name = "Alice", 
     age = 30, 
     height = 5.6, 
  }
}

// using the procedure 
sum := add (5, 3)               //  8
quotient, ok := divide(10, 0)   //  0, false


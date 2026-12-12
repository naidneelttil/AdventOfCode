// Single line comments start with two slashes.

package main
import "core:fmt"
import "core:os"
import "core:strings"
import "core:sort"
import "core:strconv"
import "core:unicode/utf8"

distance:: proc( destination:int, position:int ) -> (int, int) {

	distance := destination - position
	if distance <= 0 { 
		distance = distance + 6
	
	}

    return distance, destination 
}

main :: proc() {
    //step one open file
     data, err := os.read_entire_file("actualinput.txt", context.allocator)
     if err != nil { return }     
     defer delete(data, context.allocator)

     // get the program and the inital position
     program := string(data) 
     position : int 
     destination : int 
     toAdd : int 
     total : int


     for i := 0; i < len(program)-1; i +=1 {

         destination = strings.index("roygbv",string([]u8{program[i]}))
         toAdd, position = distance(destination, position)      
	 total = total + toAdd
     }

	 fmt.printf("total %d \n", total)  
}

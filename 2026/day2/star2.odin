// Single line comments start with two slashes.

package main
import "core:fmt"
import "core:os"
import "core:strings"
import "core:sort"
import "core:slice"

import "core:strconv"
import "core:unicode/utf8"



distance:: proc( destination:int, position:int ) -> (int, int) {

	distance := destination - position
	if distance <= 0 { 
		distance = distance + 6
	
	}

    return distance, destination 
}

addup:: proc( sortedMap:^[dynamic]int, rangeStart:int, rangeEnd:int ) -> (int) {

     position : int 
     toAdd : int 
     total : int
 
     for i := rangeStart; i != rangeEnd; i +=1 {


         toAdd, position = distance(sortedMap[i], position)      
	 fmt.printf("distance %d destination %d \n", toAdd, position)  
	 total = total + toAdd
     }

     return total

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
     sortedMap : [dynamic]int
     defer delete(sortedMap) 


      for i := 0; i < len(program)-1; i +=1 {

         destination = strings.index("roygbv",string([]u8{program[i]}))
	 append( &sortedMap, destination)
     }

     slice.reverse_sort(sortedMap[:])
     for x in sortedMap{

         fmt.printf("%d \n", x) 
     }

     //find the zero range

     zeroRange := len(sortedMap) - 1
     fmt.printf("Zero Range  %d \n", zeroRange)  


     for zeroRange > 0  {
	 if sortedMap[zeroRange] != 0 {
	      zeroRange += 1
              break
	  }

	  zeroRange -= 1
     }

     fmt.printf("Zero Range  %d \n", zeroRange)  
   
     totalZero := addup( &sortedMap, zeroRange, len(sortedMap) ) 
     totalRest := addup( &sortedMap, 0, zeroRange )
     
     fmt.printf("Zero Range addup  %d \n", totalZero)  
     fmt.printf("total addup  %d \n", totalRest)  
    fmt.printf("total addup  %d \n", totalRest +totalZero)  
   

  



}

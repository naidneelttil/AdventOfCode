// Single line comments start with two slashes.

package main
import "core:fmt"
import "core:os"
import "core:strings"
import "core:sort"
import "core:strconv"

findLargest:: proc( ids: ^map[string]int) -> (string, int) {

   largeidkey : string 
   large1 : int

   for key, freq in ids  {       
       if freq > large1 { 
	     large1 = freq 
             largeidkey = key
       }
       
   } 

   return largeidkey, large1
}

findSmallest:: proc( ids: ^map[string]int) -> (string, int) {

   largeidkey : string 
   large1 := 1000

   for key, freq in ids  {       
       if freq < large1  { 
	     large1 = freq 
             largeidkey = key
       }
       
   } 

   return largeidkey, large1
}


// main function
main :: proc() {
   // map of ids
   ids : map[string]int
   ids = make( map[string]int )
   defer delete( ids )


   //step one open file
     data, err := os.read_entire_file("actualinput.txt", context.allocator)
     if err != nil { return }
     
     defer delete(data, context.allocator)

     it := string(data) 
     for num in strings.split_lines_iterator(&it) {

         num_of_ids, exists := ids[num]  
	 if exists {
               ids[num] =  num_of_ids + 1  
	    } else {  ids[num] = 1  }
     }


    large1: int
    large2: int
    large3: int 
    key1: string
    key2: string
    key3: string    
    key1, large1 = findSmallest(&ids)
    delete_key(&ids, key1)

    key2, large2 = findSmallest(&ids)
    delete_key(&ids, key2)
//    for key, value in ids {
//        fmt.printf("%s: %d\n", key, value)
//    }


    key3, large3 = findSmallest(&ids)

    key1int, ok :=  strconv.parse_int(key1)
    key2int, ok1 := strconv.parse_int(key2) 
    key3int, ok2 := strconv.parse_int(key3)   

    answer := key1int * key2int * key3int

    fmt.printf(" %s\n %s\n %s\n", key1, key2, key3)
    fmt.printf(" %d\n %d\n %d\n", large1, large2, large3)
    fmt.printf("answer is: %d",  answer) 


    fmt.printf("answer is: %d",  answer) 
    // find top 3, then multiply return answer	
}



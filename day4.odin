package day4 
import "core:fmt"
import "core:os"
import "core:strings"

cost :: proc(code: string) -> u64 {
  
}

main :: proc() {

  data, err := os.read_entire_file_from_path("day4-input.txt", context.allocator);
  if err != nil  {
      fmt.eprintln(err)
  } 
  defer delete(data)
 
  for line in strings.split_lines(string(data)) {
    fmt.println(line)
  }
}

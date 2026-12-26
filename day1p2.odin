package day1part2
import "core:fmt"

main :: proc() {
  arr : [4]u16 = {1, 2, 3 , 4} 
  for n in arr {
    fmt.println(n)
  }
}

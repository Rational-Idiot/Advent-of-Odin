package day4 
import "core:fmt"
import "core:os"
import "core:strings"

fits :: proc(code: string, size: int) -> bool{
  n := len(code)
  for i : = 0; i < n; i += 1 {
    for j := i; j < n; j += size {
      if code[i] != '?' &&
         code[j] != '?' &&
         code[i] != code[j] {
        return false
      }
    }
  }

  return true
}

main :: proc() {
  data, err := os.read_entire_file_from_path("day4-input.txt", context.allocator);
  if err != nil  {
      fmt.eprintln(err)
  } 
  defer delete(data)
  set := strings.trim(string(data), " \r\n")
 
  ans1, ans2 := 0, 0
  bigBoi := ""
  for line in strings.split_lines(set) {
    bigBoi, err = strings.concatenate({bigBoi, line})
    if err != nil {
      fmt.eprintln(err)
    }

    for i := 1; i <= len(line); i += 1 {
      if fits(line, i) {
        ans1 += i;
        break
      }
    }
  }

  for i := 1; i <= len(bigBoi); i += 1 {
    if fits(bigBoi, i) {
      ans2 = i;
      break
    }
  }

  fmt.println(ans1)
  fmt.println(ans2)
}

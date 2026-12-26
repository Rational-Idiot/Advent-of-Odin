package day1
import "core:strconv"
import "core:strings"
import "core:fmt"
import "core:os"

entry :: struct {
  val : u64,
  freq : u64
}

main :: proc() {
  data, err := os.read_entire_file_from_path("day1-input.txt", context.allocator);
  if err != nil  {
    fmt.eprintln(err)
  } 
  defer delete(data)
 

  mpp := make(map[u64]u64)
  it := string(data)
  for line in strings.split_lines_iterator(&it) {
    line := strings.trim_space(line)
    value, ok := strconv.parse_u64(line);
    if !ok {
      fmt.eprintln("fuck hogaya")
    }
    mpp[value] += 1 
  }

  top : [3]entry
  for n, f in mpp {
    for i in 0..<3 {
      if f > top[i].freq {
        for  j := 2 ; j > i ; j -= 1 {
          top[j] = top[j - 1]
        }

        top[i] = entry{n, f}
        break
      }
    }
  }

  bottom := [3]entry{
      {0, ~u64(0)},
      {0, ~u64(0)},
      {0, ~u64(0)},
  }
  for n, f in mpp {
    for i in 0..<3 {
        if f < bottom[i].freq {
            for j := 2; j > i; j -= 1 {
                bottom[j] = bottom[j - 1]
            }

            bottom[i] = entry{n, f}
            break
        }
    }
}

  // Answer of Part 1
  fmt.println(top[0].val*top[1].val*top[2].val)
  // Answer of Part 2
  fmt.println(bottom[0].val*bottom[1].val*bottom[2].val)
}

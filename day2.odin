package day2 
import "core:strings"
import "core:os"
import "core:fmt"

@(rodata)
waypoints: string = "roygbv"

mapping :: proc(w : rune) -> i64 {
  switch w {
    case 'r':
      return 0
    case 'o':
      return 1
    case 'y':
      return 2
    case 'g':
      return 3
    case 'b':
      return 4
    case 'v':
      return 5
  }

  return 100
}

main :: proc() {
  cur : rune = 'r'
  
  program, err := os.read_entire_file_from_path("day2-input.txt", context.allocator)
  if err != nil {
    fmt.eprintln("Cannot read file - ", err)
    return
  }
  defer delete(program)
  path := string(program)

  ans1: i64 = 0
  ans2: u64 = 0
  mpp: = make(map[rune]u64)

  for c in path {
    if !strings.contains_rune(waypoints, c) {
      continue
    }
    mpp[c] += 1
    delta := mapping(c) - mapping(cur)
    if delta <= 0 {
      delta += 6
    }

    ans1 += delta
    cur = c
  }

  for c, f in mpp {
    if strings.contains_rune(waypoints, c) {
      // For trips of type 'x' to 'x' which have 6 distance
      ans2 += (f - 1)*6
    }
  }

  // Answer for part 1
  fmt.println(ans1)
  // Since there are 6 waypoints so there will be 5 transition trips of type 'x' to 'y' (i.e rv)
  // We will always arrange them for max travel i.e 5 distance
  // Arranged as rrrrvvvbbbbgggyyoo for respective frequencies of the runes
  fmt.println(ans2 + 25)
}

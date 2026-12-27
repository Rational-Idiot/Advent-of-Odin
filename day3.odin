package day3 
import "core:strings"
import "core:fmt"
import "core:os"

main :: proc() {
  sqaure, err := os.read_entire_file_from_path("day3-input.txt", context.allocator)
  if err != nil {
    fmt.eprintln("Cannot read file - ", err)
    return
  }
  defer delete(sqaure)
  square := strings.trim_space(string(sqaure))
  grid := strings.split_lines(square)
  n := len(grid)
  
  // OOga Booga
  ans1: u64
  ans2: u64
  for i := 0; i < n; i += 1 {
    for j := 0; j < n; j += 1 {
      if grid[i][j] == '#' {
        for k := 1; j + k < n && i + k < n; k += 1 {
          if grid[i][j + k] == '#' &&
             grid[i + k][j] == '#' && 
             grid[i + k][j + k] == '#' {
            ans1 += 1
          }
        }
      }
    }
  }

  for i := 0; i < n; i += 1 {
    for j := 0; j < n; j += 1 {
      if grid[i][j] == '#' {
        for k := 1; i + k < n; k += 1 {
          for l := 1; l < k; l += 1 {
            if j+k-l < n && j+k-l >= 0 && j-l >= 0 && j+k-2*l >= 0 {
              if grid[i+l][j+k-l] == '#' &&
                 grid[i+k-l][j-l] == '#' &&
                 grid[i+k][j+k-2*l] == '#' {
                  ans2 += 1
                }
              }
            }
          }
        }
      }
    }

  fmt.println(ans1)
  fmt.println(ans2 + ans1)
}

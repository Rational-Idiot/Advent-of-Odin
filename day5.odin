package day5
import "core:container/queue"
import "core:sort"
import "core:strconv"
import "core:fmt"
import "core:os"
import "core:strings"

instruction :: enum {
  mul,
  replace,
  div,
  append,
  oct,
  bksp,
  // Does nothing to model atmost 3 instructions
  null
}

operation :: struct {
  ins : instruction,
  a, b : u8
}

operate :: proc(num: u64, op: operation) -> (u64, bool) {
  num := num
 switch op.ins {
  case .mul:
    num *=  u64(op.a)
  case .div:
    num /= u64(op.a)
  case .append:
    num = num * 10 + u64(op.a)
  case .bksp:
    num /= 10
  case .oct:
    o := fmt.aprintf("%o", num)
    n, _ := strconv.parse_u64(o)

    num = n
  case .replace:
    str := fmt.aprintf("%d", num)
    s, _ := strings.replace(str, fmt.aprintf("%d", op.a) , fmt.aprintf("%d", op.b), -1)
    n, _ := strconv.parse_u64(s)

    num = n
  case .null:
  }

  return num, num <= 9999
}

parse :: proc(raw: string) -> operation {
  n := len(raw)
  raw := raw[1:n - 2]
  
  if raw[0] == u8('*') {
    return operation{ins = .mul, a = raw[1] - '0'}
  } else if raw[0] == '/' {
    return operation{ins = .div, a = raw[1] - '0'}
  } else if raw[0] == 'o' {
    return operation{ins = .oct}
  } else if raw[0] == 'b' {
    return operation{ins = .bksp}
  } else if strings.contains(raw, "->") {
    return operation{ins = .replace, a = raw[0] - '0', b = raw[3] - '0'}
  } else {
    return operation{ins = .append, a = raw[0] - '0'}
  }
}

main :: proc() {
  data, err := os.read_entire_file_from_path("input/day5.txt", context.allocator);
  if err != nil  {
      fmt.eprintln(err)
  } 
  defer delete(data)
  
  instructions := strings.split_after(string(data), " ") 
  set: [dynamic]operation
  for inst in instructions{
    append(&set, parse(inst))
  }

  append(&set, operation{ins = .null})
  n := len(set)

  numbers := make(map[u64]struct{})
  defer delete_map(numbers)
  q: queue.Queue(u64)
  queue.init(&q)
  defer queue.destroy(&q)
  queue.push_back(&q, 0)
  for queue.len(q) > 0 {
    cur := queue.pop_front(&q)
    for op in set {
      next, ok := operate(cur, op)
      if !ok do continue

      if next not_in numbers {
        map_insert(&numbers, next, {}) 
        queue.push_back(&q, next)
      }
    }
  }

  ans :u64 = 0
  len := 0
  for k, v in numbers {
    ans += k
    len += 1
  }

  fmt.println(ans)
}

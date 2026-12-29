import mid
import other
import value { Value, Real }

fn f[T]() int { a := []Value{len: 2, init: if index > 0 { Value{} } else { Value{ n: 1 } }} b := [][]Value{len: 2, init: []Value{len: index + 1}} return a[1].n + b[1][1].n }

fn main() {
	other.touch()
	println(f[int]())
}

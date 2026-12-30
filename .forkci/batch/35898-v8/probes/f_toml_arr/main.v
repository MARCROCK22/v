import toml
import value { Value }

fn f[T]() int {
	a := []Value{len: 2}
	return a[1].n
}

fn main() {
	println(toml.parse_text('a = 1')!.value('a').int())
	println(f[int]())
}

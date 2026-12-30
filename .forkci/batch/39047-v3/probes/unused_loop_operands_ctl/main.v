comptime fn twice(x int) int {
	return x * 2
}

const doubled = twice(4)

type Value = []int | int

fn never_called[T]() int {
	mut n := 0
	$for v in T.variants {
		a := $zero(?v.typ)
		b := $zero(map[string]v.typ)
		c := $new([]v.typ)
		n += b.len + c.len
		_ := a
	}
	return n
}

fn main() {
	println(doubled)
	println(Value(1) is int)
}

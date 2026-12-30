@[generated]
module main

struct generic {
	n int
}

type Value = generic | int

fn id[T](x T) T {
	return x
}

fn number(v Value) int {
	if v is generic {
		return id(v).n
	}
	return -1
}

fn main() {
	println(number(generic{2}))
	println(number(3))
}

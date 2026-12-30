const size = 2

fn kind_of[A](_ A) string {
	return A.name
}

fn main() {
	a := [size]int{}
	println(kind_of(a))
}

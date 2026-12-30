const size = 2

struct Box[T] {
	value T
}

fn main() {
	a := [2]Box[int]{}
	println(typeof(a).name)
}

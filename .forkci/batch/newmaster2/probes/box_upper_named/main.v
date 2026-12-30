struct Thing {
	n int
}

struct Box[T] {
	v T
}

fn main() {
	println(Box[Thing]{ v: Thing{ n: 5 } }.v.n)
}

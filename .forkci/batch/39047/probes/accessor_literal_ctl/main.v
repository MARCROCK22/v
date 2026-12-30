struct Item {
	n int = 5
}

fn maybe() ?Item {
	return none
}

fn payload_n[T](_ T) int {
	x := typeof(maybe()).payload_type{}
	return x.n
}

fn main() {
	a := typeof(maybe()).payload_type{}
	println(a.n)
	println(payload_n('a'))
}

fn maybe() ?int {
	return none
}

fn main() {
	a := typeof(maybe()).payload_type{}
	println(a)
}

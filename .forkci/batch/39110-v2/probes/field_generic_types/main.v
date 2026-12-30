struct Own {
	generic_types int = 5
}

fn main() {
	println(Own{}.generic_types + 1)
}

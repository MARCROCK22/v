struct Own {
	name int = 5
}

fn opt() ?Own {
	return none
}

fn main() {
	println((opt() or { Own{} }).name + 1)
}

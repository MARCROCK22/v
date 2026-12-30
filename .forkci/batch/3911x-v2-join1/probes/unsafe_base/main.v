struct Own {
	name int = 5
}

fn main() {
	println((unsafe { Own{} }).name + 1)
}

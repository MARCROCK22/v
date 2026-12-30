struct Own {
	name int = 5
}

fn main() {
	println((match 1 {
		1 { Own{} }
		else { Own{ name: 1 } }
	}).name + 1)
}

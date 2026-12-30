struct Own {
	name int = 5
}

fn main() {
	println((if true { Own{} } else { Own{ name: 1 } }).name + 1)
}

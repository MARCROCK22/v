struct Own {
	name int = 5
}

fn main() {
	println({
		'a': Own{}.name + 1
	})
}

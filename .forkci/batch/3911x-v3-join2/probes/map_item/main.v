struct Own {
	name map[string]int = {
		'a': 1
	}
}

fn main() {
	println(Own{}.name['a'] + 1)
}

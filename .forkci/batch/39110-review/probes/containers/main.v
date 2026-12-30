struct Own {
	name  []int = [5, 6]
	items map[string]int = {
		'a': 7
	}
	fixed [2]int = [8, 9]!
}

fn main() {
	println(Own{}.name.len + 1)
	println(Own{}.name[1] + 1)
	println(Own{}.name[0..1].len + 1)
	println(Own{}.items['a'] + 1)
	println(Own{}.fixed[1] + 1)
	println(Own{}.fixed.len + 1)
	println(Own{}.name)
}

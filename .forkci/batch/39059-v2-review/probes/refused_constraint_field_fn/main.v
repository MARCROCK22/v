interface Named {
	name string
}

struct User {
	name string
}

fn longest[T Named](list ...T) string {
	mut best := list[0]
	for x in list {
		if x.name.len > best.name.len {
			best = x
		}
	}
	return best.name
}

fn main() {
	println(longest(1, 2))
}

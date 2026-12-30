struct Receiver {
	n int = 7
}

interface Named {
	name string
}

struct User {
	name string
}

fn (r Receiver) longest[T Named](list ...T) string {
	mut best := list[0]
	for x in list {
		if x.name.len > best.name.len {
			best = x
		}
	}
	return best.name
}

fn main() {
	r := Receiver{}
	println(r.longest[int](1, 2))
}

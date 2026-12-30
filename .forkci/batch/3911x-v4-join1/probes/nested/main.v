struct Own {
	name int = 5
}

struct Outer {
	inner Own
}

fn main() {
	println(Outer{}.inner.name + 1)
}

struct Own {
	name int = 5
}

struct Outer {
	Own
}

fn main() {
	println(Outer{}.name + 1)
}

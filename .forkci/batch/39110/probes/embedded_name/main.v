struct Own {
	name int = 5
}

struct Outer {
	Own
}

fn main() {
	println(Outer{}.Own.name + 1)
}

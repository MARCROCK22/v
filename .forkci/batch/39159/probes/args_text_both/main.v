import value

struct Box[T] {
	q T
}

struct Item {
	n int = 3
}

fn main() {
	println(Box[string]{ q: 'a' }.q)
	println(value.Box[string]{ v: 'b' }.v)
}

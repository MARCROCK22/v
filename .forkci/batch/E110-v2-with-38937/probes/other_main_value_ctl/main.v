fn first() int {
	return 3
}

struct Box {
	n fn () int = first
}

fn main() {
	other := fn () int {
		return 99
	}
	println(Box{}.n())
	println(other())
}

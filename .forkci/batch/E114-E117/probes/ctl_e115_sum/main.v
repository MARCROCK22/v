type Value = int | string

fn show(v ?Value) {
	if v != none {
		if v is int {
			println(v)
		}
	}
}

fn main() {
	show(Value(7))
}

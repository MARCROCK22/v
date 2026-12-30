type Value = int | string

const value = Value(5)

fn main() {
	match value {
		string { println(sizeof(value)) }
		int { println(sizeof(value) == sizeof(int)) }
	}
}

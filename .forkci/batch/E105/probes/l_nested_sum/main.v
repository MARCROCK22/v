type Inner = int | string
type Outer = Inner | bool

fn run(value Outer) {
	match value {
		bool { println(value) }
		Inner {
			match value {
				int { println(value + 1) }
				string { println(value.len) }
			}
		}
	}
}

fn main() {
	run(Inner('abc'))
}

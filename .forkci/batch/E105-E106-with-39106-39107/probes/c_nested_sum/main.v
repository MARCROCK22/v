type Inner = int | string
type Outer = Inner | bool

const value = Outer(Inner('abc'))

fn run() {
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
	run()
}

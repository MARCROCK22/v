type Value = int | string

fn run(value Value) {
	match value {
		int { println(value) }
		string {
			size := value.len
			println(size)
		}
	}
	x := Value(5)
	match x {
		string { println(x.len) }
		int { println(x + 1) }
	}
}

fn main() {
	run(Value('abc'))
}

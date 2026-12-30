type Value = int | string

const value = Value('abc')

fn run() {
	x := match value {
		int { value + 1 }
		string { value.len }
	} + match value {
		int { value + 2 }
		string { value.len * 2 }
	}
	println(x)
}

fn main() {
	run()
}

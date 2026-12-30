type Value = int | string

const value = Value('abc')

fn run() {
	x := match value {
		int { value + 1 }
		string { value.len }
	}
	println(x)
}

fn main() {
	run()
}

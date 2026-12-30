type Value = bool | int | rune | string

fn run(value Value) {
	x := match value {
		int, bool { 'number ${value}' }
		string, rune { 'text ${value}' }
	}
	println(x)
}

fn main() {
	run(Value('abc'))
}

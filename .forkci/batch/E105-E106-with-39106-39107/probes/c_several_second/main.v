type Value = bool | int | rune | string

const value = Value('abc')

fn run() {
	x := match value {
		int, bool { 'number ${value}' }
		string, rune { 'text ${value}' }
	}
	println(x)
}

fn main() {
	run()
}

type Value = int | string

const value = Value('abc')

struct Box {
	value int
}

fn run() {
	match value {
		int { println('int') }
		string {
			b := Box{
				value: value.len
			}
			println(b.value + value.len)
		}
	}
}

fn main() {
	run()
}

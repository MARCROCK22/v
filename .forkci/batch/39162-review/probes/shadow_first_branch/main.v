type Value = int | string

const value = Value('abc')

fn run() {
	match value {
		string {
			value := 'xy'
			println(value.len)
		}
		int { println('int') }
	}
}

fn main() {
	run()
}

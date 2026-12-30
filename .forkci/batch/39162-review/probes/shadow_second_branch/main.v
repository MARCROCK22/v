type Value = int | string

const value = Value('abc')

fn run() {
	match value {
		int { println('int') }
		string {
			value := 'xy'
			println(value.len)
		}
	}
}

fn main() {
	run()
}

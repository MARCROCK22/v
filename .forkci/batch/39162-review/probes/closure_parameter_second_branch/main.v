type Value = int | string

const value = Value('abc')

fn run() {
	match value {
		int { println('int') }
		string {
			f := fn (value string) int {
				return value.len
			}
			println(f('xy'))
		}
	}
}

fn main() {
	run()
}

type Value = int | string

const value = Value('abc')

fn maybe() ?string {
	return 'xy'
}

fn run() {
	match value {
		int { println('int') }
		string {
			if value := maybe() {
				println(value.len)
			}
		}
	}
}

fn main() {
	run()
}

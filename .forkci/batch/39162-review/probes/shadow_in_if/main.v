type Value = int | string

const value = Value('abc')

fn run() {
	if value is string {
		value := 'xy'
		println(value.len)
	}
}

fn main() {
	run()
}

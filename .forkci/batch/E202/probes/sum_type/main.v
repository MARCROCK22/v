import m

const limit = 'main'

type Value = int | string

fn main() {
	value := Value(limit)
	if value is string {
		println('text ${value}')
	}
	println(m.get())
}

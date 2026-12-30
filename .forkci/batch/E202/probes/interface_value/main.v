import m

const limit = 'main'

interface Any {
	str() string
}

fn main() {
	value := Any(limit)
	println(value.str())
	println(m.get())
}

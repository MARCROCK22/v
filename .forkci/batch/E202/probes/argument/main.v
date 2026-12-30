import m

const limit = 'main'

fn add(text string) string {
	return text + '!'
}

fn main() {
	println(add(limit))
	println(m.get())
}

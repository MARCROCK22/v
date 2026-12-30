import m

const limit = 'main'

fn main() {
	f := fn () {
		println(limit)
	}
	f()
	println(m.get())
}

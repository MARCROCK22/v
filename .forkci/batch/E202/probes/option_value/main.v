import m

const limit = ?string(none)

fn main() {
	println(limit or { 'none' })
	println(m.get())
}

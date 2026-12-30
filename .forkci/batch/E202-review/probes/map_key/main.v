import m

const limit = 10

fn main() {
	println(m.get())
	names := {
		limit: 'ten'
	}
	println(names[limit])
	println(limit in names)
}

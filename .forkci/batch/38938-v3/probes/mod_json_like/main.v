import m

enum Level {
	a = m.size
	b
}

fn main() {
	mm := {Level.a: 1, Level.b: 2}
	println(mm)
	println([Level.a, .b])
	println([Level.b].contains(.b))
}

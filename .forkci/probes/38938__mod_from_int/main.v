import m

enum Level {
	a = m.size
	b
}

fn main() {
	println(Level.from(5)!)
	println(Level.from(4)!)
	if x := Level.from(0) {
		println(x)
	} else {
		println("none")
	}
	println(Level.from("b")!)
}

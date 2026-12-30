const size = $if linux { 4 } $else { 5 }

enum Level {
	a = size
}

fn main() {
	println(int(Level.a))
}

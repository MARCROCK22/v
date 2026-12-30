const size = if true { 4 } else { 5 }

enum Level {
	a = size
}

fn main() {
	println(int(Level.a))
}

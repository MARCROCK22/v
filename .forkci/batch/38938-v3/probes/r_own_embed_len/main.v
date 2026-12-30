const size = $embed_file('data.txt').len

enum Level {
	a = size
}

fn main() {
	println(int(Level.a))
}

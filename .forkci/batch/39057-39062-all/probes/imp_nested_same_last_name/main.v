import x.m
import y.m as ym

enum Level {
	a = m.size
	b = ym.size
}

fn main() {
	println(int(Level.a))
	println(int(Level.b))
}

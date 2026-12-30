import lib

enum Level {
	y
	on
}

fn Level.num() int {
	return 1
}

fn main() {
	println(lib.f[Level]())
	println(lib.f[lib.Mode]())
}

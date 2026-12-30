import lib

struct Settings {
	double fn (int) int = fn (n int) int {
		return n * 2
	}
}

fn make[T]() T {
	return T{}
}

fn main() {
	settings := make[Settings]()
	println(settings.double(4))
	println(lib.make[int]())
}

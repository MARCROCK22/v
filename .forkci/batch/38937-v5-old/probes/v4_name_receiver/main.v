import m

struct Mine {
	n int
}

fn (size Mine) show() string {
	return m.Box{}.s() + " ${size.n}"
}

fn main() {
	println(Mine{
		n: 500
	}.show())
}

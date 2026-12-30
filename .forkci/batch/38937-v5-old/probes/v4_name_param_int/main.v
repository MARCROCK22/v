import m

fn show(size int) string {
	x := size
	return m.Box{}.s() + " ${x}"
}

fn main() {
	println(show(500))
}

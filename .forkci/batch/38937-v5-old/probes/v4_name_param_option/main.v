import m

fn show(size ?int) string {
	x := size or { 1 }
	return m.Box{}.s() + " ${x}"
}

fn main() {
	println(show(500))
}

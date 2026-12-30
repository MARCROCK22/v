import m

fn show(size string) string {
	x := size
	return m.Box{}.s() + " ${x}"
}

fn main() {
	println(show('p'))
}

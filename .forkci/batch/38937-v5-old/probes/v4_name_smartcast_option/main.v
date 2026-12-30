import m

fn show(size ?string) string {
	if size != none {
		return m.Box{}.s() + " ${size}"
	}
	return "no"
}

fn main() {
	println(show('p'))
}

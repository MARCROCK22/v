import m

type Any = int | string

fn show(size Any) string {
	if size is string {
		return m.Box{}.s() + " ${size}"
	}
	return "no"
}

fn main() {
	println(show('p'))
}

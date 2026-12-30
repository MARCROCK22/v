import m

fn show(size &int) string {
	x := *size
	return m.Box{}.s() + " ${x}"
}

fn main() {
	x := 500
	println(show(&x))
}

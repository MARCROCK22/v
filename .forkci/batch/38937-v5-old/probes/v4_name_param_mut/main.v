import m

fn show(mut size []int) string {
	size << 4
	return m.Box{}.s() + " ${size}"
}

fn main() {
	mut l := [1]
	println(show(mut l))
}

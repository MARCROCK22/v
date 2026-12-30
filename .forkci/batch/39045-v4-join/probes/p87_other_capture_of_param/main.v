fn show(mut a []int) {
	f := fn [mut a] () string {
		return a.str()
	}
	println(f())
	g := fn [a] () string {
		return a.str()
	}
	println(g())
}

fn main() {
	mut a := [1, 2]
	show(mut a)
}

fn run(mut a [2]int) {
	f := fn [a] () int {
		mut t := 0
		for v in a {
			t += *v
		}
		return t + a.len + a[0]
	}
	println(f())
}

fn main() {
	mut a := [4, 5]!
	run(mut a)
}

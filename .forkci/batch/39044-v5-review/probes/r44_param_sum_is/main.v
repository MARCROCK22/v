type Num = int | string

fn run(mut a Num) {
	f := fn [a] () int {
		if a is int {
			return a + 1
		}
		return 0
	}
	println(f())
}

fn main() {
	mut a := Num(3)
	run(mut a)
}

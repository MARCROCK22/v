type Num = int | string

fn run(mut a Num) {
	f := fn [a] () bool {
		b := a
		return b is int
	}
	println(f())
}

fn main() {
	mut a := Num(3)
	run(mut a)
}

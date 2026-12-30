type Num = int | string

fn run(mut a Num) {
	f := fn [a] () int {
		return match a {
			int { a + 1 }
			string { a.len }
		}
	}
	println(f())
}

fn main() {
	mut a := Num(3)
	run(mut a)
}

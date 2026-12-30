struct Point {
	x int
}

fn run(mut a map[string]Point) {
	f := fn [a] () int {
		mut t := 0
		for _, v in a {
			t += v.x
		}
		return t
	}
	println(f())
}

fn main() {
	mut a := {
		'a': Point{1}
	}
	run(mut a)
}

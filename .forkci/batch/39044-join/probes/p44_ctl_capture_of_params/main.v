struct Point {
mut:
	x int
}

fn on_struct(mut p Point) {
	f := fn [p] () int {
		return p.x + 1
	}
	println(f())
}

fn on_array(mut a []int) {
	f := fn [a] () int {
		return a.len + a[0]
	}
	println(f())
}

fn main() {
	mut p := Point{1}
	on_struct(mut p)
	mut a := [4, 5]
	on_array(mut a)
}

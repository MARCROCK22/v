struct Point {
	x int
}

fn twice(n int) int {
	return n * 2
}

fn main() {
	mut a := [1, 2]
	for mut x in a {
		ret := fn [x] () int {
			return x
		}
		list := fn [x] () []int {
			return [x, x + 1]
		}
		arg := fn [x] () int {
			return twice(x)
		}
		cmp := fn [x] () bool {
			return x == 1
		}
		text := fn [x] () string {
			return 'x=${x}'
		}
		decl := fn [x] () int {
			y := x
			return y + 1
		}
		x = 50
		println(ret())
		println(list())
		println(arg())
		println(cmp())
		println(text())
		println(decl())
	}
	mut points := [Point{3}]
	for mut p in points {
		f := fn [p] () int {
			return p.x + 1
		}
		g := fn [p] () Point {
			return p
		}
		println(f())
		println(g().x)
	}
}

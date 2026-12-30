struct Point {
	x int
}

fn strings(mut a []string) {
	println(a.str())
}

fn maps(mut m map[string]int) {
	println(m.str())
}

fn points(mut p Point) {
	println(p.str() == '${p}')
}

struct Shelf {
mut:
	ids   []int
	fixed [2]int
}

fn shelf(mut s Shelf) {
	println(s.ids.str())
	println(s.fixed.str())
}

fn main() {
	mut a := ['a']
	strings(mut a)
	mut m := {
		'k': 1
	}
	maps(mut m)
	mut p := Point{1}
	points(mut p)
	mut s := Shelf{
		ids: [1]
	}
	shelf(mut s)
}

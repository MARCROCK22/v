struct Point {
mut:
	x int
	y int
}

fn (mut p Point) move() {
	p.x += 10
}

fn num(o ?int) int {
	return o or { -1 }
}

fn str(o ?string) string {
	return o or { 'none' }
}

fn px(o ?Point) int {
	p := o or { return -1 }
	return p.x
}

fn change(mut o ?Point) {
	o = Point{
		x: 40
	}
}

fn counter() fn () int {
	mut o := ?int(3)
	return fn [mut o] () int {
		if v := o {
			o = v + 1
		}
		return num(o)
	}
}

fn main() {
	f := counter()
	g := counter()
	println(f())
	println(f())
	println(g())
}

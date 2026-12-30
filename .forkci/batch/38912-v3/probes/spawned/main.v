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

fn main() {
	mut o := ?int(3)
	mut s := ?string('ab')
	t := spawn fn [mut o, mut s] () string {
		if o != none {
			o = 5
		}
		return num(o).str() + str(s)
	}()
	println(t.wait())
	println(num(o))
}

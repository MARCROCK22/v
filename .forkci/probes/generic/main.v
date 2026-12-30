type Shape = int | string

struct Holder {
	shapes []Shape
}

fn run[T]() {
	a := []Shape{len: 2}
	println(a[1] is int)
	println(a)
	b := [2]Shape{}
	println(b[1] is int)
	c := []Shape{len: 1, init: Shape{}}
	println(c[0] is int)
	d := [][]Shape{len: 1, init: []Shape{len: 1}}
	println(d[0][0] is int)
	h := Holder{
		shapes: []Shape{len: 1}
	}
	println(h.shapes[0] is int)
	println(match a[0] {
		int { 'int' }
		string { 'string' }
	})
}

fn main() {
	run[int]()
}

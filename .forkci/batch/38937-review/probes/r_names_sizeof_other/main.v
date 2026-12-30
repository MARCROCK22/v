import m

struct Mine {
	box m.Box
}

struct Circle {
	z string = 'mine'
}

type Num = f64

fn (n Num) double() int {
	return -1
}

type Shape = Circle | string

interface HasArea {
	z string
}

struct Pair[T] {
	b T
	c string
}

const big = 'big'

const shape = Shape('mine')

fn same[T](x T) string {
	return 'mine'
}

fn twice(n int) int {
	return -n
}

fn use() string {
	p := Pair[Num]{ b: Num(1.5) }
	h := HasArea(Circle{})
	return '${p.b} ${big} ${shape is string} ${same(1)} ${twice(1)} ${h.z} ${Num(1.5).double()}'
}

fn show(b m.Box) {
	println(b.v)
}

fn main() {
	show(m.Box{})
	show(Mine{}.box)
	show(m.Box{ k: 1 })
	println(use())
}

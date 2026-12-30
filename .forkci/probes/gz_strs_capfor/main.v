module main

struct Qst {
mut:
	x int
}

fn (q Qst) get() int {
	return q.x
}

interface Ifc {
	get() int
}

type Sum = int | string
type Id = int
type Fun = fn () int

enum Enm {
	a
	b
}

struct Box {}






fn same[T](x T) T {
	return x
}







struct Pair[T] {
	v T
}





struct Hold[T] {
	h T
}





fn first() {
mut o := 'ab'
o += 'c'
c := same(o)
println(c + 'x')
println(c.len)
println(same(o).to_upper())
d := dump(o)
o += 'z'
e := d + o
println(e)
}

fn second() {
mut arr := ['ab']
f := fn [mut arr] () {
for mut o in arr {
o += 'c'
c := same(o)
println(c + 'x')
println(c.len)
println(same(o).to_upper())
d := dump(o)
o += 'z'
e := d + o
println(e)
}
}
f()
}

fn main() {
first()
println('----')
second()
}

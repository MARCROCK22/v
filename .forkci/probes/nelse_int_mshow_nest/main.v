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





struct H {
	f ?int
}



fn val(v int) string {
	return '${v}'
}





struct Hn {
	f int
}





fn (b Box) mshow[T](x T) string {
	return '${T.name}:' + val(x)
}



fn (b Box) val(x int) string {
	return val(x)
}
fn first() {
mut o := ?int(3)
if o == none {
println(0)
} else {
println(Box{}.mshow(o))
}
}

fn second() {
mut o := ?int(3)
f := fn [mut o] () {
g := fn [mut o] () {
if o == none {
println(0)
} else {
println(Box{}.mshow(o))
}
}
g()
}
f()
}

fn main() {
first()
println('----')
second()
}

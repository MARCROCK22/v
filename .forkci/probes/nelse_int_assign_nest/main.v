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








fn (b Box) val(x int) string {
	return val(x)
}
fn first() {
mut o := ?int(3)
if o == none {
println(0)
} else {
c := o
println(val(c))
}
}

fn second() {
mut o := ?int(3)
f := fn [mut o] () {
g := fn [mut o] () {
if o == none {
println(0)
} else {
c := o
println(val(c))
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

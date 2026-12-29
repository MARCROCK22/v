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
	f ?string
}



fn val(v string) string {
	return '${v}'
}





struct Hn {
	f string
}



fn gelems[T](x []T) string {
	return '${T.name}:${x.len}' + val(x[0])
}





fn (b Box) val(x string) string {
	return val(x)
}
fn first() {
mut o := ?string('ab')
if o != none {
println(gelems([o]))
}
}

fn second() {
mut o := ?string('ab')
f := fn [mut o] () {
if o != none {
println(gelems([o]))
}
}
f()
}

fn main() {
first()
println('----')
second()
}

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



fn ss(v Sum) string {
	return match v {
		int { 'i${v}' }
		string { 's${v}' }
	}
}


struct H {
	f ?Sum
}



fn val(v Sum) string {
	return ss(v)
}





struct Hn {
	f Sum
}



fn gelems[T](x []T) string {
	return '${T.name}:${x.len}' + val(x[0])
}





fn (b Box) val(x Sum) string {
	return val(x)
}
fn first() {
mut o := ?Sum(Sum(7))
if o != none {
println(gelems([o]))
}
}

fn second() {
mut o := ?Sum(Sum(7))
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

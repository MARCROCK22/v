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
	f ?Enm
}



fn val(v Enm) string {
	return '${v}'
}




fn first() {
mut o := ?Enm(Enm.b)
if o != none {
println(val(o))
}
}

fn second() {
mut arr := [?Enm(Enm.b)]
for mut o in arr {
if o != none {
println(val(o))
}
}
}

fn main() {
first()
println('----')
second()
}

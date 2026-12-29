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
if o != none {
g := fn [o] () string {
return if v := o { val(v) } else { 'none' }
}
println(g())
}
}

fn second() {
mut m := {
'k': ?int(3)
}
for _, mut o in m {
if o != none {
g := fn [o] () string {
return if v := o { val(v) } else { 'none' }
}
println(g())
}
}
}

fn main() {
first()
println('----')
second()
}

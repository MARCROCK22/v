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
fn run[T](zz T) {
mut o := zz
f := fn [mut o] () {
if o != none {
g := fn [o] () string {
return if v := o { val(v) } else { 'none' }
}
println(g())
}
}
f()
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
run(?int(3))
}

fn main() {
first()
println('----')
second()
}

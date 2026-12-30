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







fn run[T](zz T) {
mut arr := [zz]
for mut o in arr {
s := if v := o { 'some ' + '${v}' } else { 'none' }
println(s)
}
}
fn first() {
mut o := ?int(3)
s := if v := o { 'some ' + '${v}' } else { 'none' }
println(s)
}

fn second() {
run(?int(3))
}

fn main() {
first()
println('----')
second()
}

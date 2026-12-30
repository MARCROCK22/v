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







fn first() {
mut o := ?int(3)
if mut v := o {
println('some ' + '${v}')
}
}

fn second() {
mut arr := [?int(3)]
for mut o in arr {
if mut v := o {
println('some ' + '${v}')
}
}
}

fn main() {
first()
println('----')
second()
}

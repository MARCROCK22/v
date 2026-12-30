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
	f ?f64
}







fn first() {
mut o := ?f64(1.5)
if v := o {
println('some ' + '${v}')
} else {
println('none')
}
}

fn second() {
mut arr := [?f64(1.5)]
for mut o in arr {
if v := o {
println('some ' + '${v}')
} else {
println('none')
}
}
}

fn main() {
first()
println('----')
second()
}

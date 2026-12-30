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
if v := o {
println('some ' + '${v}')
} else {
println('none')
}
}
}
fn first() {
mut o := ?int(3)
if v := o {
println('some ' + '${v}')
} else {
println('none')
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

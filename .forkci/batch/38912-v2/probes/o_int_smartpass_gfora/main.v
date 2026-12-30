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

fn plain(x ?int) string {
	return if v := x { 'some ' + '${v}' } else { 'none' }
}

fn (b Box) plain(x ?int) string {
	return plain(x)
}





fn run[T](zz T) {
mut arr := [zz]
for mut o in arr {
if o != none {
println(plain(o))
}
}
}
fn first() {
mut o := ?int(3)
if o != none {
println(plain(o))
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

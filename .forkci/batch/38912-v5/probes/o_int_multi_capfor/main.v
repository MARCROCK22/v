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





fn first() {
mut o := ?int(3)
a, b := o, 1
println(plain(a) + b.str())
}

fn second() {
mut arr := [?int(3)]
f := fn [mut arr] () {
for mut o in arr {
a, b := o, 1
println(plain(a) + b.str())
}
}
f()
}

fn main() {
first()
println('----')
second()
}

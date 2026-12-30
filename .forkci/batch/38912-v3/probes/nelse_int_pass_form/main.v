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






struct Hn {
	f int
}








fn first() {
mut o := ?int(3)
if o == none {
println(0)
} else {
println(plain(o))
}
}

fn second() {
mut m := {
'k': ?int(3)
}
for _, mut o in m {
if o == none {
println(0)
} else {
println(plain(o))
}
}
}

fn main() {
first()
println('----')
second()
}

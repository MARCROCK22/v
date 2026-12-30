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
if o != none {
g := fn [o] () string {
return plain(o)
}
println(g())
}
}

fn second() {
mut arr := [?int(3)]
for mut o in arr {
if o != none {
g := fn [o] () string {
return plain(o)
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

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
	f ?map[string]int
}

fn plain(x ?map[string]int) string {
	return if v := x { 'some ' + '${v}' } else { 'none' }
}

fn (b Box) plain(x ?map[string]int) string {
	return plain(x)
}






}
fn first() {
mut o := ?map[string]int({
'a': 1
})
h := H{
f: o
}
println(plain(h.f))
}

fn second() {
mut o := ?map[string]int({
'a': 1
})
f := fn [mut o] () {
h := H{
f: o
}
println(plain(h.f))
}
f()
}

fn main() {
first()
println('----')
second()
}

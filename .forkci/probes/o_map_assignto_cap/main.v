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
mut c := ?map[string]int(none)
c = o
println(plain(c))
}

fn second() {
mut o := ?map[string]int({
'a': 1
})
f := fn [mut o] () {
mut c := ?map[string]int(none)
c = o
println(plain(c))
}
f()
}

fn main() {
first()
println('----')
second()
}

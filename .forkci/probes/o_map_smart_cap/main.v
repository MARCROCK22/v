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



fn val(v map[string]int) string {
	return '${v}'
}





}
fn first() {
mut o := ?map[string]int({
'a': 1
})
if o != none {
println(val(o))
}
}

fn second() {
mut o := ?map[string]int({
'a': 1
})
f := fn [mut o] () {
if o != none {
println(val(o))
}
}
f()
}

fn main() {
first()
println('----')
second()
}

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








}
fn par(mut o ?map[string]int) {
f := fn [mut o] () {
if v := o {
println('some ' + '${v}')
} else {
println('none')
}
}
f()
}
fn first() {
mut o := ?map[string]int({
'a': 1
})
if v := o {
println('some ' + '${v}')
} else {
println('none')
}
}

fn second() {
mut o := ?map[string]int({
'a': 1
})
par(mut o)
}

fn main() {
first()
println('----')
second()
}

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
	f ?string
}







fn first() {
mut o := ?string('ab')
s := if v := o { 'some ' + '${v}' } else { 'none' }
println(s)
}

fn second() {
mut arr := [?string('ab')]
for mut o in arr {
s := if v := o { 'some ' + '${v}' } else { 'none' }
println(s)
}
}

fn main() {
first()
println('----')
second()
}

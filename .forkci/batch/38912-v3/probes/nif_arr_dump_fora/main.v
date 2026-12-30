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
	f ?[]int
}









struct Hn {
	f []int
}








fn first() {
mut o := ?[]int([1, 2])
if o != none {
c := dump(o)
println(c)
}
}

fn second() {
mut arr := [?[]int([1, 2])]
for mut o in arr {
if o != none {
c := dump(o)
println(c)
}
}
}

fn main() {
first()
println('----')
second()
}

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

struct Hn {
	f map[string]int
}








fn first() {
mut o := ?map[string]int({
'a': 1
})
if o != none {
println(o.len)
println('${o}')
}
}

fn second() {
mut arr := [?map[string]int({
'a': 1
})]
for mut o in arr {
if o != none {
println(o.len)
println('${o}')
}
}
}

fn main() {
first()
println('----')
second()
}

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

struct Hn {
	f map[string]int
}








fn first() {
mut o := ?map[string]int({
'a': 1
})
if o != none {
o['z'] = 5
println(o.len)
println(plain(o))
}
}

fn second() {
mut arr := [?map[string]int({
'a': 1
})]
for mut o in arr {
if o != none {
o['z'] = 5
println(o.len)
println(plain(o))
}
}
}

fn main() {
first()
println('----')
second()
}

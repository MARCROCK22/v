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
mut a := []?map[string]int{}
a << o
println(plain(a[0]))
}

fn second() {
mut arr := [?map[string]int({
'a': 1
})]
for mut o in arr {
mut a := []?map[string]int{}
a << o
println(plain(a[0]))
}
}

fn main() {
first()
println('----')
second()
}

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
	f ?[2]int
}

fn plain(x ?[2]int) string {
	return if v := x { 'some ' + '${v}' } else { 'none' }
}

fn (b Box) plain(x ?[2]int) string {
	return plain(x)
}





fn first() {
mut o := ?[2]int([1, 2]!)
mut a := []?[2]int{}
a << o
println(plain(a[0]))
}

fn second() {
mut arr := [?[2]int([1, 2]!)]
for mut o in arr {
mut a := []?[2]int{}
a << o
println(plain(a[0]))
}
}

fn main() {
first()
println('----')
second()
}

module calc

const panic = join

fn join(a int, b int) int {
	return a + b
}

type Num = int | string

fn maybe(n int) !int {
	if n < 0 {
		return error('negative')
	}
	return n
}

interface Named {
	name() string
}

struct Dog {}

fn (d Dog) name() string {
	return 'dog'
}

pub fn get() string {
	n := Num(5)
	x := n as int
	list := [1, 2]
	i := Named(Dog{})
	d := i as Dog
	m := {
		'k': 3
	}
	return '${x} ${list[x - 4]} ${d.name()} ${m['k']} ${panic(1, 2)}'
}

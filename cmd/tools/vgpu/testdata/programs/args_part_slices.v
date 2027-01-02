struct Item {
	id    int
	parts [6]int
}

struct Keep {
mut:
	s []int
}

fn part_slice(i Item) []int {
	return i.parts[1..3]
}

fn (i Item) method_slice() []int {
	return i.parts[2..]
}

fn local_slice(n int) []int {
	i := Item{
		id:    n
		parts: [n, n + 1, n + 2, n + 3, n + 4, n + 5]!
	}
	return i.parts[1..4]
}

fn stored(i Item, mut k Keep) {
	k.s = i.parts[..2]
}

fn clobber(n int) int {
	x := [n, n + 1, n + 2, n + 3, n + 4, n + 5, n + 6, n + 7, n + 8, n + 9]!
	return if n > 0 { clobber(n - 1) + x[n % 10] } else { x[0] }
}

fn main() {
	a := Item{
		id:    1
		parts: [1, 2, 3, 4, 5, 6]!
	}
	mut k := Keep{}
	x := part_slice(a)
	y := a.method_slice()
	z := local_slice(10)
	stored(a, mut k)
	println(clobber(40))
	println('${x} ${y} ${z} ${k.s}')
}

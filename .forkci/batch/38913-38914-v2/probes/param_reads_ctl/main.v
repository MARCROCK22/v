struct Cnt {
mut:
	n int
}

fn run(mut c Cnt, mut l []int, mut m map[string]int) {
	println(c.n)
	println(l.len)
	println(m['a'])
}

fn main() {
	mut c := Cnt{
		n: 4
	}
	mut l := [1, 2]
	mut m := {
		'a': 3
	}
	run(mut c, mut l, mut m)
}

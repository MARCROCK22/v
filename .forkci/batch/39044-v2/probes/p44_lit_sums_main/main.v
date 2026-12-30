type Num = int | string

fn main() {
	mut nums := [Num(1), Num('a')]
	for mut n in nums {
		println([n].reverse().len)
		println([n].clone()[0] is int)
		println([n, Num(2)].reverse()[1] is int)
		if n is int {
			println([n].reverse())
		}
	}
}

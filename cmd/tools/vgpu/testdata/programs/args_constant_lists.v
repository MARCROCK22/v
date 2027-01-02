enum Color {
	red
	green = 5
	blue
}

fn pick(n int) int {
	println('pick')
	return n
}

fn main() {
	c := Color.green
	println('${c in [.red, .green]} ${c !in [.red, .green]} ${c in [.red, .blue]} ${c !in [
		.blue,
		.red,
	]}')
	n := 300
	println('${n in [1, 300, 2]} ${n + 1 in [1, 300, 2]} ${n !in [1, 2]} ${-1 in [1, 0]}')
	r := `é`
	println('${r in [`e`, `é`]} ${r !in [`e`, `f`]}')
	b := u8(65)
	println('${b in [`a`, `A`]} ${b in [65, 66]} ${b in [u8(1), 2]}')
	w := u64(0xffffffff)
	println('${w in [0xffffffff, 1]} ${w in [u64(0xfffffffff), 2]}')
	println((pick(3) in [1, 2, 3] && pick(4) !in [4, 5]) || c in [.green, .blue])
	for i in 0 .. 4 {
		if i in [1, 3] {
			print('${i} ')
		}
	}
	println(!(n in [1, 7]))
	x := i64(-5)
	println('${x in [5, 6]} ${x in [-5, 2]}')
	s := 'hello world, hello'
	println('${s.index_after('hello', 1) or { -1 }} ${s.index_after('hello', 30) or { -1 }} ${s.index_after('', 2) or { -1 }} ${s.index_after('hellox', 2) or { -1 }}')
}

const saved = ['a', 'b']!

fn main() {
	println(saved)
	println('${saved}')
	for x in saved {
		println(x)
	}
	println(saved.len)
	println('b' in saved)
	x := saved
	println(x == saved)
}

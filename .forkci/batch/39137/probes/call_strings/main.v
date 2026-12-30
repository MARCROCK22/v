const saved = pair()

fn pair() [2]string {
	return ['a', 'b']!
}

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

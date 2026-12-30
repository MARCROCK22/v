struct P {
	x int
	y int
}

fn two(a int, b int) int {
	return a * 100 + b
}

fn minus() int {
	return -3
}

fn back(a int) int {
	return a - -4
}

fn main() {
	a := 5
	b := 3
	mut v := [1, 2, 3, 4]
	p := P{ x: a - -b, y: b- -a }
	println(a - -1)
	println(a- -1)
	println(v[1 - -1])
	println(two(a - -b, 0 - -1))
	println(back(a))
	println('${a - -b} ${p.x - -p.y} ${v[0] - -v[1]} ${minus() - -minus()}')
	mut x := 1
	x -= -1
	x -= -a
	println(x)
	println(a - -b * b - -1)
	println(if a - -b > 7 { 1 - -1 } else { 0 })
	println(i64(a) - -i64(b))
	println((a) - -(b + 1))
	println([a - -b, b - -a])
	println({'k': a - -b})
	for i := 3 - -1; i > 3; i-- {
		println(i)
	}
	match a - -b {
		8 { println('eight') }
		else { println('other') }
	}
}

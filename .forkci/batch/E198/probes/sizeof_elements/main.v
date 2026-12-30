struct Point {
	x int
	y int = 3
}

enum Color {
	red
	green
}

fn main() {
	a := [sizeof(u16)]string{init: 'ab'}
	println(a[1])
	b := [sizeof(u16)]Point{init: Point{x: index + 4}}
	println(b[1].x)
	println(b[1].y)
	c := [sizeof(u16)][]int{init: [index, 9]}
	println(c[1])
	d := [sizeof(u16)]Color{init: .green}
	println(d[1])
	e := [sizeof(u16)]f64{init: 0.5}
	println(e[1])
	f := [sizeof(u16)]map[string]int{init: {
		'a': 6
	}}
	println(f[1]['a'])
}

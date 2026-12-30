struct Point {
	x int
}

enum Color {
	red
	green
}

type Num = int | string

fn floats(mut a []f64) {
	println(a.str())
}

fn bools(mut a []bool) {
	println(a.str())
}

fn bytes(mut a []u8) {
	println(a.str())
}

fn rows(mut a [][]int) {
	println(a.str())
	println(a[0].str())
}

fn colors(mut a []Color) {
	println(a.str())
}

fn points(mut a []Point) {
	println(a.str() == '${a}')
	println(a.str()[0].ascii_str())
}

fn nums(mut a []Num) {
	println(a.str() == '${a}')
}

fn runes(mut a []rune) {
	println(a.str())
}

fn main() {
	mut f := [1.5]
	floats(mut f)
	mut b := [true, false]
	bools(mut b)
	mut u := [u8(1), 2]
	bytes(mut u)
	mut r := [[1, 2], [3]]
	rows(mut r)
	mut c := [Color.green]
	colors(mut c)
	mut p := [Point{1}]
	points(mut p)
	mut n := [Num(1), Num('a')]
	nums(mut n)
	mut ru := [`x`]
	runes(mut ru)
}

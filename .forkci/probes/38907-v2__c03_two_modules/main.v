import lib
import plain

fn main() {
	println(plain.same(plain.Point{1, 2}, plain.Point{1, 3}))
	println(lib.same(plain.Point{1, 2}, plain.Point{1, 3}))
	println(plain.same(lib.Point{1, 2}, lib.Point{1, 3}))
	println(lib.same(lib.Point{1, 2}, lib.Point{1, 3}))
}

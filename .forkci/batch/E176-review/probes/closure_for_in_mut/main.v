type Value = int | string

fn main() {
	x := Value('abc')
	if x is string {
		f := fn () {
			mut list := [1, 2]
			for mut x in list {
				x += 5
			}
			println(list)
		}
		f()
		println(x.len)
	}
}

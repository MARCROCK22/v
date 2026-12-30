import units

type Name = string

fn main() {
	mut n := Name('a')
	println(units.grow(mut n, Name('b')))
	println(n)
}

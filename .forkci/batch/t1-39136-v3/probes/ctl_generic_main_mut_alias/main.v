import ids

type Id = string

fn (i Id) str() string {
	return 'main(${string(i)})'
}

fn main() {
	mut m := Id('hi')
	ids.show_mut(mut m)
	mut n := ids.Id(7)
	ids.show_mut(mut n)
}

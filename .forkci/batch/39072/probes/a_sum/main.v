type Items = []Value

type Value = int | string

fn main() {
	mut a := Items([Value(1), 'b'])
	println(a.last() is string)
	println((a.last() as string) + 'c')
}

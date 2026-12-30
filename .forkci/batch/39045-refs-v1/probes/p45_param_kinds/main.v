struct Boxed {
mut:
	list []int
	name string
}

fn on_array(mut a []int) {
	old, step := a, 1
	a << step
	println(old.len)
	println(a.len)
}

fn on_fixed(mut a [2]int) {
	old, step := a, 1
	a[0] += step
	println(old)
	println(a[0])
}

fn on_struct_with_list(mut b Boxed) {
	old, step := b, 'x'
	b.name = step
	b.list << 1
	println(old.name)
	println(old.list.len)
}

fn main() {
	mut a := [1, 2]
	on_array(mut a)
	mut f := [1, 2]!
	on_fixed(mut f)
	mut b := Boxed{
		name: 'b'
	}
	on_struct_with_list(mut b)
}

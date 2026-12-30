import other
import value { Item, Value }

fn main() {
	other.touch()
	mut m := map[string]&Item{}
	m['a'] = &Item{}
	mut a := []&Value{}
	v := Value(1)
	a << &v
	c := chan Item{}
	println('${m['a'].n} ${value.name(*a[0])} ${c.len}')
}

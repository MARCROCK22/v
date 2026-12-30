import structs { Any }
import sums

fn last_n[T](_ T) int {
	mut by_name := map[string]Any{}
	n := by_name['none'].n
	by_name['x'] = Any{
		n: 2
	}
	by_name['y'].n = 5
	other := by_name.clone()
	found := other['z'] or {
		Any{
			n: 30
		}
	}
	lists := map[string][]Any{}
	return n + by_name['x'].n + found.n + lists['q'].len
}

fn main() {
	_ := sums.Any(1)
	println(last_n(1))
	println(last_n('a'))
	mut plain := map[string]Any{}
	println(plain['none'].n)
	plain['a'].n = 3
	println(plain)
}

struct P {
	a int
	b string
}

struct Host {
	fns   []fn (int) string
	table map[string]fn (int) string
	nums  []int
}

fn show(n int) string {
	return 'n${n}'
}

fn main() {
	h := Host{
		fns:   [show]
		table: {
			'x': show
		}
		nums:  [7]
	}
	i := 0
	$for field in P.fields {
		f := h.fns[i]
		println(field.name + ' ' + f(1))
		g := h.table['x'] or { show }
		println(g(2))
		println(h.nums[i])
	}
}

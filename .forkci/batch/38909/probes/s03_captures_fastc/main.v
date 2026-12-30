fn apply(f fn (int, string) string, n int) string {
	return f(n, 'x')
}

fn make(base int) fn (int) []int {
	f := fn [base] (x int) []int {
		return [x, base]
	}
	return f
}

struct Holder {
	f fn (int, mut []int) int = unsafe { nil }
}

fn main() {
	base := 3
	mut count := 0
	bit := fn [base] (i int) string {
		return '${base}:${i}'
	}
	println(bit(4))
	two := fn [base, mut count] (i int, s string) string {
		count++
		return '${base} ${i} ${s} ${count}'
	}
	println(apply(two, 5))
	g := two
	println(g(1, 'q'))
	mut xs := [3, 1, 2]
	order := [2, 0, 1]
	xs.sort_with_compare(fn [order] (a &int, b &int) int {
		return order[*a - 1] - order[*b - 1]
	})
	println(xs)
	println([1, 2].map(fn [base] (x int) []int {
		return [x, base]
	}))
	noparam := fn [base] () int {
		return base
	}
	println(noparam())
	push := fn [base] (x int, mut ys []int) int {
		ys << x + base
		return ys.len
	}
	println(push(1, mut xs))
	h := Holder{
		f: push
	}
	println(h.f(2, mut xs))
	println(xs)
	println(make(9)(1))
	opt := fn [base] (ok bool) ?[]int {
		return if ok { [base] } else { none }
	}
	println(opt(true) or { [] })
	sum := fn [base] (ys ...int) (int, int) {
		mut s := 0
		for y in ys {
			s += y
		}
		return s, base
	}
	a, b := sum(1, 2, 3)
	println('${a} ${b}')
	mut table := map[string]fn (int) string{}
	table['bit'] = bit
	f := table['bit'] or { return }
	println(f(8))
	t := spawn bit(6)
	println(t.wait())
}

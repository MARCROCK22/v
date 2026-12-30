fn churn() int {
	mut n := 0
	for i in 0 .. 2000 {
		k := i
		c := fn [k] (x int) int {
			return x + k
		}
		s := [i, i, i, i]
		n += c(1) + s.len
	}
	return n
}

struct Node {
	v int
}

fn same_array[T](xs []T) []T {
	f := fn [xs] [T]() []T {
		return xs
	}
	return f[T]()
}

fn slice[T](xs []T) []T {
	f := fn [xs] [T]() []T {
		return xs[1..]
	}
	r := f[T]()
	return r
}

fn same_map[T](x T) map[string]T {
	m := {
		'a': x
	}
	f := fn [m] [T]() map[string]T {
		return m
	}
	return f[T]()
}

fn captured_value[T](x T) T {
	f := fn [x] [T]() T {
		return x
	}
	return f[T]()
}

fn in_loop[T](xs []T) []T {
	mut res := []T{}
	for i, x in xs {
		f := fn [x, i] [T](n int) []T {
			return if i > n { [x, x] } else { [x] }
		}
		if i == 3 {
			break
		}
		res << f[T](0)
	}
	return res
}

fn early[T](x T, stop bool) ?[]T {
	f := fn [x] [T](ok bool) ?[]T {
		return if ok { [x] } else { none }
	}
	if stop {
		return none
	}
	a := f[T](true)?
	b := f[T](false) or { a }
	return b
}

fn main() {
	a := same_array([1, 2, 3])
	b := slice(['a', 'b', 'c'])
	c := same_map('m')
	d := captured_value([4, 5])
	e := captured_value('text ${1 + 1}')
	f := captured_value(&Node{9})
	g := in_loop([1, 2, 3, 4, 5])
	h := early('o', false) or { ['none'] }
	i := early('o', true) or { ['none'] }
	churn()
	println(a)
	println(b)
	println(c)
	println(d)
	println(e)
	println(f.v)
	println(g)
	println(h)
	println(i)
}

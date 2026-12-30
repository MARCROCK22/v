fn maybe(n int) ?int {
	if n < 0 {
		return none
	}
	return n
}

fn num(o ?int) string {
	return if v := o { v.str() } else { 'none' }
}

fn show[T](x T) string {
	$if T is $option {
		return if v := x { v.str() } else { 'none' }
	} $else {
		return x.str()
	}
}

fn main() {
	f := fn (start ?int) []string {
		mut o := start
		mut l := []string{}
		if o == none {
			return l
		}
		mut k := 1
		for _ in 0 .. 3 {
			l << show(o)
			k--
			o = maybe(k)
		}
		return l
	}
	println(f(3))
}

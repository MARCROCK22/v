struct Pt {
	a int
	b string
}

fn apply[A, B](f fn (A) B, x A) B {
	return f(x)
}

fn fields[T](x T) {
	$for field in T.fields {
		f := fn (s string) []string {
			return [s]
		}
		println(apply(f, field.name))
		v := x.$(field.name)
		h := fn [v] (n int) []string {
			return ['${v}'].repeat(n)
		}
		println(apply(h, 2))
	}
}

fn main() {
	fields(Pt{3, 'z'})
}

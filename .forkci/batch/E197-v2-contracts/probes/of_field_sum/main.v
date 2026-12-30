type Any = int | string

fn (v Any) tag[T](x T) string {
	return if v is int { 'int:${x}' } else { 'other:${x}' }
}

struct Outer {
	v Any
}

fn main() {
	o := Outer{
		v: Any(1)
	}
	f := o.v.tag[int]
	println(f(5))
}

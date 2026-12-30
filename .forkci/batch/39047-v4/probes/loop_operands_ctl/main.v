struct Item {
	a ?int
	b &int = unsafe { nil }
	c []string
}

fn show[T]() {
	$for field in T.fields {
		$if field.typ is $option {
			value := $zero(field.typ.payload_type)
			println(typeof(value).name)
		} $else $if field.typ is $pointer {
			println(typeof($new(field.typ.pointee_type)).name)
		} $else {
			println($zero(field.typ))
		}
		whole := $zero(T)
		println(whole.c.len)
	}
}

fn main() {
	show[Item]()
}

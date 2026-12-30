module shapes

pub enum Shade {
	red
	green
}

pub fn show[T, K](holder T, key K) {
	$for field in T.fields {
		mut values := $zero(map[K]field.typ)
		values[key] = holder.$(field.name)
		println(values)
	}
}

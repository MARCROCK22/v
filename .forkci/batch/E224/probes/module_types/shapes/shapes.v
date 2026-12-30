module shapes

pub enum Key {
	small
	big
}

pub struct Item {
pub:
	n string
}

pub struct Holder {
pub:
	item Item
}

pub fn show[T](holder T) {
	$for field in T.fields {
		mut list := $zero([]field.typ)
		list << holder.$(field.name)
		values := $zero(map[Key]field.typ)
		println('${list[0].n} ${values.len}')
	}
}

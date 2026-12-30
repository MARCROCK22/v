struct Item {
mut:
	id   int
	name string
	ratio f64
}

fn main() {
	mut i := Item{}
	$for field in Item.fields {
		$if field.name.len == 2 {
			i.$(field.name) = 5
		} $else $if field.name.len == 4 {
			i.$(field.name) = 'five'
		} $else {
			i.$(field.name) = 5.5
		}
	}
	println('${i.id} ${i.name} ${i.ratio}')
}

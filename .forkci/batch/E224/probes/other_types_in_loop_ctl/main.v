struct Item {
	a int
	b string
}

struct Field {
	n int
}

struct Record {
	field int
}

fn main() {
	$for f in Item.fields {
		lists := $zero([]Field)
		values := $zero(map[string]Record)
		value := $zero(?Record)
		println('${f.name} ${lists.len} ${values.len} ${value == none}')
	}
}

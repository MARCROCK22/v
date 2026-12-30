type Value = int | string

fn main() {
	$for v in Value.variants {
		list := $zero([]v.typ)
		println('${typeof(list).name} ${list.len}')
	}
}

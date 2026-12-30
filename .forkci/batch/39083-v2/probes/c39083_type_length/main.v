struct Fields {
	raw  [0x10]int
	wide [16]int
}

fn main() {
	$for field in Fields.fields {
		$if field.typ is [16]int {
			println('${field.name} 16')
		}
		$if field.typ is [0x10]int {
			println('${field.name} 0x10')
		}
	}
}

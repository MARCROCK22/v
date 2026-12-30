struct Box[T] {
	value T
}

struct Holder {
	box   Box[int]
	list  []int
	fixed [2]int
}

fn kind[T]() string {
	$if T is []int || T is [2]int {
		return 'list'
	} $else $if T in [Box[int], string] {
		return 'box'
	} $else {
		return 'other'
	}
}

fn main() {
	println(kind[[]int]())
	println(kind[Box[int]]())
	println(kind[int]())
	$for field in Holder.fields {
		$if field.typ is [2]int && field.name.len == 5 {
			println('${field.name} fixed')
		}
		$if field.typ in [[]int, Box[int]] {
			println('${field.name} in')
		}
	}
}

fn search_ptr(a &[3]int, x int) int {
	return a.last_index(x)
}

fn search_mut(mut a [3]int, x int) bool {
	return a.contains(x)
}

struct PtrBox {
	p &[3]int
}

fn main() {
	mut a := [5, 6, 5]!
	println(search_ptr(&a, 5))
	println(search_mut(mut a, 6))
	println(search_mut(mut a, 9))

	box := PtrBox{
		p: &a
	}
	println(box.p.index(6))

	rows := [[1, 2]!, [3, 4]!]
	println(rows[1].index(4))
	println(rows[0].contains(2))

	m := {
		'k': [9, 8, 9]!
	}
	println(m['k'].last_index(9))
	println(m['k'].contains(8))

	println([10, 20]!.index(20))
	println([3]int{init: 5}.last_index(5))
	println(1 + a.index(6))
	println(!a.contains(9) && a.contains(6))
}

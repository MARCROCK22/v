import arrays
import cmp

struct User {
	id int
}

fn main() {
	println(arrays.concat([1], 2, 3))
	println(arrays.concat([[1]], [2], [3]))
	println(arrays.group([1, 2], [3, 4]))
	println(cmp.coalesce(0, 4))
	println(cmp.coalesce('', 'b'))
	println(arrays.concat([User{1}], User{2}).len)
}

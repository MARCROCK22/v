struct Item {
mut:
	values []int
	fixed  [3]int
	items  []Item
}

fn position() int {
	println('position')
	return 1
}

fn main() {
	mut rows := [[1, 2], [3, 4, 5], [6, 7, 8]]
	for i, mut row in rows[0] {
		row += i + 5
	}
	mut k := 1
	for i, mut x in rows[k] {
		x += 10
		if i == 0 {
			k++
		}
	}
	for mut x in rows[position() + 1] {
		x *= 2
	}
	println(rows)
	for i, mut x in rows[0] {
		if i == 0 {
			rows[0] = [7, 8, 9]
		}
		x += 1
	}
	println(rows)
	mut items := [Item{
		values: [1, 2]
		items:  [Item{}]
	}]
	for mut x in items[0].values {
		x++
	}
	for i, mut x in items[0].fixed {
		x = i * 3
	}
	for mut item in items[0].items {
		item.values << 5
	}
	println(items[0].values)
	println(items[0].fixed)
	println(items[0].items[0].values)
	mut table := {
		'a': [1, 2]
	}
	for mut x in table['a'] {
		x++
	}
	for mut x in table['b'] {
		x++
	}
	println(table)
	mut matrix := [3][2]int{}
	for mut x in matrix[1] {
		x--
	}
	println(matrix)
}

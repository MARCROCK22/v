struct R {
mut:
	cols []int
	m    map[string][]int
}

struct A {
mut:
	rows []R
	grid [][]int
	maps map[int]string
	fix  [2][]int
}

fn change(mut a A, k int) int {
	a.rows = [R{
		cols: [k, k + 1]
		m:    {
			'a': [k, k * 2]
		}
	}, R{
		cols: [k + 2, k + 3]
	}]
	a.grid = [[k * 3, k * 4], [k * 5, k * 6]]
	a.maps = {
		1: 'k${k}'
	}
	a.fix[1] = [k * 7, k * 8]
	return 1
}

fn grow(mut l [][]int) int {
	l << [7, 8]
	l[0] = [5, 6]
	return 1
}

struct T {
	a &A
}

fn through(t &T, mut a A) int {
	return t.a.rows[1].cols[change(mut a, 50)]
}

fn main() {
	mut a := A{
		rows: [R{}, R{}]
		grid: [[1, 2], [3, 4]]
	}
	i := 1
	change(mut a, 5)
	println(a.rows[1].cols[change(mut a, 10)])
	println(a.rows[i].cols[change(mut a, 20)])
	println(a.grid[i][change(mut a, 30)])
	println(a.grid[0][change(mut a, 40)])
	println(a.maps[change(mut a, 50)])
	mut l := [[1, 2], [3, 4]]
	println(l[0][grow(mut l)])
	l = [[1, 2]]
	println(l[i - 1][grow(mut l)])
	l = [[1, 2]]
	println(l[grow(mut l)][0])
	println(through(&T{ a: &a }, mut a))
	println(a.grid[i][change(mut a, 70)..])
	println(a.grid[i][..change(mut a, 80)])
	println(a.rows[0].m['a'][change(mut a, 110)])
	println(a.rows[0].cols[change(mut a, 120)..].len)
	mut b := [change(mut a, 130)]
	b = a.grid[i][0..change(mut a, 140)].clone()
	println(b)
}

type Items = []int

fn main() {
	mut a := Items([4, 5, 6])
	if a.last() + 1 > 6 {
		println('big')
	}
	for i in 0 .. a.first() - 2 {
		println(i)
	}
	println(match a.last() + 1 {
		7 { 'seven' }
		else { 'other' }
	})
	println('${a.last() + 1}')
}

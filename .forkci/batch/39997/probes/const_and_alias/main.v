type Triple = [3]int
type Row = [2]int
type CustomSearch = [2]int

fn (c CustomSearch) index(x int) int {
	return 100 + x
}

struct AliasHolder {
	vals  Triple
	pairs [2]Row
}

const const_nums = [10, 20, 10]!
const const_triple = Triple([4, 5, 6]!)

fn search_alias_ptr(p &Triple, x int) int {
	return p.index(x)
}

fn main() {
	println(const_nums.index(20))
	println(const_nums.last_index(10))
	println(const_nums.contains(20))
	println(const_triple.index(5))

	tr := Triple([4, 5, 4]!)
	println(tr.index(5))
	println(tr.last_index(4))
	println(tr.contains(5))
	println(search_alias_ptr(&tr, 5))

	ah := AliasHolder{
		vals:  Triple([7, 8, 7]!)
		pairs: [Row([1, 2]!), Row([3, 4]!)]!
	}
	println(ah.vals.last_index(7))
	println(ah.vals.contains(8))
	println(ah.pairs[1].index(4))

	cs := CustomSearch([1, 2]!)
	println(cs.index(5))
}

fn make_dyn() []int {
	return [10, 20]
}

const dyn_fn = make_dyn()
const dyn_clone = [1, 2]!.clone()
const dyn_filter = [1, 2, 3]!.filter(it > 1)
const dyn_sorted = [3, 1, 2]!.sorted()
const lit_fixed = [8, 9]!
const lit_dyn = [8, 9]

fn main() {
	println('${dyn_fn}')
	println('${dyn_clone}')
	println('${dyn_filter}')
	println('${dyn_sorted}')
	println('${lit_fixed}')
	println('${lit_dyn}')
	println(typeof(dyn_fn).name)
	println(typeof(dyn_clone).name)
	println(typeof(dyn_filter).name)
	println(typeof(dyn_sorted).name)
}

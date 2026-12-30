fn main() {
	mut o := ?int(1)
	mut l := ?[]int([1])
	f := fn [mut o, mut l] () string {
		if o != none && l != none {
			o++
			l << o
			return '${o} ${l}'
		}
		return 'none'
	}
	println(f())
	println(f())
	println('${o or { 0 }} ${l or { [] }}')
}

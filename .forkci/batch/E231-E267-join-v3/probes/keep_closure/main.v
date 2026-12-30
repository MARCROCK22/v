fn main() {
	list := ['a']
	read := fn [list] (i int) string {
		return list[i] or { 'none' }
	}
	println(read(0) + read(1))
}

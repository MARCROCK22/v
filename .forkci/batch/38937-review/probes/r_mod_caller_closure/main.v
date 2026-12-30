import m

fn other() !string {
	return error('mine')
}

fn nine() ?int {
	return 9
}

fn no() bool {
	return false
}

fn main() {
	k := 2
	f := fn [k] () int {
		return m.Box{ k: k }.v[0] + k
	}
	println(f())
}

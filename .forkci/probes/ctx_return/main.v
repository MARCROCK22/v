fn same[T](x T) T {
	return x
}

fn need(s string) string {
	return s
}

fn show[T](x T) string {
	return same(x).str()
}

fn show_opt[T](x T) ?string {
	return same(x).str()
}

fn show_res[T](x T) !string {
	return '${same(x)}'
}

fn ptr[T](x T) string {
	y := same(x)
	return need(same(&y).str())
}

struct Rec {
	s string
}

fn rec[T](x T) Rec {
	return Rec{
		s: same(x).str()
	}
}

fn main() {
	println(show('s') + show(1.5))
	println(show_opt('s')? + show_opt(1.5)?)
	println(show_res('s')! + show_res(1.5)!)
	println(rec('s').s + rec(1.5).s)
	println(ptr('s') + ptr(1.5))
}

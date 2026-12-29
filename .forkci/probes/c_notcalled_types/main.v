struct S { n int }
fn (s S) one() string { return '1' }
fn (s S) two(a int, b string) int { return a }
fn (s &S) ptr() {}
fn (mut s S) chg() { }
fn (s S) opt() ?int { return none }
fn (s S) res() !string { return error('bad') }
fn main() {
	mut s := S{3}
	$for m in S.methods {
		$if m.return_type is string { println(s.$m()) }
		$else $if m.return_type is ?int { x := s.$m() or { -1 } println(x) }
		$else $if m.return_type is !string { y := s.$m() or { err.msg() } println(y) }
		$else { println(m.name + ' ' + m.args.len.str()) }
	}
}

fn helper() string { return 'helper' }
struct Hold {
	cb fn () string = fn () string { return helper() }
}
h := Hold{}
println(h.cb())

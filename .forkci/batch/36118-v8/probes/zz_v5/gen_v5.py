# gen_v5.py <out dir>: the cells of ../zz_matrix/gen.py plus forms of `as Bound[T]`, `is Bound[T]` and `err is Failed[T]`; prints the near ones.
import os
HERE = os.path.dirname(os.path.abspath(__file__))
src = open(HERE + '/../zz_matrix/gen.py').read()
assert src.count('\nFIELDS = ') == 1
MORE = r'''
G = "pub fn (b Bound[T]) get() T {\n\treturn b.proto\n}\n\npub fn (b Bound[T]) same(o Bound[T]) Bound[T] {\n\treturn o\n}\n\npub struct Holder[T] {\npub:\n\tb Bound[T]\n}\n\nfn open[T](b Bound[T]) string {\n\treturn desc(b.proto) + 'o'\n}\n\nfn back[T](i Invoker) Bound[T] {\n\treturn i as Bound[T]\n}\n\nfn (h Holder[T]) take(i Invoker) T {\n\treturn (i as Bound[T]).proto\n}\n\n"
F = "pub struct Failed[T] {\n\tError\npub:\n\tproto T\n}\n\npub fn (f Failed[T]) msg() string {\n\treturn 'failed'\n}\n\nfn fail[T](v T) ! {\n\treturn Failed[T]{\n\t\tproto: v\n\t}\n}\n\n"
def body(s): return G + R % (I + s)
NEW = {
 'as_call': body("\treturn desc((i as Bound[T]).proto) + (i as Bound[T]).invoke()"),
 'as_get': body("\tb := i as Bound[T]\n\treturn desc(b.get()) + desc((i as Bound[T]).get())"),
 'as_ptr': body("\tb := i as &Bound[T]\n\treturn desc(b.proto) + b.invoke()"),
 'as_mut': body("\tmut b := i as Bound[T]\n\tb = Bound[T]{\n\t\tproto: conv(b.proto)\n\t}\n\treturn desc(b.proto)"),
 'as_open': body("\treturn open(i as Bound[T]) + open[T](i as Bound[T])"),
 'as_list': body("\tl := [i as Bound[T]]\n\treturn desc(l[0].proto) + l.len.str()"),
 'as_field': body("\th := Holder[T]{\n\t\tb: i as Bound[T]\n\t}\n\treturn desc(h.b.proto)"),
 'as_ret': body("\tb := back[T](i)\n\treturn desc(b.proto)"),
 'as_recv': body("\treturn desc(Holder[T]{\n\t\tb: Bound[T]{\n\t\t\tproto: v\n\t\t}\n\t}.take(i))"),
 'as_same': body("\tb := i as Bound[T]\n\treturn desc(b.same(i as Bound[T]).proto)"),
 'as_clo': body("\tf := fn [i] [T]() T {\n\t\treturn (i as Bound[T]).proto\n\t}\n\treturn desc(f())"),
 'as_conv': body("\treturn desc(conv((i as Bound[T]).proto))"),
 'as_if': body("\tb := if v2 := maybe[T](i) { v2 } else { i as Bound[T] }\n\treturn desc(b.proto)") + "\nfn maybe[T](i Invoker) ?Bound[T] {\n\tif i is Bound[T] {\n\t\treturn i\n\t}\n\treturn none\n}\n",
 'as_both': body("\tj := Invoker(Bound[LBAN]{})\n\tb := i as Bound[T]\n\tc := j as Bound[LBAN]\n\treturn desc(b.proto) + ' ' + desc(c.proto) + ' ${j is Bound[T]} ${i is Bound[LBAN]}'"),
 'as_arr': R % "\ti := Invoker(Bound[[]T]{\n\t\tproto: [v]\n\t})\n\tb := i as Bound[[]T]\n\treturn desc(b.proto[0]) + b.proto.len.str()",
 'as_map': R % "\ti := Invoker(Bound[map[string]T]{\n\t\tproto: {\n\t\t\t'a': v\n\t\t}\n\t})\n\tb := i as Bound[map[string]T]\n\tfor _, x in b.proto {\n\t\treturn desc(x)\n\t}\n\treturn 'none'",
 'as_opt': R % "\ti := Invoker(Bound[?T]{\n\t\tproto: v\n\t})\n\tb := i as Bound[?T]\n\tx := b.proto or { return 'none' }\n\treturn desc(x)",
 'as_two': R % "\ti := Invoker(Bound[Bound[T]]{\n\t\tproto: Bound[T]{\n\t\t\tproto: v\n\t\t}\n\t})\n\tb := i as Bound[Bound[T]]\n\treturn desc(b.proto.proto)",
 'as_pair': R % "\ti := Invoker(Pair[T, LBAN]{\n\t\ta: v\n\t})\n\tj := Invoker(Pair[LBAN, T]{\n\t\tb: v\n\t})\n\tx := i as Pair[T, LBAN]\n\ty := j as Pair[LBAN, T]\n\treturn desc(x.a) + desc(y.b)",
 'is_open': body("\tif i is Bound[T] {\n\t\treturn open(i) + desc(i.get()) + desc(i.same(i).proto)\n\t}\n\treturn 'none'"),
 'is_or': body("\treturn '${i is Bound[T] || i is Bound[int]} ${i !is Bound[T] && i !is Bound[int]}'"),
 'is_mut': body("\tmut j := i\n\tif mut j is Bound[T] {\n\t\treturn desc(j.proto) + j.invoke()\n\t}\n\treturn 'none'"),
 'err_is': F + R % "\tfail(v) or { return '${err is Failed[T]} ${err !is Failed[T]} ${err.msg()}' }\n\treturn 'none'",
 'err_smart': F + R % "\tfail(v) or {\n\t\tif err is Failed[T] {\n\t\t\treturn desc(err.proto)\n\t\t}\n\t\treturn 'other'\n\t}\n\treturn 'none'",
 'err_as': F + R % "\tfail(v) or {\n\t\tf := err as Failed[T]\n\t\treturn desc(f.proto)\n\t}\n\treturn 'none'",
}
C.update(NEW)
'''
exec(compile(src.replace('\nFIELDS = ', MORE + '\nFIELDS = '), 'gen.py', 'exec'))
OLD = ['is', 'as', 'smart', 'sel', 'sela', 'isfor', 'recv', 'lit', 'badas', 'badas2', 'namesis', 'namesas', 'nopt', 'nptr', 'nfn', 'narr', 'nmap', 'nested', 'pair', 'isclo', 'isfilter', 'anyas', 'giface', 'match']
have = set(cells)
for k in ['st', 'sc', 'as', 'en', 'ar', 'ge', 'ai', 'ba', 'su']:
    for c in list(NEW) + OLD:
        if f'{c}__{k}__st' in have: print(('new ' if c in NEW else 'old ') + f'{c}__{k}__st')

from std.python import Python
from std.testing import TestSuite, assert_equal, assert_equal_pyobj, assert_raises


fn linear_comb(a: Int, x: Int, b: Int) -> Int:
    return a * x + b


fn apply_thin(f: fn(Int, Int, Int) thin -> Int, x: Int) -> Int:
    return f(3, x, 2)


def add_py(a, b):
    return a + b


def fib_py(n):
    if n <= 1:
        return n
    return fib_py(n - 1) + fib_py(n - 2)


def conditional_py(flag):
    if flag:
        return 77


def sum_variadic(head, *tail, **named):
    var acc = head
    for v in tail:
        acc = acc + v
    for entry in named.items():
        acc = acc + entry.value
    return acc


def throw_if_zero(x):
    if x == 0:
        raise Error("division by zero")
    return 100 // x


struct AffineMap:
    var slope: Int
    var intercept: Int

    fn __init__(out self, slope: Int, intercept: Int):
        self.slope = slope
        self.intercept = intercept

    fn eval_int(self, x: Int) -> Int:
        return self.slope * x + self.intercept

    def eval_py(self, x):
        return self.slope * x + self.intercept


def test_fn_strict_and_thin():
    assert_equal(linear_comb(4, 5, 6), 26)
    assert_equal(apply_thin(linear_comb, 10), 32)


def test_def_untyped_args_and_return():
    assert_equal_pyobj(add_py(19, 23), 42)
    assert_equal_pyobj(add_py("jo", "jo"), "jojo")
    assert_equal_pyobj(fib_py(8), 21)


def test_def_conditional_fallthrough():
    assert_equal_pyobj(conditional_py(True), 77)
    assert_equal(String(conditional_py(False)), "None")


def test_def_variadic_args_and_kwargs():
    assert_equal_pyobj(sum_variadic(1, 2, 3, extra=4, more=5), 15)


def test_def_implicit_raises():
    assert_equal_pyobj(throw_if_zero(4), 25)
    with assert_raises(contains="division by zero"):
        _ = throw_if_zero(0)


def test_struct_fn_and_def_methods():
    var m = AffineMap(5, 3)
    assert_equal(m.eval_int(8), 43)
    assert_equal_pyobj(m.eval_py(8), 43)
    var py_math = Python.import_module("math")
    assert_equal_pyobj(m.eval_py(py_math.sqrt(16)), 23.0)


def main():
    TestSuite.discover_tests[__functions_in_module()]().run()

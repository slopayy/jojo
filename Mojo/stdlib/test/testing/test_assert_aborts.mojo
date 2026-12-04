# ===----------------------------------------------------------------------=== #
# Copyright (c) 2026, Modular Inc. All rights reserved.
#
# Licensed under the Apache License v2.0 with LLVM Exceptions:
# https://llvm.org/LICENSE.txt
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
# ===----------------------------------------------------------------------=== #

from std.os import abort
from std.testing import assert_raises, _assert_aborts, TestSuite
from std.time import sleep


fn test_passes_when_closure_aborts() raises:
    fn aborts():
        abort("assert_aborts self-test: aborted as expected")

    _assert_aborts(
        aborts, contains="assert_aborts self-test: aborted as expected"
    )


fn test_passes_when_capturing_closure_aborts() raises:
    var name = "mojo"

    fn aborts() {imm}:
        abort(name)

    _assert_aborts(aborts, contains=name)


fn test_passes_when_closure_aborts_and_no_contains_given() raises:
    fn aborts():
        abort("assert_aborts self-test: message is irrelevant here")

    _assert_aborts(aborts)


fn test_raises_when_closure_does_not_abort() raises:
    fn does_not_abort():
        pass

    with assert_raises(contains="expected the process to abort"):
        _assert_aborts(does_not_abort, contains="this message is never checked")


fn test_raises_when_message_does_not_match() raises:
    fn aborts_with_a_different_message():
        abort("assert_aborts self-test: the real failure message")

    with assert_raises(contains="did not contain the expected message"):
        _assert_aborts(
            aborts_with_a_different_message,
            contains="this text will never appear",
        )


fn test_raises_when_closure_does_not_abort_in_time() raises:
    fn hangs():
        sleep(3600.0)

    with assert_raises(contains="was still running after"):
        _assert_aborts(hangs, timeout=0.5)


fn test_distinguishes_iterations_of_the_same_loop() raises:
    for name in [
        "assert_aborts self-test: loop case 0",
        "assert_aborts self-test: loop case 1",
        "assert_aborts self-test: loop case 2",
    ]:

        fn aborts() {imm}:
            abort(name)

        _assert_aborts(aborts, contains=name)


fn main() raises:
    TestSuite.discover_tests[__functions_in_module()]().run()

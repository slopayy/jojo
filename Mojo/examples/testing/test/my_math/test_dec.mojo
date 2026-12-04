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

from my_math import dec
from std.testing import assert_equal, assert_raises, TestSuite


fn test_dec_valid() raises:
    assert_equal(dec(1), 0)
    assert_equal(dec(0), -1)


fn test_dec_min() raises:
    with assert_raises():
        # Assign the return value to the discard pattern to prevent the Mojo
        # compiler from warning that it is unused.
        _ = dec(Int.MIN)


fn main() raises:
    TestSuite.discover_tests[__functions_in_module()]().run()

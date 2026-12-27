#!/usr/bin/env python3
"""Tests tools/check-pak.py on invented paks. Needs Python 3.8 or newer, nothing else.

usage: python3 tests/test-check-pak.py
"""
import importlib.util
import os
import struct
import tempfile
import unittest
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
EXAMPLES = os.path.join(HERE, "example-paks")
spec = importlib.util.spec_from_file_location("check_pak", os.path.join(HERE, "..", "tools", "check-pak.py"))
check_pak = importlib.util.module_from_spec(spec)
spec.loader.exec_module(check_pak)


def program_that_needs(library):
    """A made-up 64-bit program with nothing in it but the list of libraries it asks for."""
    names = b"\0" + library.encode() + b"\0"
    header, table = 64, 2 * 56
    strings_at = header + table
    dynamic_at = strings_at + len(names)
    dynamic = struct.pack("<QQQQQQ", 5, strings_at, 1, 1, 0, 0)
    size = dynamic_at + len(dynamic)
    head = b"\x7fELF\x02\x01\x01" + bytes(9)
    head += struct.pack("<HHIQQQIHHHHHH", 2, 183, 1, 0, header, 0, 0, 64, 56, 2, 0, 0, 0)
    load = struct.pack("<IIQQQQQQ", 1, 4, 0, 0, 0, size, size, 4096)
    dyn = struct.pack("<IIQQQQQQ", 2, 4, dynamic_at, dynamic_at, dynamic_at, len(dynamic), len(dynamic), 8)
    return head + load + dyn + names + dynamic


class CheckPak(unittest.TestCase):
    def setUp(self):
        self.folder = tempfile.TemporaryDirectory()
        self.addCleanup(self.folder.cleanup)

    def zipped(self, name, files):
        path = os.path.join(self.folder.name, name)
        with zipfile.ZipFile(path, "w") as z:
            for inside, data in files.items():
                z.writestr(inside, data)
        return path

    def verdict(self, path):
        return check_pak.check(path)[2]

    def reasons(self, path):
        return " ".join(check_pak.check(path)[3])

    def example(self, name):
        return os.path.join(EXAMPLES, name)

    def test_a_pak_that_keeps_to_itself(self):
        self.assertEqual(self.verdict(self.example("toast-timer.pak")), "Should run as it is")

    def test_a_pak_that_looks_at_nextuis_address(self):
        path = self.example("moon-phase.pak")
        self.assertEqual(self.verdict(path), "Should run with NX Compat")
        self.assertIn("/res/font1.ttf", self.reasons(path))
        self.assertIn("/bin/nextval.elf", self.reasons(path))

    def test_a_pak_that_waits_for_nextuis_launcher(self):
        path = self.example("night-watch.pak")
        self.assertEqual(self.verdict(path), "Should run in part")
        self.assertIn("post-resume.d", self.reasons(path))

    def test_a_pak_whose_name_is_taken(self):
        self.assertEqual(self.verdict(self.example("files.pak")), "Already built in")

    def test_a_pak_that_brings_nextui_back(self):
        path = self.zipped("updater.zip", {"pak.json": '{"name": "Updater"}', "launch.sh": "#!/bin/sh\n"})
        self.assertEqual(self.verdict(path), "Leave it out")

    def test_name_and_version_come_from_the_pak(self):
        self.assertEqual(check_pak.check(self.example("moon-phase.pak"))[:2], ("Moon Phase", "v0.3.1"))

    def test_a_pak_without_a_name_takes_the_name_of_its_folder(self):
        path = self.zipped("x.zip", {"Tools/tg5040/Dust Finder.pak/launch.sh": "#!/bin/sh\n"})
        self.assertEqual(check_pak.check(path)[0], "Dust Finder")

    def test_boot_scripts_need_nx_compat(self):
        path = self.zipped("early-bird.zip", {"launch.sh": 'mkdir -p "$USERDATA_PATH/.hooks/boot.d"\n'})
        self.assertEqual(self.verdict(path), "Should run with NX Compat")

    def test_the_missing_library_is_found_in_a_program(self):
        path = self.zipped("safe.zip", {"launch.sh": "./safe\n", "safe": program_that_needs("libcrypto.so.1.1")})
        self.assertEqual(self.verdict(path), "Should run with NX Compat")
        self.assertIn("libcrypto.so.1.1", self.reasons(path))

    def test_a_pak_that_brings_the_library_is_fine(self):
        program = program_that_needs("libcrypto.so.1.1")
        path = self.zipped("safe.zip", {"launch.sh": "./safe\n", "safe": program, "lib/libcrypto.so.1.1": b"\x7fELF"})
        self.assertEqual(self.verdict(path), "Should run as it is")

    def test_files_for_other_consoles_dont_count(self):
        path = self.zipped("two-homes.zip", {
            "launch.sh": "#!/bin/sh\n", "bin/tg5050/start.sh": "cat /mnt/SDCARD/.system/tg5040/res/font1.ttf\n"})
        self.assertEqual(self.verdict(path), "Should run as it is")

    def test_a_zip_that_isnt_a_pak(self):
        with self.assertRaises(ValueError):
            check_pak.check(self.zipped("holiday.zip", {"beach.txt": "sand"}))


if __name__ == "__main__":
    unittest.main()

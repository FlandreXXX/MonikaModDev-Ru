# -*- coding: utf-8 -*-
"""Исключает заменённые сценарии из локальной копии индекса scripts.rpa."""

import os
import pickle
import re
import sys
import zlib
from cStringIO import StringIO


class ArchiveIndex(pickle.Unpickler):
    def find_class(self, module, name):
        raise pickle.UnpicklingError("Индекс RPA содержит ссылку на внешний объект")


def filter_scripts(game):
    archive_path = os.path.join(game, "scripts.rpa")
    compiled_names = set()
    for directory, _, files in os.walk(game):
        for filename in files:
            if filename.endswith((".rpy", ".rpym")):
                path = os.path.relpath(os.path.join(directory, filename), game)
                name = path.replace(os.sep, "/").decode(sys.getfilesystemencoding())
                compiled_names.add(name.lower() + "c")

    with open(archive_path, "r+b") as archive:
        header = archive.readline()
        if not re.match(r"^RPA-3\.0 [0-9a-fA-F]{16} [0-9a-fA-F]{8}\n$", header):
            raise ValueError("Неподдерживаемый заголовок scripts.rpa, ожидается RPA-3.0")
        offset = int(header[8:24], 16)
        if not len(header) <= offset < os.fstat(archive.fileno()).st_size:
            raise ValueError("Недопустимое смещение индекса scripts.rpa")
        archive.seek(offset)
        index = ArchiveIndex(StringIO(zlib.decompress(archive.read()))).load()
        removed = sorted(name for name in index if name.lower() in compiled_names)
        for name in removed:
            del index[name]
        if removed:
            archive.seek(offset)
            archive.write(zlib.compress(pickle.dumps(index, protocol=2)))
            archive.truncate()

    for name in removed:
        print(name)


if __name__ == "__main__":
    filter_scripts(sys.argv[1])

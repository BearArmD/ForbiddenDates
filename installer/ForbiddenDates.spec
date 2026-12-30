# PyInstaller recipe for ForbiddenDates. Run build_exe.bat, which uses this file.
# Makes a folder (dist\ForbiddenDates) instead of one big file, and leaves UPX off:
# it starts faster and antivirus programs complain less.
import os
here = SPECPATH
a = Analysis([os.path.join(here, '..', 'forbiddendates.pyw')], pathex=[], binaries=[], datas=[], hiddenimports=[], excludes=[], noarchive=False)
pyz = PYZ(a.pure)
exe = EXE(pyz, a.scripts, [], exclude_binaries=True, name='ForbiddenDates', debug=False, strip=False, upx=False, console=False,
          icon=[os.path.join(here, 'ForbiddenDates.ico')], version=os.path.join(here, 'version_info.txt'))
coll = COLLECT(exe, a.binaries, a.datas, strip=False, upx=False, name='ForbiddenDates')

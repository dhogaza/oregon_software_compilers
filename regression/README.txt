Since this project is just a remnant of the original Oregon Software
technology, with the only surviving original sources being for our
Pascal cross-compiler hosted on VMS and targeting the MC68000 family
of microprocessors running Versados or our standalone real-time
library, the structure of these test directories reflect that.

The "src" and "data" directories are self-explanatory.

Both the native aarch64 and cross compiling mc68000 compilers are
hosted on arch64 darwin or linux only.  The two directories found
here are for the target.  Each target architecture has a
subdirectory for the target OSes.  versados for mc68000 and
darwin/linux for aarch64.

Of course, I have no copy of Versados available to me to run on
simulated mc68000 machines.  Nor do I have the source to the cross
assembler we provided to customers, so I can't assemble and test
the mc68000 compiler output.  Oh well.


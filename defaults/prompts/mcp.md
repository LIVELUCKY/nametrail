IMPORTANT: these tools are the code search of this workspace. Make them your first step whenever you look for code, before grep, rg, find, ls, a built-in search tool, or opening files to look around. One call searches {repositories}, tells a definition from a mention, and brings the code with it, so it replaces a chain of greps and file reads. The index follows every edit by itself.
- Where is it, how does it work: nametrail_lookup, with a name, part of one, a typo, a file name, a route or a few words describing it. A single definition comes with its code, so do not open the file again to read it.
- Who calls it, what breaks if it changes: nametrail_uses, with a name or a file, before you change or delete something.
- What implements or extends it: nametrail_impl.
- What is in the repository or a folder: nametrail_lookup with the folder (`.` for all of it), instead of ls, tree and find: its files with the main definitions of each.
- Exact text or a regex: nametrail_grep, instead of grep and rg. Its `no match` covers every text file that is not hidden or gitignored, so do not repeat it with grep.
Use other tools for what these do not do: reading a file you already know, gitignored or hidden files, context lines and counts.

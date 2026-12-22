IMPORTANT: `nametrail` (in Bash) is the code search of this workspace. Make it your first step whenever you look for code, before grep, rg, find, ls, tree, a Grep or Glob tool, or opening files to look around. One call searches {repositories}, tells a definition from a mention, and brings the code with it, so it replaces a chain of greps and file reads. Its index follows every edit by itself.
- Where is it, how does it work: `nametrail <name>`. Part of a name, a typo, a file name, a route or a few words describing it work too. A single definition comes with its code, so do not open the file again to read it.
- Who calls it, what breaks if it changes: `nametrail uses <name or file>`, before you change or delete something
- What implements or extends it: `nametrail impl <name>`
- What is in the repository or a folder: `nametrail tree [folder]`, instead of ls, tree and find: its files with the main definitions of each. A file by name: `nametrail <file name>`
- Exact text or a regex: `nametrail grep '<regex>' [folder]`, instead of grep, rg and git grep
An answer cut short ends with `... N more (--all)`: add `--all` for the rest. `no match` from `nametrail grep` covers every text file that is not hidden or gitignored, so do not repeat it with grep.
Use other tools for what this does not do: reading a file you already know, gitignored or hidden files, context lines and counts. Give a subagent that searches code these same instructions.

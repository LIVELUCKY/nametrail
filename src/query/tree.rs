//! `nametrail tree <folder>`: the files below a folder with the main definitions of each, so one call
//! shows how a code base is laid out. A tree too long for one answer is cut by depth, not at the end:
//! the folders below the deepest level that fits are one line each, with how many files they hold.

use std::collections::BTreeMap;

use super::stores;
use crate::model::Role;
use crate::workspace::Workspace;

/// Definitions named next to a file.
const NAMES: usize = 4;
/// Kinds that say little about what a file is for; a file with only these stands alone.
const MINOR_KINDS: [&str; 9] = [
    "heading",
    "key",
    "property",
    "variable",
    "constant",
    "module",
    "implementation",
    "field",
    "index",
];

#[derive(Default)]
struct Folder {
    folders: BTreeMap<String, Folder>,
    /// File name to the definitions shown next to it.
    files: BTreeMap<String, String>,
}

impl Folder {
    fn insert(&mut self, path: &str, names: String) {
        match path.split_once('/') {
            Some((first, rest)) => self
                .folders
                .entry(first.into())
                .or_default()
                .insert(rest, names),
            None => {
                self.files.insert(path.into(), names);
            }
        }
    }

    fn count(&self) -> usize {
        self.files.len() + self.folders.values().map(Folder::count).sum::<usize>()
    }

    fn depth(&self) -> usize {
        self.folders
            .values()
            .map(|f| 1 + f.depth())
            .max()
            .unwrap_or(0)
    }

    /// The lines of this folder with `levels` of folders below it opened.
    fn lines(&self, levels: usize, indent: usize, out: &mut Vec<String>) {
        let pad = "  ".repeat(indent);
        for (name, folder) in &self.folders {
            // A folder that holds only a folder shares its line.
            let (mut name, mut folder) = (name.clone(), folder);
            while folder.files.is_empty() && folder.folders.len() == 1 {
                let (inner, next) = folder.folders.iter().next().expect("one folder");
                name = format!("{name}/{inner}");
                folder = next;
            }
            if levels == 0 {
                let count = folder.count();
                let s = if count == 1 { "" } else { "s" };
                out.push(format!("{pad}{name}/ ({count} file{s})"));
            } else {
                out.push(format!("{pad}{name}/"));
                folder.lines(levels - 1, indent + 1, out);
            }
        }
        for (name, names) in &self.files {
            out.push(match names.is_empty() {
                true => format!("{pad}{name}"),
                false => format!("{pad}{name}: {names}"),
            });
        }
    }
}

/// The tree of `path` (`.` for the whole repository, `../server/src` for a sibling's folder); `None`
/// when no indexed file is below it.
pub fn tree(ws: &Workspace, path: &str, all: bool) -> Option<String> {
    let own_root = ws.project.root.to_string_lossy();
    let asked = path.strip_prefix(own_root.as_ref()).unwrap_or(path);
    let asked = match asked != path {
        true => asked.trim_start_matches('/'),
        false => asked.strip_prefix("./").unwrap_or(asked),
    };
    let asked = asked.trim_end_matches('/');
    let asked = if asked == "." { "" } else { asked };

    for (repo, store) in stores(ws) {
        let folder = match &repo {
            None => asked,
            Some(name) => match asked.strip_prefix(name.as_str()) {
                Some("") => "",
                Some(rest) if rest.starts_with('/') => &rest[1..],
                _ => continue,
            },
        };
        let prefix = match folder {
            "" => String::new(),
            folder => format!("{folder}/"),
        };
        let mut names: BTreeMap<String, Vec<String>> = BTreeMap::new();
        for hit in store.under(folder).unwrap_or_default() {
            let symbol = hit.symbol;
            if symbol.role != Role::Definition || MINOR_KINDS.contains(&symbol.kind.as_str()) {
                continue;
            }
            let of_file = names.entry(hit.path).or_default();
            if !of_file.contains(&symbol.name) {
                of_file.push(symbol.name);
            }
        }
        let mut root = Folder::default();
        for file in store.files().unwrap_or_default() {
            let Some(rest) = file.path.strip_prefix(&prefix) else {
                continue;
            };
            let found = names.remove(&file.path).unwrap_or_default();
            let mut shown = found[..found.len().min(NAMES)].join(", ");
            if found.len() > NAMES {
                shown.push_str(&format!(", +{}", found.len() - NAMES));
            }
            root.insert(rest, shown);
        }
        let count = root.count();
        if count == 0 {
            continue;
        }

        let limit = ws.config.settings.limits.answer_lines;
        let lines_at = |levels: usize| {
            let mut lines = Vec::new();
            root.lines(levels, 0, &mut lines);
            lines
        };
        let deepest = root.depth();
        let mut lines = lines_at(if all { deepest } else { 0 });
        let mut opened = if all { deepest } else { 0 };
        while !all && opened < deepest {
            let more = lines_at(opened + 1);
            if more.len() > limit {
                break;
            }
            (lines, opened) = (more, opened + 1);
        }
        let shown = match &repo {
            Some(name) if folder.is_empty() => format!("{name}/"),
            Some(name) => format!("{name}/{prefix}"),
            None if folder.is_empty() => "./".into(),
            None => prefix,
        };
        let s = if count == 1 { "" } else { "s" };
        let mut out = format!("# tree {shown} ({count} file{s}, gitignored excluded)\n");
        let cut = match all {
            true => 0,
            false => lines.len().saturating_sub(limit),
        };
        lines.truncate(lines.len() - cut);
        for line in lines {
            out.push_str(&line);
            out.push('\n');
        }
        if cut > 0 {
            out.push_str(&format!("... {cut} more (--all)\n"));
        } else if opened < deepest {
            out.push_str("... name a folder to open it, or --all\n");
        }
        return Some(out);
    }
    None
}

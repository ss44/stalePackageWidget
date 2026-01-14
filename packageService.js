.pragma library

/**
 * Runs a process to count stale packages.
 * @param {Object} procRunner - The Proc singleton or object with runCommand method.
 * @param {string} command - The command to execute.
 * @param {function} callback - Function called with the count (int).
 */
function stalePackageCount(command, callback) {
    if (!command) {
        callback(0);
        return;
    }
    
    // Use a random ID or unique ID for this check if needed, 
    // but here we pass null to let Proc generate one or use a consistent one?
    // Proc.runCommand(id, command, callback, debounceMs, timeoutMs)
    // If we want to debounce specific to the command, we might need a stable ID.
    // For now, let's use the command itself as part of ID or just random (null).
    
    procRunner.runCommand(command, function(stdout, exitCode) {
        if (exitCode !== 0) {
            callback(0);
            return;
        }
        
        var count = parseInt(stdout.trim());
        if (isNaN(count)) {
            callback(0);
        } else {
            callback(count);
        }
    });
}

/**
 * Runs a process to list stale packages.
 * @param {Object} procRunner - The Proc singleton or object with runCommand method.
 * @param {string} command - The command to execute.
 * @param {function} callback - Function called with the list (array of strings).
 */
function stalePackagesList(command, callback) {
    if (!command) {
        callback([]);
        return;
    }

    procRunner.runCommand(null, command, function(stdout, exitCode) {
        if (exitCode !== 0) {
            callback([]);
            return;
        }

        var lines = stdout.trim().split('\n');
        var result = [];
        for (var i = 0; i < lines.length; ++i) {
            var line = lines[i].trim();
            if (line.length > 0) {
                result.push(line);
            }
        }
        callback(result);
    });
}

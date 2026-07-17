--[[
* chance - An Ashita v4 addon
*
* Adds a /chance command that executes any other command with a given
* percent probability. Useful for macros that should only occasionally
* fire a chat line.
*
* Usage:
*   /chance <percent> <command>
*
* Examples:
*   /chance 5 /p Casting Raise, don't die again!
*   /chance 2.5 /shout Anyone need a teleport?
*   /chance 10 /wave
*
* Percent may be a decimal (e.g. 2.5) and must be > 0 and <= 100.
--]]

addon.name    = 'chance';
addon.author  = 'you';
addon.version = '1.0';
addon.desc    = 'Executes a command with a given percent chance.';
addon.link    = '';

require('common');
local chat = require('chat');

-- Seed the RNG once on load..
math.randomseed(os.time());
-- Burn a few values; some Lua RNG implementations have weak first rolls..
math.random(); math.random(); math.random();

--[[
* Prints the addon usage help.
--]]
local function print_help()
    print(chat.header(addon.name) .. chat.message('Usage: ') .. chat.color1(2, '/chance <percent> <command>'));
    print(chat.header(addon.name) .. chat.message('Example: ') .. chat.color1(2, '/chance 5 /p Casting Raise, don\'t die again!'));
end

--[[
* event: command
* desc : Called when the client is handling a command.
--]]
ashita.events.register('command', 'chance_command_cb', function (e)
    -- Parse the command arguments..
    local args = e.command:args();
    if (#args == 0 or args[1]:lower() ~= '/chance') then
        return;
    end

    -- This command is handled by this addon; block it from the client..
    e.blocked = true;

    if (#args < 3) then
        print_help();
        return;
    end

    -- Validate the percent argument..
    local pct = tonumber(args[2]);
    if (pct == nil or pct <= 0 or pct > 100) then
        print(chat.header(addon.name) .. chat.error('Invalid percent: ') .. chat.color1(2, tostring(args[2])));
        print_help();
        return;
    end

    -- Grab everything after the percent as the raw command string,
    -- preserving original spacing and quotes..
    local cmd = e.command:match('^/%S+%s+%S+%s+(.+)$');
    if (cmd == nil or cmd:len() == 0) then
        print_help();
        return;
    end

    -- Require the inner command to include its leading slash..
    if (cmd:sub(1, 1) ~= '/') then
        print(chat.header(addon.name) .. chat.error('Command must start with a slash: ') .. chat.color1(2, cmd));
        print_help();
        return;
    end

    -- Roll the dice; only queue the command if the roll succeeds..
    if (math.random() < (pct / 100.0)) then
        AshitaCore:GetChatManager():QueueCommand(1, cmd);
    end
end);

fx_version 'cerulean'
game 'gta5'

-- This optional stub syncs artwork into its own packfile from kora_inventory.
kora_inventory_image_stub 'yes'
files {
    'web/images/.gitkeep',
    'web/images/*',
    'web/images/**/*'
}

server_script 'image_sync.lua'

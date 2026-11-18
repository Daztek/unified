const string NWNX_Vault = "NWNX_Vault";

const int NWNX_VAULT_EVENT_TYPE_CREATED = 1;
const int NWNX_VAULT_EVENT_TYPE_LOGIN = 2;
const int NWNX_VAULT_EVENT_TYPE_LOGOUT = 3;
const int NWNX_VAULT_EVENT_TYPE_MIGRATED = 4;

// Switch oPlayer's character to another one.
// - oPlayer: The player.
// - nCharacterId: The Id of the character in the server vault database.
// - bSaveCurrentCharacter: TRUE to save the current character.
void NWNX_Vault_SwitchCharacter(object oPlayer, int nCharacterId, int bSaveCurrentCharacter = TRUE);

// Get oPlayer's character as json.
// - oPlayer: A player character.
// * Returns: The player character as json or JsonNull().
json NWNX_Vault_GetCharacterJson(object oPlayer);

void NWNX_Vault_SwitchCharacter(object oPlayer, int nCharacterId, int bSaveCurrentCharacter = TRUE)
{
    NWNXPushInt(bSaveCurrentCharacter);
    NWNXPushInt(nCharacterId);
    NWNXPushObject(oPlayer);
    NWNXCall(NWNX_Vault, "SwitchCharacter");
}

json NWNX_Vault_GetCharacterJson(object oPlayer)
{
    NWNXPushObject(oPlayer);
    NWNXCall(NWNX_Vault, "GetCharacterJson");
    return NWNXPopJson();
}

## Set the intitial Values for Outpot to Null for subsequent Runs in ISE and set Arrays for regular picks
#
$DurgeTav = @("Durge","Tav")
$Races = @("Human", "Elf", "Drow", "Half-Ef", "Half-Orc", "Halfling", "Dwarf", "Gnome", "Tiefling", "Githyanki", "Dragonborn")
$RaceTAV = $Null
$Classes = @("Barbarian","Bard","Cleric","Druid","Fighter","Monk","Paladin","Ranger","Rogue","Sorcerer","Warlock","Wizard")
$ClassTAV = $Null
$Companions = @("Lae'zel","Shadowheart","Wyll","Karlach","Gale","Astarion","Halsin","Jaheira","Minsc","Minthara")
$BackupHireling = @("Brinna","Danton","Eldra","Fuzzalump","Jacelyn","Kerz","Kree","Maddala","Sina","Varanna","Ver'yll","Zenith")
$FinalCompanions = @()
$FinalcompanionText = $null
#
################### Set the following Value to $true if you want to potentially use Hirelings as permanent Party Members. Default is $false ##########################
#
    [bool]$PermanentHirelings = $false
#
######################################################################################################################################################################

$DurgeTav = Get-Random $DurgeTav

## Pick Race and check for Races without Subraces
$RaceTav = Get-Random $Races

if (($RaceTAV -eq "Human") -or ($RaceTAV -eq "Half-Orc") -or ($RaceTAV -eq "Githyanki")){

## Basic Race, no action needed and exit out of check

}

#Go into Subrace Check

Else{

## Elf
if ($RaceTav -eq "Elf"){

$Subraces = @("High Elf", "Wood Elf")
$RaceTav = Get-Random $Subraces

}

## Drow
if ($RaceTav -eq "Drow"){

$Subraces = @("Lolth-Sworn Drow", "Seldarine Drow")
$RaceTav = Get-Random $Subraces

}

##Half-Elf
if ($RaceTav -eq "Half-Elf"){

$Subraces = @("High Half-Elf", "Wood Half-Elf", "Drow Half-Elf")
$RaceTav = Get-Random $Subraces

}

##Halfling
if ($RaceTav -eq "Halfling"){

$Subraces = @("Lightfoot Halfling", "Strongheart Halfling")
$RaceTav = Get-Random $Subraces

}

##Dwarf
if ($RaceTav -eq "Dwarf"){

$Subraces = @("Gold Dwarf", "Shield Dwarf", "Duergar")
$RaceTav = Get-Random $Subraces

}

##Gnome
if ($RaceTav -eq "Gnome"){

$Subraces = @("Forest Gnome", "Deep Gnome", "Rock Gnome")
$RaceTav = Get-Random $Subraces

}


##Tiefling
if ($RaceTav -eq "Tiefling"){

$Subraces = @("Asmodeus Tiefling", "Mephistopheles Tiefling", "Zariel Tiefling")
$RaceTav = Get-Random $Subraces

}


##Dragonborn
if ($RaceTav -eq "Dragonborn"){

$Subraces = @("Black Dragonborn", "Blue Dragonborn", "Brass Dragonborn", "Bronze Dragonborn", "Copper Dragonborn", "Gold Dragonborn", "Green Dragonborn", "Red Dragonborn", "Silver Dragonborn", "White Dragonborn")
$RaceTav = Get-Random $Subraces

}

}

## Randomize the Class from prepared Array
$ClassTAV = Get-Random $Classes

#######Randomize Subclass based on $Classes########

##Barbarian
if ($ClassTAV -eq "Barbarian"){

$Subclasses = @("Barbarian (Berserker)", "Barbarian (Giant)", "Barbarian (Wild Magic)", "Barbarian (Wildheart)")
$ClassTAV = Get-Random $Subclasses

}
##Bard
if ($ClassTAV -eq "Bard"){

$Subclasses = @("Bard (College of Glamour)", "Bard (College of Lore)", "Bard (College of Swords)", "Bard (College of Valour)")
$ClassTAV = Get-Random $Subclasses

}
##Cleric
if ($ClassTAV -eq "Cleric"){

$Subclasses = @("Cleric (Death)", "Cleric (Knowledge)", "Cleric (Life)", "Cleric (Light)", "Cleric (Nature)", "Cleric (Tempest)", "Cleric (Trickery)", "Cleric (War)")
$ClassTAV = Get-Random $Subclasses

}
##Druid
if ($ClassTAV -eq "Druid"){

$Subclasses = @("Druid (Circle of the Land)", "Druid (Circle of the Moon)", "Druid (Circle of the Spores)", "Druid (Circle of the Stars)")
$ClassTAV = Get-Random $Subclasses

}
##Fighter
if ($ClassTAV -eq "Fighter"){

$Subclasses = @("Fighter (Arcane Archer)", "Fighter (Battle Master)", "Fighter (Champion)", "Fighter (Eldritch Knight)")
$ClassTAV = Get-Random $Subclasses

}
##Monk
if ($ClassTAV -eq "Monk"){

$Subclasses = @("Monk (Way of the Drunken Master)", "Monk (Way of the Four Elements)", "Monk (Way of the Open Hand)", "Monk (Way of Shadow)")
$ClassTAV = Get-Random $Subclasses

}
##Paladin
if ($ClassTAV -eq "Paladin"){

$Subclasses = @("Paladin (Oath of Devotion)", "Paladin (Oath of the Ancients)", "Paladin (Oath of the Crown)", "Paladin (Oath of Vengeance)", "Paladin (Oathbreaker)")
$ClassTAV = Get-Random $Subclasses

}
##Ranger
if ($ClassTAV -eq "Ranger"){

$Subclasses = @("Ranger (Beast Master)", "Ranger (Gloom Stalker)", "Ranger (Hunter)", "Ranger (Swarmkeeper)")
$ClassTAV = Get-Random $Subclasses

}
##Rogue
if ($ClassTAV -eq "Rogue"){

$Subclasses = @("Rogue (Arcane Trickster)", "Rogue (Assassin)", "Rogue (Swashbuckler)", "Rogue (Thief)")
$ClassTAV = Get-Random $Subclasses

}
##Sorcerer
if ($ClassTAV -eq "Sorcerer"){

$Subclasses = @("Sorcerer (Draconic Bloodline)", "Sorcerer (Shadow Magic)", "Sorcerer (Storm Sorcery)", "Sorcerer (Wild Magic)")
$ClassTAV = Get-Random $Subclasses

}
##Warlock
if ($ClassTAV -eq "Warlock"){

$Subclasses = @("Warlock (The Archfey)", "Warlock (The Fiend)", "Warlock (The Great Old One)", "Warlock (The Hexblade)")
$ClassTAV = Get-Random $Subclasses

}
##Wizard
if ($ClassTAV -eq "Wizard"){

$Subclasses = @("Wizard (Abjuration)", "Wizard (Bladesinging)", "Wizard (Conjuration)", "Wizard (Divination)", "Wizard (Enchantment)", "Wizard (Evocation)", "Wizard (Illusion)", "Wizard (Necromancy)", "Wizard (Transmutation)")
$ClassTAV = Get-Random $Subclasses

}

####Randomize Companions based on $Permanenthirelings Setting and pick 3. Hirelings will be randomized for Members joining after Act 1.


## Check for PermanentHirelings and add to Companion pool on True
if($PermanentHirelings -eq $True){

$Companions = $Companions + $BackupHireling

}

## Pick Three Random Choices from Companion Pool

$ChosenCompanions = @(Get-Random $Companions -Count 3)

ForEach ($Companioncheck in $ChosenCompanions){

##Check if Companions Join after Act 1 are included

if (($Companioncheck -eq "Halsin") -or ($Companioncheck -eq "Jaheira") -or ($Companioncheck -eq "Minsc") -or ($Companioncheck -eq "Minthara")){


## Choose random Backup from Hireling List and Compare to chosen Final Party Choices to prevent duplicate Hirelings
$ChosenBackup = Get-Random $BackupHireling

While($ChosenCompanions -contains $Chosenbackup){

$ChosenBackup = Get-Random $BackupHireling

}

$FinalcompanionText = $Companioncheck + " with Hireling as backup: " + $ChosenBackup
$FinalCompanions = $FinalCompanions + $FinalcompanionText

}

Else{

$FinalCompanions = $FinalCompanions + $Companioncheck

}

}

##Present Randomized Choices
Write-Host ""
Write-Host "You will be:"
Write-Host "$DurgeTav" -ForegroundColor Green
Write-Host ""
Write-Host "Your race will be:"
Write-Host "$RaceTav" -ForegroundColor Green
Write-Host ""
Write-Host "Your Class will be:"
Write-Host "$ClassTav" -ForegroundColor Green
Write-Host ""
Write-Host "Your first Companion is:"
Write-Host $FinalCompanions[0] -ForegroundColor Green
Write-Host ""
Write-Host "Your Second Companion is:"
Write-Host $FinalCompanions[1] -ForegroundColor Green
Write-Host ""
Write-Host "Your Final Companion is:"
Write-Host $FinalCompanions[2] -ForegroundColor Green
Write-Host ""
Write-Host "Press any key to continue..."
Read-Host
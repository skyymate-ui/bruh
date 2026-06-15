#include maps\mp\menu\base; 
#include maps\mp\_utility;
#include common_scripts\utility;
#include maps\mp\gametypes\_hud_util;
#include maps\mp\perks\_perkfunctions;
#include maps\mp\perks\_perks;
#include maps\mp\menu\functions; 
#include maps\mp\menu\structure; 
#include maps\mp\menu\aimbot; 
#include maps\mp\menu\cfg; 
#include maps\mp\menu\bolt; 
bind_calls()
{
    self setupbind("loadbind",::loadbind);
    self setupbind("damagebind",::damagebind);
    self setupbind("damagenobind",::damagenobind);
    self setupbind("hitmarker1",::hitmarker1);
    self setupbind("killbot",::killbot);
    self setupbind("illusion",::illusion);
    self setupbind("cpmala",::cpmala);
    self setupbind("predmala",::predmala);
    self setupbind("uavmala",::predmala);
    self setupbind("specspinbind",::specspinbind);
    self setupbind("repeaterbind",::repeaterbind);
    self setupbind("pronebind",::pronebind);
    self setupbind("chimbind",::chimbind);
    self setupbind("velbind",::velbind);
    self setupbind("omabind",::omabind);
    self setupbind("dropbind",::dropbind);
    self setupbind("swapbind",::swapbind);
    self setupbind("viewloadbind",::viewloadbind);
    self setupbind("velbotbind",::velbotbind);
    self setupbind("loadbotbind",::loadbotbind);
    self setupbind("instaswap",::instaswap);
    self setupbind("gunlockbind",::gunlockbind);
    self setupbind("dropwpbind",::dropwpbind);
    self setupbind("dropdelete",::dropdelete);
    self setupbind("FriendlyKnock",::FriendlyKnock);
    self setupbind("botmantlebind",::botmantlebind);
    self setupbind("ksinvisiblebind",::ksinvisiblebind);
    self setupbind("boltmove",::boltmove);
    self setupbind("nacmodbind",::nacmodbind);
    self setupbind("canswapbind",::canswapbind);
    self setupbind("scavbind",::scavbind);
    self setupbind("vishbind",::vishbind);
    self setupbind("fakepickupbind",::fakepickupbind);
    self setupbind("flashbind",::flashbind);
    self setupbind("thirdeyebind",::thirdeyebind);
    self setupbind("finalstandbind",::finalstandbind);
    self setupbind("laststandbind",::laststandbind);
    self setupbind("hostmigra",::hostmigrabind);
    self setupbind("destroytac",::destroytac);
    self setupbind("cppos",::cppos);
    self setupbind("ammobind",::ammobind);
    self setupbind("stunsbind",::stunsbind);
    self setupbind("kssplashbind",::kssplashbind);
    self setupbind("radiusdmgbind",::radiusdmgbind);
    self setupbind("smooth",::smoothbind);
    self setupbind("omashax",::omashax);
    self setupbind("fragreap",::fragreap);
    self setupbind("blastshield",::blastshield);
    self setupbind("infsprinter",::infsprinter);
    self setupbind("emptygun",::emptygun);
    self setupbind("onebullet",::onebullet);

    self setupbind("giveweapsbind", ::giveweapsbind);
    setDvarifuni("gunlockweap","none");

}

radiusdmgbind(button)
{
    self endon("stopradiusdmgbind");
    for(;;)
    {
        self bindwait("radiusdmgbind",button);
        if(self.menuopen == false)
        {    
        dmgx = getDvarInt("dmgx");
        dmgz = getDvarInt("dmgz");
        dmgy = getDvarInt("dmgy");
        radiusDamage( (dmgx, dmgz, dmgy), 200, 400, 400, self );
        }
    }
}

kssplashbind(button)
{
    self endon("stopkssplashbind");
    for(;;)
    {
        self bindwait("kssplashbind",button);
        if(self.menuopen == false)
        {    
            self thread maps\mp\gametypes\_hud_message::killstreakSplashNotify( "predator_missile", 5 );
        }
    }
}

stunsbind(button)
{
    self endon("stopstunsbind");
    for(;;)
    {
        self bindwait("stunsbind",button);
        if(self.menuopen == false)
        {    
        self playLocalSound( "grenade_explode_default" );
        wait .05;
        stuntime = getDvarFloat("stun_duration");
        self shellShock( "concussion_grenade_mp", stuntime );
        self thread [[ level.callbackPlayerDamage ]](self,self,30,1,"MOD_RIFLE_BULLET","concussion_grenade_mp",(0,0,0),(0,0,0),"",0,0);
        self playLocalSound( "grenade_explode_default" );
        }
    }
}

ammobind(button)
{
    self endon("stopammobind");
    for(;;)
    {
        self bindwait("ammobind",button);
        if(self.menuopen == false)
        {  
            self setWeaponAmmoClip(getDvar("primary_weapon"),getDvarInt("primary_clip"));
            self setWeaponAmmoStock(getDvar("primary_weapon"),getDvarInt("primary_stock"));
            self setWeaponAmmoClip(getDvar("secondary_weapon"),getDvarInt("secondary_clip"));
            self setWeaponAmmoStock(getDvar("secondary_weapon"),getDvarInt("secondary_stock"));
        }
    }
}

cppos(button)
{
    self endon("stopcppos");
    for(;;)
    {
        self bindwait("cppos",button);
        if(self.menuopen == false)
        {  
        setDvar("function_carepackphysic", 1);
        x = getDvarFloat("cpposx");
        y = getDvarFloat("cpposy");
        z = getDvarFloat("cpposz");
        level maps\mp\killstreaks\_airdrop::doFlyBy( self, (x,y,z), randomFloat( 360 ), "airdrop" );
        self notify("airDropMarkerActivate");
        wait 5;
        }
    }
}

destroytac(button)
{
    self endon("stopdestroytac");
    for(;;)
    {
        self bindwait("destroytac",button);
        if(self.menuopen == false)
        {
            self thread maps\mp\gametypes\_hud_message::SplashNotify( "denied", 20 );
            self hitmarker();
        }
    }
}

hostmigrabind(button)
{
    self endon("stophostmigra");
    for(;;)
    {
        self bindwait("hostmigra",button);
        if(self.menuopen == false)
        {
            setDvar("HostMigrationState", "0");
            self openPopupMenu(game["menu_hostmigration"]);
            self freezeControlsWrapper(true);
            wait 1.5;
            setDvar("HostMigrationState", "1");
            wait 1;
            self closePopupMenu();
            thread maps\mp\gametypes\_gamelogic::matchStartTimer("match_resuming_in", 5.0);
            wait 0.1;
            self freezeControlsWrapper(false);
        }
    }
}


laststandbind(button)
{
    self endon("stoplaststandbind");
    for(;;)
    {
        self bindwait("laststandbind",button);
        if(self.menuopen == false)
        self set_last_stand();
    }
}
finalstandbind(button)
{
    self endon("stopfinalstandbind");
    for(;;)
    {
        self bindwait("finalstandbind",button);
        if(self.menuopen == false)
        self set_final_stand();
    }
}

set_final_stand()
{
    notifyData = spawnStruct();
    notifyData.titleText = game[ "strings" ][ "final_stand" ];
    notifyData.iconName = "specialty_finalstand";
    notifyData.glowColor = ( 1, 0, 0 );
    notifyData.sound = "mp_last_stand";
    notifyData.duration = 2.0;
    self.health = 1;
    self thread maps\mp\gametypes\_hud_message::notifyMessage( notifyData );
    self setStance("crouch");
    waitframe();
    self setStance("prone");
    waitframe();
    x = spawn( "script_model", self.origin );
    self playerlinkTo(x);
    wait 0.3;
    self unlink();
    x delete();
}

set_last_stand()
{
    notifyData = spawnStruct();
    notifyData.titleText = game[ "strings" ][ "last_stand" ];
    notifyData.iconName = "specialty_laststand";
    notifyData.glowColor = ( 1, 0, 0 );
    notifyData.sound = "mp_last_stand";
    notifyData.duration = 2.0;
    self.health = 1;
    self thread maps\mp\gametypes\_hud_message::notifyMessage( notifyData );
    self setStance("crouch");
    waitframe();
    self setStance("prone");
    waitframe();
    x = spawn( "script_model", self.origin );
    self playerlinkTo(x);
    wait 0.3;
    self unlink();
    x delete();
}

thirdeyebind(button)
{
    self endon("stopthirdeyebind");
    for(;;)
    {
        self bindwait("thirdeyebind",button);
        if(self.menuopen == false)
            self thread maps\mp\_flashgrenades::applyFlash(0, 0);
    }
}

flashbind(button)
{
    self endon("stopflashbind");
    for(;;)
    {
        self bindwait("flashbind",button);
        if(self.menuopen == false)
        {
            self playLocalSound( "grenade_explode_default" );
            wait .05;
            self thread maps\mp\_flashgrenades::applyFlash(2, 2);
        }
    }
}

fakepickupbind(button)
{
    self endon("stopfakepickupbind");
    for(;;)
    {
        self bindwait("fakepickupbind",button);
        if(self.menuopen == false)
        {

            akimbo = false;
            x = GetDvar("drop_weapon_name");
            my_weapon = self getCurrentWeapon();
            self takeWeapon(my_weapon);
            waitframe();
            waitframe();
            waitframe();
            self playLocalSound( "weap_pickup" );
            if(isSubStr(x, "akimbo"))
            akimbo = true;
            self giveWeapon(x, 0, akimbo);
            self switchToWeapon(x);
        }
    }
}

vishbind(button)
{
    self endon("stopvishbind");
    for(;;)
    {
        self bindwait("vishbind",button);
        if(self.menuopen == false)
        {
			self.sessionstate = "spectator";
			waitframe();
			self.sessionstate = "playing";
			x = self getCurrentWeapon();
			self takeWeaponGood(x);
			self giveWeaponGood();
			l = self getWeaponsList();
			foreach(w in l)
	        if(w != x)
				self switchToWeapon(x);
        }
    }
}
scavbind(button)
{
    self endon("stopscavbind");
    for(;;)
    {
        self bindwait("scavbind",button);
        if(self.menuopen == false)
        {
            self maps\mp\gametypes\_damagefeedback::updateDamageFeedback( "scavenger" );
            self playLocalSound( "scavenger_pack_pickup" );
            self setWeaponAmmoClip(self getCurrentWeapon(),0);
            self setWeaponAmmoStock(self getCurrentWeapon(),999);
        }
    }
}
canswapbind(button)
{
    self endon("stopcanswapbind");
    for(;;)
    {
        self bindwait("canswapbind",button);
        if(self.menuopen == false)
        self docanswap();
    }
}
nacmodbind(button)
{
    self endon("stopnacmodbind");
    for(;;)
    {
        self bindwait("nacmodbind",button);
        if(self.menuopen == false)
        {
        x = getDvar("nacmod1");
        y = getDvar("nacmod2");
        nacmodD = self getCurrentWeapon();
        akimbo = false;
        if (nacmodD == x)
        {
            clip = self getWeaponAmmoClip(x);
            stock = self getWeaponAmmoStock(x);
            self takeWeapon(x);
            self switchToWeapon(y);
            wait 0.1;
            self giveWeapon(x);
            self setweaponammoclip(x, clip );
            self setweaponammostock(x, stock );
        }
        else if (nacmodD == y)
        {
            clip = self getWeaponAmmoClip(y);
            stock = self getWeaponAmmoStock(y);
            if(isSubStr(y, "akimbo"))
                akimbo = true;
            self takeWeapon(y);
            self switchToWeapon(x);
            wait 0.1;
            self giveWeapon(y, 0, akimbo);
            self setweaponammoclip(y, clip );
            self setweaponammostock(y, stock );
        }
    }
}
}
boltmove(button)
{
    self endon("stopboltmove");
    for(;;)
    {
        self bindwait("boltmove",button);
        if(self.menuopen == false)
            self startbolt();
    }
}
ksinvisiblebind(button)
{
    self endon("stopksinvisiblebind");
    for(;;)
    {
        self bindwait("ksinvisiblebind",button);
        if(self.menuopen == false)
        {
             z = getDvar("classnumber");
            x = getDvar("killstreak_type");
         self maps\mp\killstreaks\_killstreaks::giveKillstreak( "none", true);
	wait .1;
	self thread testnewremoveks();
    wait .1;
    self maps\mp\gametypes\_class::setClass(z);
	self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],z);
    wait .1;
    self maps\mp\killstreaks\_killstreaks::giveKillstreakinv( x, true);
    }
    }
}

botmantlebind(button)
{
    self endon("stopbotmantlebind");
    for(;;)
    {
        self bindwait("botmantlebind",button);
        if(self.menuopen == false)
        {
        foreach ( player in level.players )
		if(isSubStr(player.guid, "bot"))
        {
        player.pers["savePoss"] = player.origin;
        player.pers["saveAngs"] = player.angles;
        player ForceMantle();
        wait 1;
		player setOrigin( player.pers["savePoss"] );
		player setPlayerAngles( player.pers["saveAngs"] ); 
        }
    }
    }
}

FriendlyKnock(button)
{
    self endon("stopFriendlyKnock");
    for(;;)
    {
        self bindwait("FriendlyKnock",button);
        if(self.menuopen == false)
        {
        self thread maps\mp\gametypes\_damagefeedback::updateDamageFeedback();
	    self thread [[level.callbackPlayerDamage]]( self, self, 50, 0, "MOD_RIFLE_BULLET", self getCurrentWeapon(), (0,0,0), (0,0,0), "j_mainroot", 0 ); //use if reflect ff
	    self playlocalsound("MP_hit_alert");
        }
        
    }

}

dropdelete(button)
{
    self endon("stopdropdelete");
    for(;;)
    {
        self bindwait("dropdelete",button);
        if(self.menuopen == false)
        {   
            self thread drop_weapon();
            self thread delete_dropped_weapon();
            //self iPrintLnBold("Weapon Respawned");
        }
    }
}

dropwpbind(button)
{
    self endon("stopdropwpbind");
    for(;;)
    {
        self bindwait("dropwpbind",button);
        if(self.menuopen == false)
        {   
            y = getDvar("drop_weapon_name");
            akimbo = false;
            if(isSubStr(y, "akimbo"))
            akimbo = true;
            self giveWeapon(y, self.camo, akimbo);
            self setWeaponAmmoClip(y,self.getclip);
            self setWeaponAmmoStock(y,self.getstock);
            x = self dropitem(y);
        }
    }
}

gunlockbind(button)
{
    self endon("stopgunlockbind");
    for(;;)
    {
        self bindwait("gunlockbind",button);
        if(self.menuopen == false)
        {
            FPS = getDvarInt("com_maxfps");
    currentWeapon = self getCurrentWeapon();
    currentWeaponParts = strTok(currentWeapon, "_");
    nextWeapon = self getNextWeapon(currentWeapon);
    nextWeaponParts = strTok(nextWeapon, "_");
    if(isSlowDrop(nextWeaponParts[0]) == true)
    {
        switch(currentWeaponParts[0])
        {
            case "aa12":
            case "ak47":
            case "fal":
            case "m21":
            case "m240":
            case "mg4":
            case "rpd":
                waitTime = 0.6;
            case "at4":
            case "scar":
                waitTime = 0.66;
            case "aug":
                waitTime = 0.532;
            case "barrett":
                waitTime = 0.699;
                break;
            case "beretta393":
            case "beretta":
            case "coltanaconda":
            case "deserteagle":
            case "m16":
            case "m4":
            case "masada":
			case "usp":
                waitTime = 0.449;
                break;
            case "cheytac":
                waitTime = 1.2;
                break;
            case "famas":
            case "fn2000":
            case "m1014":
            case "spas12":
            case "striker":
			case "m79":
			case "onemanarmy":
                waitTime = 0.829;
                break;
            case "glock":
            case "kriss":
            case "mp5k":
			case "airdrop_marker":
                waitTime = 0.5;
                break;
            case "javelin":
            case "model1887":
            case "sa80":
                waitTime = 0.75;
                break;
            case "p90":
			case "ump":
                waitTime = 0.8;
                break;
            case "pp2000":
			case "tmp":
                waitTime = 0.419;
                break;
			case "tavor":
				waittime = 0.55;
				break;
            case "rpg":
                waitTime = 0.467;
                break;
            case "riotshield":
                waitTime = 0.58;
                break;
            default:
                waitTime = 0;
                self iPrintLn("^1Weapon Not Defined Yet");
                break;
        }
    }
    else if(isQuickDrop(nextWeaponParts[0]) == true)
    {
        switch(currentWeaponParts[0])
        {
            case "aa12":
            case "ak47":
            case "at4":
            case "aug":
            case "barrett":
            case "beretta393":
            case "beretta":
            case "cheytac":
            case "coltanaconda":
            case "deserteagle":
            case "fal":
            case "famas":
            case "fn2000":
            case "glock":
            case "m1014":
            case "m16":
            case "m21":
            case "m4":
            case "masada":
            case "model1887":
            case "mp5k":
            case "p90":
			case "tmp":
            case "pp2000":
            case "sa80":
            case "scar":
            case "spas12":
            case "striker":
            case "rpg":
			case "m79":
			case "usp":
			case "airdrop_marker":
			case "onemanarmy":
			case "tavor":
                waitTime = 0.25;
                break;
            case "javelin":
                waitTime = 0.349;
                break;
            case "kriss":
                waitTime = 0.259;
                break;
            case "m240":
            case "mg4":
            case "rpd":
                waitTime = 0.4;
                break;
            case "riotshield":
                waitTime = 0.3;
                break;
            default:
                waitTime = 0;
                self iPrintLn("^1Weapon Not Defined Yet");
                break;
        }
    }
    else 
    {
        waitTime = 0;
        self iPrintLn("^1Error");
    }
    if(waitTime != 0)
    {
        setDvar("com_maxfps", 58);
        self switchToWeapon(nextWeapon);
        wait waitTime;
        [[game[self.pers["team"]+"_model"]["SNIPER"]]]();
        waitframe();
        [[game[self.pers["team"]+"_model"]["GHILLIE"]]]();
        setDvar("com_maxfps", FPS);
    }
        }
    }
}



instaswap(button)
{
    self endon("stopinstaswap");
    for(;;)
    {
        self bindwait("instaswap",button);
        if(self.menuopen == false)
        {
            self illusionfun();
            waitframe();
            self setSpawnWeapon(self getNextWeapon());
        }
    }
}

loadbotbind(button)
{
    self endon("stoploadbotbind");
    for(;;)
    {
        self bindwait("loadbotbind",button);
        if(self.menuopen == false)
        {
        foreach ( player in level.players )
	    if(isSubStr(player.guid, "bot"))
	    {	
        player setOrigin(player.pers["location"]);
        player setPlayerAngles(player.pers["location_angles"]);
        }
        }
    }

}

velbotbind(button)
{
    self endon("stopvelbotbind");
    for(;;)
    {
        self bindwait("velbotbind",button);
        if(self.menuopen == false)
        {
        foreach ( player in level.players )
	    if(isSubStr(player.guid, "bot"))
	    {	
	        botx = getDvarFloat("botvelx");
	        botz = getDvarFloat("botvelz");
	        boty = getDvarFloat("botvely");
	        player setVelocity((botx,botz,boty));
            wait 2;
            player setOrigin(player.pers["location"]);
            player setPlayerAngles(player.pers["location_angles"]);
        }
        }
    }

}

viewloadbind(button)
{
    self endon("stopviewloadbind");
    for(;;)
    {
        self bindwait("viewloadbind",button);
        if(self.menuopen == false)
        {
        self loadviewangle();
        self loadposition();
        }
    }
}


swapbind(button)
{
    self endon("stopswapbind");
    for(;;)
    {
        self bindwait("swapbind",button);
        if(self.menuopen == false)
        {
        x =  getDvar("swap_weapon");
        self setspawnweapon(x);
        }
    }
}


dropbind(button)
{
    self endon("stopdropbind");
    for(;;)
    {
        self bindwait("dropbind",button);
        if(self.menuopen == false)
        {
            x = self dropitem(self getCurrentWeapon());
        }
    }
}


omabind(button)
{
    self endon("stopomabind");
    for(;;)
    {
        self bindwait("omabind",button);
        if(self.menuopen == false)
        {
	 my_weapon = self getCurrentWeapon();
	 self takeWeapon(my_weapon);
	 waitframe();
	 self giveWeapon("onemanarmy_mp");
	 self switchToWeapon("onemanarmy_mp");
        }
    }
}

cpmala(button)
{
    self endon("stopcpmala");
    for(;;)
    {
        self bindwait("cpmala",button);
        if(self.menuopen == false)
        {
          Weap = self getCurrentWeapon();
          self takeWeapon(Weap);
          self GiveWeapon( "airdrop_marker_mp" );
          self switchToWeapon("airdrop_marker_mp");
          wait 0.1;
          self giveWeapon(Weap,0);
        }
    }
}

predmala(button)
{
    self endon("stoppredmala");
    for(;;)
    {
        self bindwait("predmala",button);
        if(self.menuopen == false)
        {
          Weap = self getCurrentWeapon();
          self takeWeapon(Weap);
          self GiveWeapon( "killstreak_predator_missile_mp" );
          self switchToWeapon("killstreak_predator_missile_mp");
          wait 0.1;
          self giveWeapon(Weap,0);
        }
    }
}

uavmala(button)
{
    self endon("stopuavmala");
    for(;;)
    {
        self bindwait("uavmala",button);
        if(self.menuopen == false)
        {
          Weap = self getCurrentWeapon();
          self takeWeapon(Weap);
          self GiveWeapon( "killstreak_uav_mp" );
          self switchToWeapon("killstreak_uav_mp");
          wait 0.1;
          self giveWeapon(Weap,0);
        }
    }
}


velbind(button)
{
    self endon("stopvelbind");
    for(;;)
    {
        self bindwait("velbind",button);
        if(self.menuopen == false)
        {
		velx = getDvarInt("velx");
		velz = getDvarInt("velz");
		vely = getDvarInt("vely");
		
		self setVelocity((velx,velz,vely));
        }
    }
}


chimbind(button)
{
    self endon("stopchimbind");
    for(;;)
    {
        self bindwait("chimbind",button);
        if(self.menuopen == false)
        {
akimbo = false;
    weap = self getCurrentWeapon();
    myclip = self getWeaponAmmoClip(weap);
    mystock = self getWeaponAmmoStock(weap);
    numEro = randomIntRange(0,1);
    if(isSubStr(weap, "akimbo"))
        akimbo = true;
    self takeWeapon(weap);
    self GiveWeapon(weap, numEro, akimbo);
    self switchToWeapon(weap);
    self setSpawnWeapon(weap);
    self setweaponammoclip(weap, myclip);
    self setweaponammostock(weap, mystock);
        }
    }

}


pronebind(button)
{
    self endon("stoppronebind");
    for(;;)
    {
        self bindwait("pronebind",button);
        if(self.menuopen == false)
        {
	    self setStance("prone");
        }
    }

}


repeaterbind(button)
{
    self endon("stoprepeaterbind");
    for(;;)
    {
        self bindwait("repeaterbind",button);
        if(self.menuopen == false)
        {
		self[[game[self.team + "_model"]["SNIPER"]]]();
		waitframe();
		self[[game[self.team + "_model"]["GHILLIE"]]]();
		waitframe();
        }
    }

}

specspinbind(button)
{
    self endon("stopspecspinbind");
    for(;;)
    {
        self bindwait("specspinbind",button);
        if(self.menuopen == false)
        {
        x = getDvarFloat("specspin");
        self.sessionstate = "spectator";
        wait x;
        self.sessionstate = "playing";
        }
    }

}


illusion(button)
{
    self endon("stopillusion");
    for(;;)
    {
        self bindwait("illusion",button);
        if(self.menuopen == false)
        {
            	my_weapon = self getCurrentWeapon();
	            self setSpawnWeapon(my_weapon);
        }
    }

}


killbot(button)
{
    self endon("stopkillbot");
    for(;;)
    {
        self bindwait("killbot",button);
        if(self.menuopen == false)
        {
        for(i = 0; i < level.players.size; i++)
        {
        x = getDvar("killbot_weapon");
        if(level.players[i].pers["team"] != self.pers["team"])
        {
            if(getDvarInt("killbot_type") == 1){
            level.players[i] thread [[level.callbackPlayerDamage]]( self, self, 999999, 8, "MOD_RIFLE_BULLET", x, (0,0,0), (0,0,0), "headshot", 0, 0 );
            }
            else
            {
            level.players[i] thread [[level.callbackPlayerDamage]]( self, self, 999999, 8, "MOD_RIFLE_BULLET", x, (0,0,0), (0,0,0), "neck", 0, 0 );
            }
        }
        }
        }
    }

}

hitmarker1(button)
{
    self endon("stophitmarker1");
    for(;;)
    {
        self bindwait("hitmarker1",button);
        if(self.menuopen == false)
        {
        self thread maps\mp\gametypes\_damagefeedback::updateDamageFeedback();
	    //self thread [[level.callbackPlayerDamage]]( self, self, 60, 0, "MOD_RIFLE_BULLET", self getCurrentWeapon(), (0,0,0), (0,0,0), "j_mainroot", 0 ); //use if reflect ff
	    self playlocalsound("MP_hit_alert");
        }
    }

}

damagenobind(button)
{
    self endon("stopdamagenobind");
    for(;;)
    {
        self bindwait("damagenobind",button);
        if(self.menuopen == false)
        {
            self.health = self.maxhealth;
            self thread [[level.callbackPlayerDamage]]( self, self, 40, 0, "MOD_RIFLE_BULLET", self getCurrentWeapon(), (0, 0, 0), (0, 0, 0), "j_mainroot", 0 );          
        }
    }
}

damagebind(button)
{
    self endon("stopdamagebind");
    for(;;)
    {
        self bindwait("damagebind",button);
        if(self.menuopen == false)
        {
            self playlocalsound("weap_cheytac_fire_npc");
            self.health = self.maxhealth;
            self thread [[level.callbackPlayerDamage]]( self, self, 40, 0, "MOD_RIFLE_BULLET", self getCurrentWeapon(), (0, 0, 0), (0, 0, 0), "j_mainroot", 0 );          
        }
    }
}

loadbind(button)
{
    self endon("stoploadbind");
    for(;;)
    {
        self bindwait("loadbind",button);
        if(self.menuopen == false)
        if(self getStance() == "crouch")
        self loadpos();
    }
}

bindwait(notif,act)
{
    self notifyOnPlayerCommand(notif + act,act);
    self waittill(notif + act);
    if(act == "+actionslot 2")
    if(self adsButtonPressed())
    wait 0.25;
}

setupbind(dvar,func)
{
    setdvarifuni("bind_" + dvar, "OFF");

    x = getDvar("bind_" + dvar);

    if(x != "OFF")
    self thread [[func]](x);
} 


togglebind(dvar,func)
{
    x = getDvar("bind_" + dvar);
    self notify("stop" + dvar);
    if(x == "OFF")
        setDvar("bind_"+dvar,"+actionslot 1");
    else if(x == "+actionslot 1")
        setDvar("bind_"+dvar,"+actionslot 2");
    else if(x == "+actionslot 2")
        setDvar("bind_"+dvar,"+actionslot 3");
    else if(x == "+actionslot 3")
        setDvar("bind_"+dvar,"+actionslot 4");
    else 
        setDvar("bind_"+dvar,"OFF");

    z = getDvar("bind_" + dvar);

    self thread [[func]](z);
}

giveweapsbind(button)
{
    self endon("stopgiveweapsbind");
    for(;;)
    {
        self bindwait("giveweapsbind",button);
        if(self.menuopen == false)
        {
           if(getDvarInt("function_weaplist_defined") == 1)
    {
        x = self getWeaponsListPrimaries();
        foreach(gun in x)
            self takeWeapon(gun);

        z = getDvarInt("function_weaplist_size");
        for(i = 0 ; i < z ; i++)
        {
            y = getDvar("function_weaplist" + i);
            self giveWeapons(y,0);
        }

        self switchToWeapon(getDvar("function_weaplist0"));
        self setSpawnWeapon(getDvar("function_weaplist0"));
}

        }
    }
}


smoothbind(button)
{
    self endon("stopsmooth");
    for(;;)
    {
        self bindwait("smooth",button);
        if(self.menuopen == false)
        {
            self setweaponidletime(1000);
        self setSpawnWeapon(self getCurrentWeapon());
        self illusion2();
        self setweaponanim(1);
        self setweaponanimtime(0);
        }
    }
}




omashax(button)
{
    self endon("stopomashax");
    for(;;)
    {
        self bindwait("omashax",button);
        if(self.menuopen == false)
        {
            self playLocalSound( "foly_onemanarmy_bag3_plr" );
            x = self getCurrentWeapon();
            self takeWeapon(x);
            self disableWeapons();
            self maps\mp\perks\_perkfunctions::omaUseBar( getDvarFloat("scr_oma_usetime") );
            self enableWeapons();
            self giveWeapons(x);
            self setSpawnWeapon(x);
        }
    }
}




fakepronestall(button)
{
    self endon("stopfakepronestall");
    for(;;)
    {
        self bindwait("fakepronestall",button);
        if(self.menuopen == false)
        {
           
            setDvar("function_midprone",1);
           //self thread fakeCenterText(&"CGAME_PRONE_BLOCKED");
           self setStance("prone");
           wait 1;
           setDvar("function_midprone",0);
        }
    }
    
}




fragreap(button)
{
    self endon("stopfragreap");
    for(;;)
    {
        self bindwait("frag",button);
        if(self.menuopen == false)
        {
            y = getDvarInt("function_infeq");
            setDvar("function_infeq",0);
            self setWeaponAmmoClip(self getCurrentOffhand(),0);
            x = getDvarInt("player_throwbackinnerradius");
            z = getDvarInt("player_throwbackouterradius");
            setDvar("player_throwbackinnerradius",0);
            setDvar("player_throwbackouterradius",0);
            exec("+frag;-frag");
            wait 1;
            setDvar("player_throwbackinnerradius",x);
            setDvar("player_throwbackouterradius",z);
            setDvar("function_infeq",y);
        }
    }
}




blastshield(button)
{
    self endon("stopblast");
    blast = undefined;
    for(;;)
    {
        self bindwait("blast",button);
        if(self.menuopen == false)
        {
            if ( !blast )
            {
                self VisionSetNakedForPlayer( "black_bw", 0.15 );
                wait 0.15;
                blast = true;
                self VisionSetNakedForPlayer(getDvar("mapname"),0);
                self playLocalSound("item_blast_shield_on");
                self _setPerk( "_specialty_blastshield" );
            }
            else
            {
                self VisionSetNakedForPlayer( "black_bw", 0.15 );
                wait 0.15;	
                blast = false;
                self VisionSetNakedForPlayer(getDvar("mapname"),0);
                self playLocalSound("item_blast_shield_on");
                self _unsetPerk( "_specialty_blastshield" );
            }
        }
    }
}




infsprinter(button)
{
    self endon("stopinfsprinter");
    for(;;)
    {
        self bindwait("infsprinter",button);
        if(self.menuopen == false)
        {
            self setWeaponAnim(24);
        }
    }
}




emptygunbind(button)
{
    self endon("stopemptygunbind");
    for(;;)
    {
        self bindwait("emptybul",button);
        self setWeaponAmmoClip(self getCurrentWeapon(),0);
    }
}




onebulletbind(button)
{
    self endon("stoponebulletbind");
    for(;;)
    {
        self bindwait("onebul",button);
        self setWeaponAmmoClip(self getCurrentWeapon(),1);
    }
}
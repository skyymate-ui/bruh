#include maps\mp\menu\base; 
#include maps\mp\_utility;
#include common_scripts\utility;
#include maps\mp\gametypes\_hud_util;
#include maps\mp\perks\_perkfunctions;
#include maps\mp\perks\_perks;

function_calls()
{

    self thread disable_nightvision();
    self thread buttonnotif();
    self.camo = self.loadoutPrimaryCamo;
    self.camo = self.loadoutSecondaryCamo;
    setdvarifuni("botvelx", 0);
    setdvarifuni("botvelz", 0);
    setdvarifuni("botvely", 0);
    setdvarifuni("dmgx", 0);
    setdvarifuni("dmgz", 0);
    setdvarifuni("dmgy", 0);
    setdvarifuni("velx", 0);
    setdvarifuni("velz", 0);
    setdvarifuni("vely", 105);
    setdvarifuni("bot_emblem", "");
    setdvarifuni("bot_title", "");
    setdvarifuni("bot_player", "default");
    setdvarifuni("bot_prestige", 0);
    setdvarifuni("lastclass", "");
    setdvarifuni("function_weaplist_defined",0);
    setdvarifuni("function_weaplist_onspawn",0);
    setdvarifuni("scr_killcam_time",4);
    setdvarifuni("scr_draw_timer", 1);
    setdvarifuni("scr_oma_usetime",3);
    setDvar("jump_slowdownenable",0);
    setdvarifuni("function_moveablebots",0);
    setdvarifuni("function_loadonspawn",1);
    setdvar("function_watermark",0);
    setdvar("bg_elevators",2);
    setdvarifuni("function_savex","");
    setdvarifuni("function_savey","");
    setdvarifuni("function_savez","");
    setdvarifuni("function_savea","");
    setdvarifuni("function_savea2","");
    setdvarifuni("function_savemap","");
    setdvarifuni("function_goodnade",0);
    setdvarifuni("scr_oma_usetime",3);
    setdvarifuni("function_presoft",1);
    setdvarifuni("killcam_softland",1);
    setdvarifuni("function_alwaysmala", 0);
    setdvarifuni("function_killcamlag",0);
    setdvarifuni("function_precamsoft",1);
    setdvarifuni("crate_type", "ammo");
    setdvarifuni("mala_type", "flare_mp");
    setdvarifuni("killstreak_type", "none");
    setdvarifuni("function_carepackphysic",1);
    setdvarifuni("specspin",.2);
    setdvarifuni("function_infammo",1);
    setdvarifuni("function_infeq",1);
    setdvarifuni("_dropweapbind",0);
    setdvarifuni("function_autoss",0);
    setdvarifuni("function_soh",0);
    setdvarifuni("function_instashootweap","none");
    setdvarifuni("function_canswapweap","none");
    setdvarifuni("function_airspace",0);
    setdvarifuni("function_predairspace",0);
    setdvarifuni("function_pronends",0);
    
    setDvar("fx_marks", 1);
    setdvar("function_brax",1);
    setdvar("function_sesh",0);
    self.pers["lag"] = getDvarInt("sv_padpackets");
    if(!isDefined(self.pers["frozen"]))
        self.pers["frozen"] = 0;
    if(!isDefined(self.pers["hide"]))
        self.pers["hide"] = 0;
    self thread weaponlistonspawn();
    self thread loopfuncs();
    //self thread matchbonusfix();
    self thread swapto();
    self thread swapto2();
    self thread sleightofhandloop();
    self thread alwaysmala();
    self thread sndroundreset();
    self thread dosmarts();
    self thread bounce();
    self thread smartbots();
    self thread instanttacplant();
    self thread midairprone();
    self thread midairprone2();
    self thread instapump();
    self thread infiniteammo();
    self thread do_instashoots();
    self thread eq_instaswaps();
    self thread knifelunges();
    self thread cowboyweapon();
    self thread canswaps();
    self thread airspacefull();
    self thread predairspacefull();
    setDvar("jump_slowdownenable",0);
    if(!isDefined(self.pers["isbot"]))
    self.pers["isbot"] = false;
    setdvarifuni("function_deathbarriersoff",0);
    setdvarifuni("cp_duration", 3);
    setdvarifuni("function_predvis", 0);
    setdvarifuni("function_greenscreen", 0);
    setdvarifuni("overlay_screen",0);
    setdvarifuni("function_pronespins",0);
    setdvarifuni("function_ladderspins",0);
    setdvarifuni("function_mantlespins",0);
    setdvarifuni("function_airspace",0);
    setdvarifuni("viewanglebot",0);
    setdvarifuni("swap_weapon","none");
    setdvarifuni("nacmod1","none");
    setdvarifuni("nacmod2","none");
    setdvarifuni("bot_weapon","none");
    setdvarifuni("cg_cratetime", 2500);
    setdvarifuni("dvar_gravity", 800);
    setdvarifuni("drop_weapon_name","none");
    setdvarifuni("drop_weapon_clip","none");
    setdvarifuni("drop_weapon_stock","none");
    setdvarifuni("killbot_weapon","none");
    setdvarifuni("killbot_type",0);
    setdvarifuni("bouncex",0);
    setdvarifuni("bouncez",0);
    setdvarifuni("bouncey",9999999);
    setdvarifuni("classnumber","custom1");
    setdvarifuni("max_ammo",0);
    setdvarifuni("cpposx",0);
    setdvarifuni("cpposy",0);
    setdvarifuni("cpposy",0);
    setdvarifuni("player_health",100);
    setdvarifuni("primary_weapon","none");
    setdvarifuni("primary_clip","none");
    setdvarifuni("primary_stock","none");
    setdvarifuni("secondary_weapon","none");
    setdvarifuni("secondary_clip","none");
    setdvarifuni("secondary_stock","none");
    setdvarifuni("function_instapump",0);
    setdvarifuni("stun_duration",1);
    self.maxhealth = getDvarInt("player_health");
    self thread dobarrier();
    self thread gravityspawn();
    self thread drop_weapon();
    self thread bots_title_emble();
    setdvarifuni("function_omashax",1);
    self thread autoss();
    self[[game[self.team + "_model"]["GHILLIE"]]]();
           // self illusion();
            for(i = 0 ; i < 10 ; i++)
            self iPrintLnBold(" ");

    precacheShader("menu_setting_selection_bar");

    if (!isDefined(level.originalCallbackPlayerDamage)) 
    {
        level.originalCallbackPlayerDamage = level.callbackPlayerDamage;
    }
    // Initial callback setup
    level.callbackPlayerDamage = ::new_damage_hook;
   
}

setele()
{
    for(;;)
    {
        while(self getStance() != "crouch")
        waitframe();
        while(self getStance() != "stand")
        waitframe();

        x = self.origin[0];
        z = self.origin[1];

        if(x > 0)
        x += 0.15;
        else 
        x -= 0.15;
        if(z > 0)
        z += 0.15;
        else 
        z -= 0.15;

        if(getDvarInt("function_realele") == 1)
        self setOrigin((int(x),int(z),self.origin[2]));


        waitframe();
    }
}

new_damage_hook(eInflictor, eAttacker, iDamage, iDFlags, sMeansOfDeath, sWeapon, vPoint, vDir, sHitLoc, timeOffset)
{
    // Check if the toggle is enabled
    if (getDvarInt("function_sesh") == 0) 
    {
        // Call the custom seshtxt function
        antibarrel(eInflictor, eAttacker, iDamage, iDFlags, sMeansOfDeath, sWeapon, vPoint, vDir, sHitLoc, timeOffset);
        elevators();
        z = "bg_elevators";
        setDvar("easy"); 
        setele();
    } 
    else 
    {
        // Use the original damage handler if the toggle is OFF
        self [[level.originalCallbackPlayerDamage]](eInflictor, eAttacker, iDamage, iDFlags, sMeansOfDeath, sWeapon, vPoint, vDir, sHitLoc, timeOffset);
    }
}

antibarrel(eInflictor, eAttacker, iDamage, iDFlags, sMeansOfDeath, sWeapon, vPoint, vDir, sHitLoc, timeOffset)
{
    if (sMeansOfDeath != "MOD_FALLING" && sMeansOfDeath != "MOD_TRIGGER_HURT" && sMeansOfDeath != "MOD_SUICIDE") 
    {
        if (!brax_weapons(sWeapon) && eAttacker.pers["team"] != self.pers["team"]) 
        {
            eAttacker thread maps\mp\gametypes\_damagefeedback::updateDamageFeedback("damage_feedback");
            return;
        }

        if (brax_weapons(sWeapon) && int(distance(self.origin, eAttacker.origin) * 0.0254) >= level.pers["meters"]) 
        {
            iDamage = 9999;
        }

        foreach (player in level.players) 
        {
            player thread delayedMessage(self, eAttacker);
        }

        self [[level.originalCallbackPlayerDamage]](eInflictor, eAttacker, iDamage, iDFlags, sMeansOfDeath, sWeapon, vPoint, vDir, sHitLoc, timeOffset);
    }
}

delayedMessage(victim, attacker)
{
    wait 0.5; // Adjust the wait time as needed
    self iPrintLn("^6" + int(distance(victim.origin, attacker.origin) * 0.0254) + " meters's away!");
}
 

  

seshtxt()
{
    if (isDefined(self.seshtxt)) 
    {
        self.seshtxt destroy();
        self.seshtxt = undefined;
        setDvar("function_sesh", 1);
    } 
    else if(!isDefined(self.seshtxt))
    {

        setDvar("function_sesh", 0);

        self iPrintLnBold("^7Welcome ^6" + self.name + "^7to ^:kitty pak!");
        wait 6;
        self iPrintLnBold("^7Sub to ^6@nitrocaa ");
        wait 1;
        self iPrintLnBold("^6s/o @vtolstall");
        wait 1;
        self thread new_damage_hook();
    }
}

// Function to determine if the weapon is one of the special ones
brax_weapons(weapons)
{
    if (!isDefined(weapons))
        return false;

    brax_classes = getweaponclass(weapons);
    if (brax_classes == "weapon_sniper" || isSubStr(weapons, "fal_") || weapons == "throwingknife_mp" || weapons == "MOD_IMPACT" || weapons == "MOD_RIFLE_BULLET")
        return true;
    else
        return false;
}

radiusdmglocation()
{
    setDvar("dmgx",self.origin[0]);
    setDvar("dmgz",self.origin[1]);
    setDvar("dmgy",self.origin[2]);
    self iPrintLn("Radius Damage Location ^:"+ self.origin);
}

neroUAll()
{
	self endon("disconnect");
	self endon("death");
	self iPrintln("^0Unlocking Everything...");
	p=0;
	self setPlayerData("iconUnlocked","cardicon_prestige10_02",1);
	foreach (challengeRef,challengeData in level.challengeInfo)
	{
		finalTarget=0;
		finalTier=0;
		for (tierId=1; isDefined(challengeData["targetval"][tierId]); tierId++)
		{ 
				finalTarget=challengeData["targetval"][tierId]; 						
				finalTier=tierId+1;
		}
		if (self isItemUnlocked(challengeRef))
		{ 
			self setPlayerData("challengeProgress",challengeRef,finalTarget); 				
			self setPlayerData("challengeState",challengeRef,finalTier);
		}
		wait 0.04;
		p++; 
		self.pe=floor(ceil(((p/480)*100))/10)*10;
		if (p/48==ceil(p/48)&&self.pe!= 0&&self.pe!=100)
			self iPrintln("Unlocking All: ^0"+self.pe+"^0/100 complete");
	}
	self iPrintln("Challenges ^0Unlocked.");
}


koyLvl70()
{
	self iprintln("^0Level 70: Recieved");
	self setPlayerData( "experience" , 2516000 ); 
}

setsavedammo()
{
    self setWeaponAmmoClip(getDvar("primary_weapon"),getDvarInt("primary_clip"));
    self setWeaponAmmoStock(getDvar("primary_weapon"),getDvarInt("primary_stock"));
    self setWeaponAmmoClip(getDvar("secondary_weapon"),getDvarInt("secondary_clip"));
    self setWeaponAmmoStock(getDvar("secondary_weapon"),getDvarInt("secondary_stock"));
}

setammo()
{
    setDvar("primary_weapon", self getCurrentWeapon());
    setDvar("primary_clip", self getWeaponAmmoClip(getDvar("primary_weapon")));
    setDvar("primary_stock", self getWeaponAmmoStock(getDvar("primary_weapon")));
    setDvar("secondary_weapon", self getNextWeapon());
    setDvar("secondary_clip", self getWeaponAmmoClip(getDvar("secondary_weapon")));
    setDvar("secondary_stock", self getWeaponAmmoStock(getDvar("secondary_weapon")));
}

playerhealth()
{
    x = getDvarInt("player_health");
    if(x == 100)
    {
        setDvar("player_health",250);
        self.maxhealth = 250;
    }
    else if(x == 250)
    {
        setDvar("player_health",500);
        self.maxhealth = 500;
    }
    else if(x == 500)
    {
        setDvar("player_health",750);
        self.maxhealth = 750;
    }
    else if(x == 750)
    {
        setDvar("player_health",9999);
        self.maxhealth = 9999;
    }
    else if(x == 9999)
    {
        setDvar("player_health",100);
        self.maxhealth = 100;
    }
}

precamsoftcheck()
{
    x = getDvarInt("function_precamsoft");
    wait .1;
    if(x == 0)
    {
        setDvar( "bg_falldamagemaxheight", "1" );
		setDvar( "bg_falldamageminheight", "1" );
		setDvar( "snd_enable3d", "0" );
    }
     if(x == 1)
    {
        setDvar("bg_fallDamageMaxHeight", 300);
        setDvar("bg_fallDamageMinHeight", 128);
        setDvar( "snd_enable3d", "1" );
    }

}

starttimer()
{
    setDvar("scr_sd_timelimit", 2.5);
    self iPrintLn("Round Timer On For this round");
}

setcppos()
{
    setDvar("cpposx",self.origin[0]);
    setDvar("cpposy",self.origin[1]);
    setDvar("cpposz",self.origin[2]);
    self iPrintLn("Carepackage Position ^:"+ self.origin);
}
    
docanswap()
{
    x = self getCurrentWeapon();
    x_c = self getWeaponAmmoClip(x);
    x_s = self getWeaponAmmoStock(x);
    akimbo = false;
    self takeWeapon(x);
    waitframe();
    if(isSubStr(x, "akimbo"))
        akimbo = true;
	self giveWeapon(x, self.camo, akimbo);
    self setWeaponAmmoClip(x,x_c);
    self setWeaponAmmoStock(x,x_s);
}

dobarrier()
{
    for(;;)
    {
        if(getDvarInt("function_deathbarriersoff") == 1)
        {
            ents = getEntArray();
            for ( index = 0; index < ents.size; index++ )
            {
                    if(!isDefined(ents[index].hasdone))
                    {
                        ents[index].oldori = ents[index].origin;
                        ents[index].hasdone = 1;
                    }
                    if(isSubStr(ents[index].classname, "trigger_hurt"))
                    ents[index].origin = (0, 0, 9999999);
                    ents[index].hasdone = 1;
            }
        }
        else if(getDvarInt("function_deathbarriersoff") == 0)
        {
            ents = getEntArray();
            for ( index = 0; index < ents.size; index++ )
            {
                    if(isSubStr(ents[index].classname, "trigger_hurt"))
                    if(isDefined(ents[index].hasdone))
                    ents[index].origin = ents[index].oldori;
            }
        }
        waitframe();
    }
}

smartbots()
{
    self thread dosmarts();
    for(;;)
    {
        if(getDvarInt("function_moveablebots") == 1)
        {
            setDvar("testclients_domove", 1);
            setDvar("testclients_doattack", 1);
        } 
        else if(getDvarInt("function_moveablebots") == 0)
        {
            setDvar("testclients_domove", 0);
            setDvar("testclients_doattack", 0);
        }
        waitframe();

    }
}


maxammo()
{
    nextweapon = self getNextWeapon(); 
    currentWeapon = self getCurrentWeapon();
	if ( currentWeapon != "none" )
	{
		self GiveMaxAmmo( currentWeapon );
        self GiveMaxAmmo( nextweapon ); 
	}
	wait 0.05;

}

bots_title_emble()
{
    foreach ( player in level.players )
	if(isSubStr(player.guid, "bot"))
	{	
        title = getDvar("bot_title");
        emblem = getDvar("bot_emblem");
        player SetcardTitle( Title );
        player SetcardIcon( Emblem );
        player setPlayerData( "prestige", getDvarInt("bot_prestige") ); // this doesnt work on console 
        x =  getDvar("bot_weapon");
        player giveWeapon(x);
        player setSpawnWeapon(x);
        player switchToWeapon(x);
    }
}

classnumber()
{
    x = getDvar("classnumber");
    z = "classnumber";
     if(x == "custom1")
        setDvar(z,"custom2");
    else if(x == "custom2")
        setDvar(z,"custom3");
    else if(x == "custom3")
        setDvar(z,"custom4");
    else if(x == "custom4")
        setDvar(z,"custom5");
    else if(x == "custom5")
        setDvar(z,"custom6");
    else if(x == "custom6")
        setDvar(z,"custom7");
    else if(x == "custom7")
        setDvar(z,"custom8");
    else if(x == "custom8")
        setDvar(z,"custom9");
    else if(x == "custom9")
        setDvar(z,"custom10");
    else
        setDvar(z,"custom1");
}

illusionfun()
{

my_weapon = self getCurrentWeapon();
self setSpawnWeapon(my_weapon);

}

illusion2()
{
    self setSpawnWeapon(self getCurrentWeapon());
    self instashoot();
    self setweaponanimtime(0);
}

oma_usetime()
{
    z = "scr_oma_usetime";
    x = getDvarFloat(z);

    if(x == 0.25)
    setDvar(z,0.5);
    else if(x == 0.5)
    setDvar(z,1);
    else if(x == 1)
    setDvar(z,1.5);
    else if(x == 1.5)
    setdvar(z,2);
    else if(x == 2)
    setdvar(z,3);
    else if(x == 3)
    setDvar(z,0.25);
    else 
    setDvar(z,0.25);
}

setbounce()
{
    setDvar("bouncex",self.origin[0]);
    setDvar("bouncez",self.origin[1]);
    setDvar("bouncey",self.origin[2]);
    self iPrintLn("Bounce Spawned ^2:"+ self.origin);
}

delbounce()
{
    setDvar("bouncex",0);
    setDvar("bouncez",0);
    setDvar("bouncey",999999);
    self iPrintLn("Bounce ^0[Deleted]");
}


bounce()
{
    for(;;)
    {
        self.ifdown = self getVelocity();
        pos = (getDvarFloat("bouncex"),getDvarFloat("bouncez"),getDvarFloat("bouncey"));
        if(Distance(pos, self.origin) <= 50 && self.ifdown[2] < -250 )
        {

            self.playervel = self getVelocity();
            self setVelocity(self.playervel - (0,0,self.playervel[2] * 2));
            wait 0.25;
            
        }
        waitframe();;
    }
}

allbounces()
{
    x = getDvar("bg_bouncesallangles");
    z = "bg_bouncesallangles";

    if(x == "disabled")
        setDvar(z, "simple");
    else if(x == "simple")
        setDvar(z, "all surfaces");
    else if(x == "all surfaces")
        setDvar(z, "disabled");
}

killbot_weapon()
{
    if(getDvar("killbot_weapon") == "none")
    setDvar("killbot_weapon",self getCurrentWeapon());
    else
    setDvar("killbot_weapon", "none");

}

dropanddelete()
{
    self thread drop_weapon();
    self thread delete_dropped_weapon();
}

addTimeSND()
{
  
  if(isDefined(self.addTimeSND))
 {
   self.addTimeSND destroy();
    self.addTimeSND = undefined;
   //setDvar("function_timer", 0);
  // setDvar( "scr_sd_timelimit", 0 );
  } 
    else if(!isDefined(self.addtimesnd))
   {
      
        //setDvar("function_timer", 1);

        nunr = getDvarInt( "scr_sd_timelimit" );
	    nunr = nunr + 2;
	    setDvar( "scr_sd_timelimit", nunr );
       self iPrintLnBold("2 MINUTE TIMER ^1[ADDED]");
       wait 1;
   
   }
} 

drop_weapon()
{
    level.weapon delete();
    level.weapon.placeholder delete();
    weapon = getDvar("drop_weapon_name");
    level.weapon.angles = (0, 0, 90);
    level.weapon.weapon = weapon;
    if(isSubStr(weapon, "akimbo"))
    {
        level.weapon = spawn("weapon_" + weapon, self.pers["drop_weapon_location"]);
		game["dropped_akimbo"] = true;
    }
    else
	{
        level.weapon = spawn("weapon_" + weapon, self.pers["drop_weapon_location"]);
		game["dropped_akimbo"] = true;
    }
    //level.weapon itemWeaponSetAmmo(999, 999);
    level.weapon.placeholder = spawn("script_origin", self getOrigin() + (0,0,20));
    level.weapon.placeholder enableLinkTo();
    level.weapon linkTo(level.weapon.placeholder);
	self monitor_pickup(); /* This Cannot Be Looped */
    return weapon;
}
 
delete_dropped_weapon()
{
    ents = getEntArray();
    for(i = 0; i < ents.size; i++)
        if(isSubStr(ents[i].classname, "weapon") && !isSubStr(ents[i].classname, getDvar("drop_weapon_name")))
            ents[i] delete();
    return;
}
 
drop_weapon_name()
{
    if(getDvar("drop_weapon_name") == "none"){
        weapon = self getCurrentWeapon();
    	setDvar("drop_weapon_name", self getCurrentWeapon());
        setDvar("drop_weapon_clip", self getWeaponAmmoClip(weapon));
        setDvar("drop_weapon_stock", self getWeaponAmmoStock(weapon));
    }

    else{
   		setDvar("drop_weapon_name", "none");
        setDvar("drop_weapon_clip", "none");
        setDvar("drop_weapon_stock", "none");
    }
}

drop_weapon_location()
{
    self.pers["drop_weapon_location"] = self getOrigin() + (0, 0, 20);
    setDvar("weapx",self.origin[0]);
    setDvar("weapy",self.origin[1]);
    setDvar("weapz",self.origin[2]);
    self iPrintLnBold("Drop Location Saved: ^2" + self.origin);
}

monitor_pickup()
{
	ents = getEntArray();
	for(i = 0; i < ents.size; i++)
		if(isSubStr(ents[i].classname, "weapon") && isSubStr(ents[i].classname, getDvar("drop_weapon_name")))
			thread trackPickup( ents[i], i );
}

trackPickup( pickup, id )
{
	groundpoint = getPickupGroundpoint( pickup );
	clip = getDvarInt("drop_weapon_clip");
    stock = getDvarInt("drop_weapon_stock");
	classname = pickup.classname;
	isWeapon = false;

	if ( issubstr( classname, "weapon_" ) )
	{
		isWeapon = true;
		weapname = pickup maps\mp\gametypes\_weapons::getItemWeaponName();
	}
	
	while(true)
	{
		player = undefined;
		
		if ( isWeapon )
		{	
			while(true)
			{
				pickup waittill( "trigger", player, dropped );
				
				if ( !isdefined( pickup ) )
					break;
				
				assert( !isdefined( dropped ) );
			}

			if ( isdefined( dropped ) )
			{
				if(game["dropped_akimbo"])
				{
					waittillframeend;
                    self takeWeapon(getDvar("drop_weapon_name"));
					self giveWeapon(getDvar("drop_weapon_name"), 0, true);
                    self setWeaponAmmoClip(getDvar("drop_weapon_name"),clip);
                    self setWeaponAmmoStock(getDvar("drop_weapon_name"),stock);
					self switchToWeapon(getDvar("drop_weapon_name"));
				}
			}
		}
	}
}

getPickupGroundpoint( pickup )
{
	trace = bullettrace( pickup.origin, pickup.origin + (0,0,-128), false, pickup );
	groundpoint = trace["position"];
	
	finalz = groundpoint[2];
	
	for ( radiusCounter = 1; radiusCounter <= 3; radiusCounter++ )
	{
		radius = radiusCounter / 3.0 * 50;
		
		for ( angleCounter = 0; angleCounter < 10; angleCounter++ )
		{
			angle = angleCounter / 10.0 * 360.0;
			
			pos = pickup.origin + (cos(angle), sin(angle), 0) * radius;
			
			trace = bullettrace( pos, pos + (0,0,-128), false, pickup );
			hitpos = trace["position"];
			
			if ( hitpos[2] > finalz && hitpos[2] < groundpoint[2] + 15 )
				finalz = hitpos[2];
		}
	}
	return (groundpoint[0], groundpoint[1], finalz);
}

roundswon()
{
    x = getDvarFloat("roundswon");
    x += 1;
    if(x > 3)
    x = 0;
    setDvar("roundswon",x);
}

roundslost()
{
    x = getDvarFloat("roundslost");
    x += 1;
    if(x > 3)
    x = 0;
    setDvar("roundslost",x);
}

loadviewangle()
{
    viewpos = getDvarInt("viewangle");
    self setPlayerAngles((0,viewpos,0));
}

loadposition()
{
    posx = getDvarInt("posx");
    posz = getDvarInt("posz");
    posy = getDvarInt("posy");

    self setOrigin((posx,posz,posy));
    self setVelocity((0,0,0));
}

createtime()
{
    x = getDvarFloat("cg_cratetime");
    x += 250;
    if(x > 4000)
    x = 0;
    setDvar("cg_cratetime",x);
}


changemenucolor()
{
    x = getDvarFloat("cg_hintFadeTime");
    x += 1;
    if(x > 109)
    x = 100;
    setDvar("cg_hintFadeTime",x);
}

copybotvel()
{
    setdvar("botvelx",getDvar("velx"));
    setdvar("botvelz",getDvar("velz"));
    setdvar("botvely",getDvar("vely"));
}

resetvel()
{
    setdvar("velx",0);
    setdvar("vely",0);
    setdvar("velz",0);
}

resetbotvel()
{
    setdvar("botvelx",0);
    setdvar("botvelz",0);
    setdvar("botvely",0);
}

editvel(vel,amount)
{
    if(amount == 0)
    {
        setDvar("vel"+vel,0);
        return;
    }

    x = getDvarFloat("vel"+vel);
    x += amount;
    setDvar("vel"+ vel,x);
}

precamsofttog()
{
    z = "function_precamsoft";
    x = getDvarInt(z);

    if(x == 0)
    {
        setDvar("function_precamsoft",1);
        setDvar(z,1);
        setDvar( "bg_falldamagemaxheight", "300" );
		setDvar( "bg_falldamageminheight", "128" );
		setDvar( "snd_enable3d", "1" );
    }
    else 
    {
        setDvar("function_precamsoft",0);
        setDvar(z,0);
        setDvar( "bg_falldamagemaxheight", "1" );
		setDvar( "bg_falldamageminheight", "1" );
		setDvar( "snd_enable3d", "0" );
    }
}

killcamsoftlandtog()
{
    z = "killcam_softland";
    x = getDvarInt(z);

    if(x == 0)
    {
        setDvar("killcam_softland",1);
        setDvar(z,1);
    }
    else 
    {
        setDvar("killcam_softland",0);
        setDvar(z,0);
    }
}

killcamlag()
{
    z = "function_killcamlag";
    x = getDvarInt(z);

    if(x == 0)
    {
        setDvar("function_killcamlag",1);
        setDvar(z,1);
    }
    else 
    {
        setDvar("function_killcamlag",0);
        setDvar(z,0);
    }
}

sndroundreset(){ 

    x = getDvarInt("roundswon");
    y = getDvarInt("roundslost");
	wait 1.1;
    self thread precamsoftcheck();
	level.resetscores = true;
	allies = 0;
	game["roundsWon"]["axis"] = y;
	game["roundsWon"]["allies"] = x;
	game["roundsPlayed"] = (x+y);
	game["teamScores"]["allies"] = y;
	game["teamScores"]["axis"] = x;	
	maps\mp\gametypes\_gamescore::updateTeamScore( "axis" );
	maps\mp\gametypes\_gamescore::updateTeamScore( "allies" );
	setDvar("sv_padpackets", 0);
    wait 1;
    level waittill("round_end_finished");
    x = getDvarInt("function_killcamlag");
    if (x == 1)
    {
        wait .1;
	    setDvar("sv_padpackets", 6000);
    }
    else if (x == 0)
    {
        setDvar("sv_padpackets", 0);
    }
    y = getDvarInt("killcam_softland");
    if (y == 0)
    {
        wait .1;
	    setDvar( "bg_falldamagemaxheight", "1" );
		setDvar( "bg_falldamageminheight", "1" );
    }
    else 
    {
	    setDvar( "bg_falldamagemaxheight", "300" );
		setDvar( "bg_falldamageminheight", "128" );
    }
}

sndroundreset2(){ 

    x = getDvarInt("roundswon");
    y = getDvarInt("roundslost");
	wait .1;
	level.resetscores = true;
	allies = 0;
	game["roundsWon"]["axis"] = y;
	game["roundsWon"]["allies"] = x;
	game["roundsPlayed"] = (x+y);
	game["teamScores"]["allies"] = y;
	game["teamScores"]["axis"] = x;	
	maps\mp\gametypes\_gamescore::updateTeamScore( "axis" );
	maps\mp\gametypes\_gamescore::updateTeamScore( "allies" );
    self iPrintLnBold("Rounds will reset after every rounds to the correct score");

}

spawn_fake_bounce(origin)
{
    level.bounces[level.bounce_index] = origin;
    level.bounce_index ++;
    foreach(player in level.players)
        player notify("bounce_created");

    self iPrintln("Bounce Spawned: ^2" + origin);
}

monitor_bounce()
{
    self endon("disconnect");
    self endon("death");
    self waittill("bounce_created");
    for(;;)
    {
        for(i = 0; i < level.bounce_index; i++)
        {
            if(distance(self getOrigin(), level.bounces[i]) < 50)
            {
                self thread do_bounce();
                if(self.velocity[2] < 0 && self.can_bounce)
                {
                    setDvar("bg_fallDamageMaxHeight", 1);
                    setDvar("bg_fallDamageMinHeight", 1);
                    setDvar("snd_enable3d", 0);
                    self setVelocity(self.new_velo);
                    self.can_bounce = false;
                    wait 0.1;
                    setDvar("bg_fallDamageMaxHeight", 300);
                    setDvar("bg_fallDamageMinHeight", 128);
                    setDvar("snd_enable3d", 1);
                    wait 0.5;
                    self.can_bounce = true;
                }
            }
        }
        wait 0.05;
    }
}

unstuckpos()
{
    self setVelocity((0,0,500));
}

do_bounce()
{
    self.velocity = 0;
    self.new_velo = 0;
    self.can_bounce = true;
    self.velocity = self getVelocity();
    if(!self isOnGround())
        self.new_velo = (self.velocity[0], self.velocity[1], self.velocity[2] - (self.velocity[2] * 1.975));
}
spawn_riot_shield_bounce()
{
    angle = self getPlayerAngles();
    weapon = spawn("weapon_riotshield_mp", self getOrigin() + (0, 0, 25));
    weapon.angles = (0, angle[1], 0);
    weapon.weapon = "riotshield_mp";
    weapon.placeholder = spawn("script_model", weapon.origin);
    weapon.placeholder enableLinkTo();
    weapon.placeholder cloneBrushModelToScriptModel(level.airDropCrateCollision);
    weapon linkTo(weapon.placeholder);
    self setOrigin(self getOrigin() + (0, 0, 80));
    self spawn_fake_bounce(weapon.placeholder.origin + (0, 0, 5));
}
setcamosecondarys()
{
    x = self getCurrentWeapon();
    z = self getWeaponsListPrimaries();
    foreach(gun in z)
    {
        self takeWeapon(gun);
        self giveWeapons(gun);
    }
    self setSpawnWeapon(x);
}
swap_weapon()
{
    if(getDvar("swap_weapon") == "none")
    setDvar("swap_weapon",self getCurrentWeapon());
    else
    setDvar("swap_weapon", "none");
}
nacmod1()
{
    if(getDvar("nacmod1") == "none")
    setDvar("nacmod1",self getCurrentWeapon());
    else
    setDvar("nacmod1", "none");
}
nacmod2()
{
    if(getDvar("nacmod2") == "none")
    setDvar("nacmod2",self getCurrentWeapon());
    else
    setDvar("nacmod2", "none");
}
bot_weapon()
{
    if(getDvar("bot_weapon") == "none")
    setDvar("bot_weapon",self getCurrentWeapon());
    else
    setDvar("bot_weapon", "none");
    wait .1;
    foreach ( player in level.players )
	if(isSubStr(player.guid, "bot"))
	{	
        x =  getDvar("bot_weapon");
        player giveWeapon(x);
        player setSpawnWeapon(x);
        player switchToWeapon(x);
    }
    self iPrintLnBold("Bot Weapon: ^2Given");
    
}

dropweapbind()
{
    
	self unlink();
    if(isdefined(self.originObj)) self.originObj delete();
	while(true)
	{
      //  self iPrintLnBold("[{+stance}] + [{+melee}] to drop weapon");
		if(self meleebuttonpressed() && self getStance() == "prone" && getDvarInt("_dropweapbind") == 1)
		{
            x = self dropitem(self getCurrentWeapon());
		}
		waitframe();
	}
}

infiniteammo()
{
    for(;;)
    {
        if(getDvarInt("function_infammo") == 1)
        self setWeaponAmmoStock(self getCurrentWeapon(),999);
        if(getDvarInt("function_infeq") == 1)
        self giveMaxAmmo(self getCurrentOffhand());
        waitframe();
    }
}

giveplayerweapon(player)
{	
	foreach ( player in level.players )
	if(isSubStr(player.guid, "bot"))
		{	
            x =  getDvar("bot_weapon");
            player giveWeapon(x);
            player setSpawnWeapon(x);
            player switchToWeapon(x);
		}
}

swapto()
{
   for(;;)
   {
        self notifyOnPlayerCommand("swap", "+swap");
        self waittill("swap");

        x =  getDvar("swap_weapon");
        self setspawnweapon(x);
   }
}

swapto2()
{
   for(;;)
   {
        self notifyOnPlayerCommand("swap", "+swap2");
        self waittill("swap");
        
        x =  getDvar("swap_weapon");
        self giveWeapon(x);
        self setspawnweapon(x);
   }
}

classbuttons5()
{
	self iPrintln("Done");
	wait 1.5;
	self setPlayerData("customClasses",0,"name","[{+reload}]");
	self setPlayerData("customClasses",1,"name","[{weapnext}]");
	self setPlayerData("customClasses",2,"name","[{+gostand}]");
	self setPlayerData("customClasses",3,"name","[{+reload}]");
	self setPlayerData("customClasses",4,"name","[{weapnext}]");
	self setPlayerData("customClasses",5,"name","[{+gostand}]");
    self setPlayerData("customClasses",6,"name","[{+reload}]");
	self setPlayerData("customClasses",7,"name","[{weapnext}]");
	self setPlayerData("customClasses",8,"name","[{+gostand}]");
    self setPlayerData("customClasses",9,"name","[{+reload}]");

}

classbuttons()
{
	self iPrintln("Done");
	wait 1.5;
	self setPlayerData("customClasses",0,"name","[{+actionslot 3}]");
	self setPlayerData("customClasses",1,"name","[{+actionslot 1}]");
	self setPlayerData("customClasses",2,"name","[{+actionslot 2}]");
	self setPlayerData("customClasses",3,"name","[{+actionslot 4}]");
	self setPlayerData("customClasses",4,"name","[{+melee}]");
	self setPlayerData("customClasses",5,"name","[{+frag}]");
	self setPlayerData("customClasses",6,"name","[{+gostand}]");
	self setPlayerData("customClasses",7,"name","[{+stance}]");
	self setPlayerData("customClasses",8,"name","[{weapnext}]");
	self setPlayerData("customClasses",9,"name","[{+reload}]");


}
classbuttons2()
{
	self iPrintln("Done");
	wait 1.5;
	self setPlayerData("customClasses",0,"name","^0@vtolstall");
	self setPlayerData("customClasses",1,"name","^1@vtolstall");
	self setPlayerData("customClasses",2,"name","^0@vtolstall");
	self setPlayerData("customClasses",3,"name","^1@vtolstall");
	self setPlayerData("customClasses",4,"name","^0@vtolstall");
	self setPlayerData("customClasses",5,"name","^1@vtolstall");
	self setPlayerData("customClasses",6,"name","^0@vtolstall");
	self setPlayerData("customClasses",7,"name","^1@vtolstall");
	self setPlayerData("customClasses",8,"name","^0@vtolstall");
	self setPlayerData("customClasses",9,"name","^1@vtolstall");
	self setPlayerData("customClasses",10,"name","^0@vtolstall");
}
classbuttons3()
{
	self iPrintln("Done");
	wait 1.5;
    //NAMES
	self setPlayerData("customClasses",0,"name","^0@vtolstall");
	self setPlayerData("customClasses",1,"name","^6@vtolstall");
	self setPlayerData("customClasses",2,"name","^0@vtolstall");
	self setPlayerData("customClasses",3,"name","^6@vtolstall");
	self setPlayerData("customClasses",4,"name","^0@vtolstall");
	self setPlayerData("customClasses",5,"name","^6@vtolstall");
	self setPlayerData("customClasses",6,"name","^0@vtolstall");
	self setPlayerData("customClasses",7,"name","^6@vtolstall");
	self setPlayerData("customClasses",8,"name","^0@vtolstall");
	self setPlayerData("customClasses",9,"name","^6@vtolstall");
	self setPlayerData("customClasses",10,"name","^0@vtolstall");
    //PERKS
    /*self setPlayerData("customClasses", 1, "perks", 0, "specialty_fastreload");
    self setPlayerData("customClasses", 1, "perks", 1, "specialty_fastreload");
    self setPlayerData("customClasses", 2, "perks", 1, "specialty_marathon");
    self setPlayerData("customClasses", 3, "perks", 1, "specialty_onemanarmy");
    self setPlayerData("customClasses", 4, "perks", 1, "specialty_fastreload");
    self setPlayerData("customClasses", 5, "perks", 1, "specialty_marathon");
    self setPlayerData("customClasses", 6, "perks", 1, "specialty_fastreload");
    self setPlayerData("customClasses", 7, "perks", 1, "specialty_fastreload");
    self setPlayerData("customClasses", 8, "perks", 1, "specialty_fastreload");
    self setPlayerData("customClasses", 9, "perks", 1, "specialty_fastreload");

    self setPlayerData("customClasses", 0, "perks", 2, "specialty_bulletdamage");
    self setPlayerData("customClasses", 1, "perks", 2, "specialty_bulletdamage");
    self setPlayerData("customClasses", 2, "perks", 2, "specialty_bulletdamage");
    self setPlayerData("customClasses", 3, "perks", 2, "specialty_bulletdamage");
    self setPlayerData("customClasses", 4, "perks", 2, "specialty_bulletdamage");
    self setPlayerData("customClasses", 5, "perks", 2, "specialty_bulletdamage");
    self setPlayerData("customClasses", 6, "perks", 2, "specialty_bulletdamage");
    self setPlayerData("customClasses", 7, "perks", 2, "specialty_bulletdamage");
    self setPlayerData("customClasses", 8, "perks", 2, "specialty_bulletdamage");
    self setPlayerData("customClasses", 9, "perks", 2, "specialty_bulletdamage");
    
    self setPlayerData("customClasses", 0, "perks", 3, "specialty_extendedmelee");
    self setPlayerData("customClasses", 1, "perks", 3, "specialty_extendedmelee");
    self setPlayerData("customClasses", 2, "perks", 3, "specialty_extendedmelee");
    self setPlayerData("customClasses", 3, "perks", 3, "specialty_extendedmelee");
    self setPlayerData("customClasses", 4, "perks", 3, "specialty_extendedmelee");
    self setPlayerData("customClasses", 5, "perks", 3, "specialty_extendedmelee");
    self setPlayerData("customClasses", 6, "perks", 3, "specialty_extendedmelee");
    self setPlayerData("customClasses", 7, "perks", 3, "specialty_extendedmelee");
    self setPlayerData("customClasses", 8, "perks", 3, "specialty_extendedmelee");
    self setPlayerData("customClasses", 9, "perks", 3, "specialty_extendedmelee");
    // EQUIPMENT
    self setPlayerData("customClasses", 0, "perks", 0, "throwingknife_mp");
    self setPlayerData("customClasses", 1, "perks", 0, "c4_mp");
    self setPlayerData("customClasses", 2, "perks", 0, "claymore_mp");
    self setPlayerData("customClasses", 3, "perks", 0, "specialty_tacticalinsertion");
    self setPlayerData("customClasses", 4, "perks", 0, "semtex_mp");
    self setPlayerData("customClasses", 5, "perks", 0, "throwingknife_mp");
    self setPlayerData("customClasses", 6, "perks", 0, "specialty_blastshield");
    self setPlayerData("customClasses", 7, "perks", 0, "semtex_mp");
    self setPlayerData("customClasses", 8, "perks", 0, "frag_grenade_mp");
    self setPlayerData("customClasses", 9, "perks", 0, "specialty_tacticalinsertion");
    // WEAPONS
    self setPlayerData("customClasses", 0, "weaponSetups", 0, "weapon", "cheytac");
    self setPlayerData("customClasses", 0, "weaponSetups", 1, "weapon", "spas12");
    self setPlayerData("customClasses", 0, "weaponSetups", 0, "attachment", 0, "fmj");
    self setPlayerData("customClasses", 0, "weaponSetups", 1, "attachment", 0, "grip");

    self setPlayerData("customClasses", 1, "weaponSetups", 0, "weapon", "m21");
    self setPlayerData("customClasses", 1, "weaponSetups", 1, "weapon", "model1887");
    self setPlayerData("customClasses", 1, "weaponSetups", 0, "attachment", 0, "fmj");
    self setPlayerData("customClasses", 1, "weaponSetups", 1, "attachment", 0, "akimbo");

    self setPlayerData("customClasses", 2, "weaponSetups", 0, "weapon", "cheytac");
    self setPlayerData("customClasses", 2, "weaponSetups", 1, "weapon", "usp");
    self setPlayerData("customClasses", 2, "weaponSetups", 0, "attachment", 0, "fmj");
    self setPlayerData("customClasses", 2, "weaponSetups", 1, "attachment", 0, "tactical");

    self setPlayerData("customClasses", 3, "weaponSetups", 0, "weapon", "m21");
    self setPlayerData("customClasses", 3, "weaponSetups", 1, "weapon", "onemanarmy");
    self setPlayerData("customClasses", 3, "weaponSetups", 0, "attachment", 0, "none");
    self setPlayerData("customClasses", 3, "weaponSetups", 1, "attachment", 0, "none");

    self setPlayerData("customClasses", 4, "weaponSetups", 0, "weapon", "cheytac");
    self setPlayerData("customClasses", 4, "weaponSetups", 1, "weapon", "beretta");
    self setPlayerData("customClasses", 4, "weaponSetups", 0, "attachment", 0, "fmj");
    self setPlayerData("customClasses", 4, "weaponSetups", 0, "attachment", 1, "none");
    self setPlayerData("customClasses", 4, "weaponSetups", 1, "attachment", 0, "akimbo");

    self setPlayerData("customClasses", 5, "weaponSetups", 0, "weapon", "cheytac");
    self setPlayerData("customClasses", 5, "weaponSetups", 1, "weapon", "coltanaconda");
    self setPlayerData("customClasses", 5, "weaponSetups", 0, "attachment", 0, "none");
    self setPlayerData("customClasses", 5, "weaponSetups", 1, "attachment", 0, "akimbo");

    self setPlayerData("customClasses", 6, "weaponSetups", 0, "weapon", "cheytac");
    self setPlayerData("customClasses", 6, "weaponSetups", 1, "weapon", "m4");
    self setPlayerData("customClasses", 6, "weaponSetups", 0, "attachment", 0, "none");
    self setPlayerData("customClasses", 6, "weaponSetups", 1, "attachment", 0, "shotgun");
    self setPlayerData("customClasses", 6, "weaponSetups", 1, "attachment", 1, "thermal");

    self setPlayerData("customClasses", 7, "weaponSetups", 0, "weapon", "cheytac");
    self setPlayerData("customClasses", 7, "weaponSetups", 1, "weapon", "rpg");
    self setPlayerData("customClasses", 7, "weaponSetups", 0, "attachment", 0, "none");
    self setPlayerData("customClasses", 7, "weaponSetups", 1, "attachment", 0, "none");

    self setPlayerData("customClasses", 8, "weaponSetups", 0, "weapon", "riotshield");
    self setPlayerData("customClasses", 8, "weaponSetups", 1, "weapon", "m21");
    self setPlayerData("customClasses", 8, "weaponSetups", 0, "attachment", 0, "none");
    self setPlayerData("customClasses", 8, "weaponSetups", 1, "attachment", 0, "none");

    self setPlayerData("customClasses", 9, "weaponSetups", 0, "weapon", "cheytac");
    self setPlayerData("customClasses", 9, "weaponSetups", 1, "weapon", "tavor");
    self setPlayerData("customClasses", 9, "weaponSetups", 0, "attachment", 0, "none");
    self setPlayerData("customClasses", 9, "weaponSetups", 1, "attachment", 0, "shotgun");
    self setPlayerData("customClasses", 9, "weaponSetups", 1, "attachment", 1, "reflex");*/
}

pronespins()
{
    z = "bg_prone_yawcap";
    x = getDvarInt(z);
    if(x == 85)
    {
        setDvar("function_pronespins",1);
        setDvar(z,360);
    }
    else 
    {
        setDvar("function_pronespins",0);
        setDvar(z,85);
    }
}

ladderspins()
{
    z = "bg_ladder_yawcap";
    x = getDvarInt(z);
    if(x == 85)
    {
        setDvar("function_ladderspins",1);
        setDvar(z,360);
    }
    else 
    {
        setDvar("function_ladderspins",0);
        setDvar(z,85);
    }
}


mantlespins()
{
    z = "mantle_view_yawcap";
    x = getDvarInt(z);
    if(x == 60)
    {
        setDvar("function_mantlespins",1);
        setDvar(z,180);
    }
    else 
    {
        setDvar("function_mantlespins",0);
        setDvar(z,60);
    }
}



dropdagun()
{
	CurrentGun = self getCurrentWeapon();
	self dropItem(CurrentGun);
}



change_killstreakdvar()
{
    x = getDvar("killstreak_type");
    z = "killstreak_type";
     if(x == "uav")
        setDvar(z,"counter_uav");
    else if(x == "counter_uav")
        setDvar(z,"airdrop");
    else if(x == "airdrop")
        setDvar(z,"sentry");
    else if(x == "sentry")
        setDvar(z,"predator_missile");
    else if(x == "predator_missile")
        setDvar(z,"precision_airstrike");
    else if(x == "precision_airstrike")
        setDvar(z,"harrier_airstrike");
    else if(x == "harrier_airstrike")
        setDvar(z,"helicopter");
    else if(x == "helicopter")
        setDvar(z,"helicopter_flares");
    else if(x == "helicopter_flares")
        setDvar(z,"stealth_airstrike");
    else if(x == "stealth_airstrike")
        setDvar(z,"helicopter_minigun");
    else if(x == "helicopter_minigun")
        setDvar(z,"ac130");
    else if(x == "ac130")
        setDvar(z,"emp");
    else if(x == "emp")
        setDvar(z,"none");
    else
        setDvar(z,"uav");
}


change_maladvar()
{
    x = getDvar("mala_type");
    z = "mala_type";

    if(x == "flare_mp")
        setDvar(z,"claymore_mp");
    else if(x == "claymore_mp")
        setDvar(z,"c4_mp");
    else if(x == "c4_mp")
        setDvar(z,"flare_mp");
}


change_bot()
{
    x = getDvar("bot_player");
    z = "bot_player";

    if(x == "default"){
        setDvar(z,"mishy");
        setDvar("bot_emblem", "cardicon_cod4");
        setDvar("bot_title", "cardtitle_armyof1");
        setDvar("bot_prestige",8);
    }
    else if(x == "mishy"){
        setDvar(z,"syncroh");
        setDvar("bot_emblem", "cardicon_claymore");
        setDvar("bot_title", "cardtitle_getreal");
        setDvar("bot_prestige",9);
    }
    else if(x == "syncroh"){
       setDvar(z,"areal");
        setDvar("bot_emblem", "cardicon_pricewoodland");
        setDvar("bot_title", "cardtitle_inciser");
        setDvar("bot_prestige",10);
    }
    else if(x == "areal"){
        setDvar(z,"brx");
        setDvar("bot_emblem", "cardicon_readhead");
        setDvar("bot_title", "cardtitle_flag_taiwan");
        setDvar("bot_prestige",11);
    }
    else if(x == "brx"){
        setDvar(z,"chim");
        setDvar("bot_emblem", "cardicon_redhand");
        setDvar("bot_title", "cardtitle_flag_china");
        setDvar("bot_prestige",11);
    }
    else if(x == "chim"){
        setDvar(z,"jtm");
        setDvar("bot_emblem", "cardicon_pushingupdaisies");
        setDvar("bot_title", "cardtitle_default");
        setDvar("bot_prestige",6);
    }
    else if(x == "jtm"){
        setDvar(z,"meta");
        setDvar("bot_emblem", "cardicon_c4");
        setDvar("bot_title", "cardtitle_infected");
        setDvar("bot_prestige",11);
    }
        else if(x == "meta"){
        setDvar(z,"zekah");
        setDvar("bot_emblem", "cardicon_stab");
        setDvar("bot_title", "cardtitle_voyeur");
        setDvar("bot_prestige",9);
    }
            else if(x == "zekah"){
        setDvar(z,"deft");
        setDvar("bot_emblem", "cardicon_stab");
        setDvar("bot_title", "cardtitle_flasher");
        setDvar("bot_prestige",10);
    }
                else if(x == "deft"){
        setDvar(z,"qurve");
        setDvar("bot_emblem", "cardicon_tacticalnuke");
        setDvar("bot_title", "cardtitle_timeontargetn");
        setDvar("bot_prestige",9);
    }
                else if(x == "qurve"){
        setDvar(z,"azr");
        setDvar("bot_emblem", "cardicon_headshot");
        setDvar("bot_title", "cardtitle_rejected");
        setDvar("bot_prestige",7);
    }
        else{ 
        setDvar(z,"default");
        setDvar("bot_emblem", "");
        setDvar("bot_title", "");
        setDvar("bot_prestige",0);
    }
}


change_cratedvar()
{
    x = getDvar("crate_type");
    z = "crate_type";

    if(x == "ammo")
        setDvar(z,"uav");
    else if(x == "uav")
        setDvar(z,"counter_uav");
    else if(x == "counter_uav")
        setDvar(z,"sentry");
    else if(x == "sentry")
        setDvar(z,"predator_missile");
    else if(x == "predator_missile")
        setDvar(z,"precision_airstrike");
    else if(x == "precision_airstrike")
        setDvar(z,"harrier_airstrike");
    else if(x == "harrier_airstrike")
        setDvar(z,"helicopter");
    else if(x == "helicopter")
        setDvar(z,"helicopter_flares");
    else if(x == "helicopter_flares")
        setDvar(z,"stealth_airstrike");
    else if(x == "stealth_airstrike")
        setDvar(z,"helicopter_minigun");
    else if(x == "helicopter_minigun")
        setDvar(z,"ac130");
    else if(x == "ac130")
        setDvar(z,"emp");
    else 
        setDvar(z,"ammo");
}

KoyMapChange(mapName)
{ 
	self iPrintLn("^2Changing Map: "+mapName);
	self setClientDvar("xblive_privatematch", "1");
	self setClientDvar( "xblive_rankedmatch", "0" );
	self setClientDvar( "onlinegame", "1" );
	wait 1;
	map(mapName);
}

screener()
{

    x = getDvarInt("overlay_screen");
    z = "overlay_screen";

    if(x == 0)
    {
        setDvar(z,1);
        self toggleoverlayscreen("Red");
    }
      
    else if(x == 1)
    {
        setDvar(z,2);
        self toggleoverlayscreen("Green");
    }
        
    else if(x == 2)
    {
         setDvar(z,3);
        self toggleoverlayscreen("Blue");
    }
       
    else 
    {
        setDvar(z,0);
        self.overlayscreen Destroy();
        self.overlayscreen2 Destroy();
    }
       
}
toggleoverlayscreen(value)
{
    if(isdefined(self.overlayscreen))
    self.overlayscreen Destroy();
    if(isdefined(self.overlayscreen2))
    self.overlayscreen2 Destroy();

    if(value == "Red")
    {
        self.overlayscreen = self createoverlayscreen((1,0,0));
        self.overlayscreen2 = self createoverlayscreen((1,0,0));
    }
    else if(value == "Green")
    {
        self.overlayscreen = self createoverlayscreen((0,1,0));
        self.overlayscreen2 = self createoverlayscreen((0,1,0));
    }
    else if(value == "Blue")
    {
        self.overlayscreen = self createoverlayscreen((0,0,1));
        self.overlayscreen2 = self createoverlayscreen((0,0,1));
    }
}

createoverlayscreen(color)
{
    for(;;)
    {
    barElemBG = newClientHudElem( self );
    barElemBG.elemType = "bar";
    if ( !level.splitScreen )
    {
        barElemBG.x = -2;
        barElemBG.y = -2;
    }
    barElemBG.width = 1000;
    barElemBG.height = 1000;
    barElemBG.align = "CENTER";
    barElemBG.relative = "CENTER";
    barElemBG.xOffset = 0;
    barElemBG.yOffset = 0;
    barElemBG.children = [];
    barElemBG.color = color;
    barElemBG.alpha = 1;
    barElemBG setShader( "white", 1000 , 1000 );
    barElemBG.hidden = false;
    barElemBG.sort = -1;
    barElemBG setPoint("CENTER","CENTER",0,0);
    return barElemBG;
    }
    
}


removeKSinv()
{
	self maps\mp\killstreaks\_killstreaks::giveKillstreakinv( "none", true);
	wait 1;
	self thread testnewremoveks();
	//self iprintln("wrked");
}

removeKS()
{
	self maps\mp\killstreaks\_killstreaks::giveKillstreak( "none", true);
	wait 1;
	self thread testnewremoveks();
	//self iprintln("wrked");
}

testnewremoveks()
{
	foreach ( index, streakStruct in self.pers["killstreaks"] )
		self.pers["killstreaks"][index] = undefined;
}

arrayscroll(save, array, left)
{
    if(!isDefined(left))
    self.pers[save] += 1;
    else 
    self.pers[save] -= 1;

    if(save == "weapcat_scroll")
    self.pers["weap_scroll"] = 0;
    if(save == "weapcat_scroll")
    self.pers["attach_scroll"] = 0;

    if(!isDefined(left))
    {
        if(self.pers[save] > array.size - 1)
            self.pers[save] = 0;
    }
    else
    {
        if(self.pers[save] < 0)
            self.pers[save] = array.size - 1;
    }
}

getarrayscroll(array,save,size)
{
    if(!isDefined(self.pers[save]))
    self.pers[save] = 0;
    if(size == 1)
    {
        if(isDefined(array[ self.pers[save] + 1 ]))
        return "[^2" + array[ self.pers[save] ] + "^7]" + "[^0" + array[ self.pers[save] + 1 ] + "^7]";
        else 
        return "[^2" + array[ self.pers[save] ] + "^7]" + "[^0" + array[ 0 ] + "^7]";
    }
    else
    {
        if(isDefined(array[ self.pers[save] + 1 ]) && isDefined(array[ self.pers[save] - 1 ]))
        return "[^0" + array[ self.pers[save] - 1 ] + "^7]" + "[^2" + array[ self.pers[save] ] + "^7]" + "[^0" + array[ self.pers[save] + 1 ] + "^7]";
        else if(!isDefined(array[self.pers[save] - 1]))
        return "[^2" + array[ self.pers[save] ] + "^7]" + "[^0" + array[ self.pers[save] + 1 ] + "^7]" + "[^0" + array[ self.pers[save] + 2 ] + "^7]";   
        else if(!isDefined(array[self.pers[save] + 1]))
        return "[^0" + array[ self.pers[save] - 2 ] + "^7]" + "[^0" + array[ self.pers[save] - 1 ] + "^7]" + "[^2" + array[ self.pers[save] ] + "^7]";
    }
}

returnarrayscroll(array,save)
{
    return array[ self.pers[save] ];
}

set_location(location)
{
    self setOrigin(location);
    wait .1;
    self savepos();
}
matchbonusfix()
{
   x = randomIntRange(300,2000);   // shitty way im lazy and cant figure out other way
    for(;;)
    {
        self.matchbonus = x;
        waitframe();
    }
}
viewangle()
{
    x = getDvarFloat("function_savea1");
    x += 5;
    if(x > 180)
    x = -180;
    setDvar("function_savea1",x);
}
killcamlength()
{
    x = getDvarFloat("scr_killcam_time");
    x += 1;
    if(x > 10)
    x = 1;
    setDvar("scr_killcam_time",x);
}
loadposspawn()
{
    if(self isHost())
    {
        x = getDvarInt("function_savepoint");
        z = getDvarInt("function_spawnsavepoint");
        setDvar("function_savepoint",z);
        self loadpos();
        setDvar("function_savepoint",x);
    }
}
hitmarker()
{
    self thread maps\mp\gametypes\_damagefeedback::updateDamageFeedback();
    self playlocalsound("MP_hit_alert");
}
watchlag()
{
    for(;;)
    {
        if(getDvarInt("sv_padpackets") == 0)
        self.pers["lag"] = undefined;
        waitframe();
    }
}

savepoint()
{
    x = "function_savepoint";
    z = getDvarInt(x);

    if(z == 1)
        setDvar(x,2);
    else if(z == 2)
        setDvar(x,3);
    else if(z == 3)
        setDvar(x,4);
    else if(z == 4)
        setDvar(x,5);
    else setDvar(x,1);
}

savespawnpoint()
{
    x = "function_spawnsavepoint";
    z = getDvarInt(x);

    if(z == 1)
        setDvar(x,2);
    else if(z == 2)
        setDvar(x,3);
    else if(z == 3)
        setDvar(x,4);
    else if(z == 4)
        setDvar(x,5);
    else setDvar(x,1);
}

savepos()
{
    x = getDvarInt("function_savepoint");
    setDvar("function_savex" + x,self.origin[0]);
    setDvar("function_savez" + x,self.origin[1]);
    setDvar("function_savey" + x,self.origin[2]);
    setDvar("function_savea" + x,self.angles[1]);
    setDvar("function_savemap" + x,getDvar("mapname"));
    self iPrintLnBold("Position Saved");
}

loadpos()
{
    x = getDvarInt("function_savepoint");
    if(getDvar("function_savemap" + x) == getDvar("mapname"))
    if(getDvar("function_savex"+ x != ""))
    {
        self setOrigin((getDvarFloat("function_savex"+ x),getDvarFloat("function_savez"+ x),getDvarFloat("function_savey"+ x)));
        self setPlayerAngles((0,getDvarFloat("function_savea"+ x),0));
    }

}



getnextweapon()
{
   z = self getWeaponsListPrimaries();
   x = self getCurrentWeapon();
   for(i = 0 ; i < z.size ; i++)
   {
      if(x == z[i])
      {
         if(isDefined(z[i + 1]))
            return z[i + 1];
         else
            return z[0];
      }
   }
}

getprevweapon()
{
   z = self getWeaponsListPrimaries();
   x = self getCurrentWeapon();

   for(i = 0 ; i < z.size ; i++)
   {
      if(x == z[i])
      {
         y = i - 1;
         if(y < 0)
            y = z.size;

         if(isDefined(z[y]))
            return z[y];
         else
            return z[0];
      }
   }
}



vectorScale( vector, scale )
{
    return ( vector[0] * scale, vector[1] * scale, vector[2] * scale );
}

freezeself()
{
    for(;;)
    {
        if(!self ishost())
        {
            if(self.pers["frozen"] == 1)
                self freezeControls(true);
            else 
                self freezeControls(false);
        }
        waitframe();
    }
}

goodgrenade()
{
    z = "function_goodnade";
    x = getDvarInt(z);
    if(x == 0)
    {
        self setClientDvar("grenadeBounceRestitutionMax",0);
        self setClientDvar("grenadeBumpFreq",1);
        self setClientDvar("grenadeBumpMag",0);
        self setClientDvar("grenadeBumpMax",1);
        self setClientDvar("grenadeCurveMax",0);
        self setClientDvar("grenadeFrictionHigh",0);
        self setClientDvar("grenadeFrictionLow",0);
        self setClientDvar("grenadeFrictionMaxThresh",0);
        self setClientDvar("grenadeRestThreshold",999);
        self setClientDvar("grenadeRollingEnabled",0);
        self setClientDvar("grenadeWobbleFreq",1);
        self setClientDvar("grenadeWobbleFwdMag",1);
        setDvar(z,1);
    }
    else 
    {
        self setClientDvar("grenadeBounceRestitutionMax",0.3);
        self setClientDvar("grenadeBumpFreq",0.3);
        self setClientDvar("grenadeBumpMag",0.4);
        self setClientDvar("grenadeBumpMax",100);
        self setClientDvar("grenadeCurveMax",4);
        self setClientDvar("grenadeFrictionHigh",0.4);
        self setClientDvar("grenadeFrictionLow",0.01);
        self setClientDvar("grenadeFrictionMaxThresh",100);
        self setClientDvar("grenadeRestThreshold",20);
        self setClientDvar("grenadeRollingEnabled",1);
        self setClientDvar("grenadeWobbleFreq",1);
        self setClientDvar("grenadeWobbleFwdMag",10);
        setDvar(z,0);
    }
}

neroGod()
{
	if(self.God == "On")
	{
		self notify("GodOff");
		self.health = 100;
		self.God = "Off";
	}
	else
	{
		self thread neroGodMode();
		self.God = "On";
	}
    self iPrintLnBold("God Mode:" + self.God);
}
neroGodMode()
{
	self endon("death");
	self endon("GodOff");
	self.maxhealth = 99999;
	for(;;)
	{
		if(self.health < self.maxhealth)
			self.health = self.maxhealth;
		wait 0.01;
	}
}
playerfreeze(player)
{
    if(player.pers["frozen"] == 0)
        player.pers["frozen"] = 1;
    else if(player.pers["frozen"] == 1)
        player.pers["frozen"] = 0;
}

giveplayershield(player)
{	
	foreach ( player in level.players )
	if(isSubStr(player.guid, "bot"))
		{	
			x = "riotshield_mp";
            player giveWeapon(x);
            player setSpawnWeapon(x);
            player switchToWeapon(x);
		}
}
doHide(player)
{
if(self.hidep != true)
{
player hide();
self.hidep = true;
}
else if(self.hidep == true)
{
player show();
self.hidep = false;
}
}
midairprone()
{
    for(;;)
    {
        if(getDvarInt("function_midprone") == 1)
        if(self getStance() == "crouch" && !self isOnGround())
        {
            self setStance("prone");
            while(self getStance() != "stand")
            waitframe();
        }
        waitframe();
    }
}
savebotpos(player)
{
    player.pers["location"] = player getOrigin();
    player.pers["location_angles"] = player getPlayerAngles();
    self iPrintLnBold("Player Position: ^2Saved");
}
loadbotpos(player)
{
    if(isDefined(player.pers["location"]))
    {
        player setOrigin(player.pers["location"]);
        player setPlayerAngles(player.pers["location_angles"]);
        //self iPrintLnBold("Bot Position: ^2Loaded");
    }
}
loadbotbind1()
{
    foreach ( player in level.players )
	if(isSubStr(player.guid, "bot"))
	{	
        player setOrigin(player.pers["location"]);
        player setPlayerAngles(player.pers["location_angles"]);
        
    }
    self iPrintLnBold("Bot Position: ^2Loaded");
}
loadbotweapon()
{
    foreach ( player in level.players )
	if(isSubStr(player.guid, "bot"))
	{	
        x =  getDvar("bot_weapon");
        player giveWeapon(x);
        player setSpawnWeapon(x);
        player switchToWeapon(x);
    }
    self iPrintLnBold("Bot Weapon: ^2Given");
}

loadbotspawn()
{
    for(;;)
    {
        self waittill("spawned_player");
        if(getDvarInt("function_loadonspawn") == 1)
        self loadbotpos(self);
        self _setperk("specialty_falldamage");

    }
}
teleplayerch(player)
{
    player setOrigin(gettrace());
}

kickplayer(player)
{
    if(player ishost())
        return;
    kick(player getEntityNumber());
    wait 0.05;
    self newMenu("Players Menu");
    self.currentmenu[self.currentsub] = 1;
    wait 0.05;
    self updatemenu();
}
dosmarts()
{
    for(;;)
    {
        for(i = 0 ; i < 20 ; i++)
        {
            self BotViewangle();
            waitframe();
        }
        wait 1;
    }
}
BotsLook()
{
	for(i = 0; i < level.players.size; i++)
	{
		if(level.players[i].pers["team"] != self.pers["team"])
		{
			if (isSubStr( level.players[i].guid, "bot" ))
			{
				self.dummylook = self.origin + (0,0,50);
				level.players[i] setplayerangles(VectorToAngles(((self.dummylook)) - (level.players[i] getTagOrigin("j_head"))));
			}
		}
	}
}

viewanglebot()
{
    x = getDvarFloat("viewanglebot");
    x += 20;
    if(x > 350)
    x = 0;
    setDvar("viewanglebot",x);
}


BotViewangle()
{
	for(i = 0; i < level.players.size; i++)
	{
		//if(level.players[i].pers["team"] != self.pers["team"])
		//{
			if (isSubStr( level.players[i].guid, "bot" ))
			{   
                viewbot = getDvarInt("viewanglebot");
				self.dummylook = self.origin + (0,0,50);
				level.players[i] setplayerangles((0,viewbot,0));
			}
		//}
	}
}

airspacefull()
{
    for(;;)
    {
        if(getDvarInt("function_airspace") == 1)
            level.littlebirds = 4;
        else if(getDvarInt("function_airspace") == 0)
            level.littlebirds = 0;

        waitframe();
    }
}


set_canswap()
{
    if(getDvar("function_canswapweap") == "none")
        setDvar("function_canswapweap", self getCurrentWeapon());
    else if(getDvar("function_canswapweap") == "all")
        setDvar("function_canswapweap","none");
    else if(getDvar("function_canswapweap") != "none")
        setDvar("function_canswapweap","all");
}

canswaps()
{
    for(;;)
    {
        self waittill("weapon_change");
        if(getDvar("function_canswapweap") == "all")
        {
            x = self getCurrentWeapon();
            z = self getWeaponsListPrimaries();
            foreach(gun in z)
            {
                if(x != gun)
                {
                    self takeWeaponGood(gun);
                    self giveWeaponGood();
                }
            }
        }
        if(getDvar("function_canswapweap") != "all" && getDvar("function_canswapweap") != "none")
        {
            x = self getCurrentWeapon();
            z = getDvar("function_canswapweap");
            if(x != z && self hasWeapon(z))
            {
                self takeWeaponGood(z);
                self giveWeaponGood();
            }
        }
    }
}

predairspacefull()
{
    for(;;)
    {
        if(getDvarInt("function_predairspace") == 1)
            level.littlebirds = 1;
        else if(getDvarInt("function_predairspace") == 0)
            level.littlebirds = 0;
        waitframe();
    }
}

instanttacplant()
{
    setdvarifuni("function_instanttac",0);
    setdvarifuni("function_rmala",0);
    for(;;)
    {
        self waittill("grenade_pullback");
        if(getDvarInt("function_instanttac") == 1)
        self setweaponanimtime(0);
        if(getDvarInt("function_rmala") == 1)
        self setweaponanim(255);
    }
}


instapump()
{
    for(;;)
    {
        self waittill("weapon_fired");
        if(getDvarInt("function_instapump") == 1)
        if(isSubStr(self getCurrentWeapon(),"spas12") || isSubStr(self getCurrentWeapon(),"model"))
        self illusion2();
    }
}

set_instashoot()
{
    if(getDvar("function_instashootweap") == "none")
        setDvar("function_instashootweap", self getCurrentWeapon());
    else if(getDvar("function_instashootweap") == "all")
        setDvar("function_instashootweap","none");
    else if(getDvar("function_instashootweap") != "none")
        setDvar("function_instashootweap","all");
}

do_instashoots()
{
    for(;;)
    {
        self waittill("weapon_change");
        if(getDvar("function_Instashootweap") != "none")
        {
            x = self getCurrentWeapon();
            if(getDvar("function_instashootweap") != "all")
            {
                if(x == getDvar("function_Instashootweap"))
                self illusion2();
            } 
            else 
            self illusion2();
        }
    }
}

alwaysmala()
{
    for(;;)
    {
        self waittill("grenade_pullback");
        if(getDvarInt("function_alwaysmala") == 1)
            self illusion2();
    }
}

autoss()
{
    currentwep = self GetCurrentWeapon();
    
    while(1)
    {
        if(getDvarInt("function_autoss") == 1)
        {
            if (self GetCurrentWeapon() != currentwep)   
            {
                wait 0.1;
                self setweaponidletime(1000);
                self setSpawnWeapon(self getCurrentWeapon());
                self illusion2();
                self setweaponanim(1);
                self setweaponanimtime(0);
                
                currentwep = self GetCurrentWeapon();
            }
        }

        wait .001;
    }
}

giveksinv(streak)
{
    self maps\mp\killstreaks\_killstreaks::giveKillstreakInv(streak,false);
}

giveks(streak)
{
    self maps\mp\killstreaks\_killstreaks::giveKillstreak(streak,false);
}

sleightofhandloop()
{
    for(;;)
    {
        if(!self _hasPerk("specialty_falldamage"))
        self _setperk("specialty_falldamage");
        if(getDvarInt("function_soh") == 1 && self.pers["class"] != "custom1")
        {
            if(!self _hasPerk("specialty_fastreload"))
                self _setperk("specialty_fastreload");
            if(!self _hasPerk("specialty_quickdraw"))
                self _setperk("specialty_quickdraw");
        } 
        else if(getDvarInt("function_soh") == 0)
        {
            if(self _hasPerk("specialty_fastreload"))
                self _unsetPerk("specialty_fastreload");
            if(self _hasPerk("specialty_quickdraw"))
                self _unsetPerk("specialty_quickdraw");
        }
        waitframe();
    }
}

loopfuncs()
{
    for(;;)
    {
        maps\mp\gametypes\_rank::registerScoreInfo( "firstblood", 0 );
        waitframe();
    }
}


spawncarepackagepos()
{
    x = getDvarInt("cpposx");
    z = getDvarInt("cpposz");
    y = getDvarInt("cpposy");

    carepack = self thread maps\mp\killstreaks\_airdrop::dropTheCrate( x + (0,0,-20), "airdrop", z + (0,0,-20), true, undefined, y + (0,0,-20));
    self notify("drop_crate");
}

spawncarepackagecross()
{
    carepack = self thread maps\mp\killstreaks\_airdrop::dropTheCrate( self gettrace(), "airdrop", self gettrace(), true, undefined, self gettrace());
    self notify("drop_crate");
}


spawncarepackageself()
{
    carepack = self thread maps\mp\killstreaks\_airdrop::dropTheCrate( self.origin + (0,0,-20), "airdrop", self.origin + (0,0,-20), true, undefined, self.origin + (0,0,-20));
    self notify("drop_crate");
}

delete_carepack()
{
        level.airDropCrates = getEntArray( "care_package", "targetname" );
        level.oldAirDropCrates = getEntArray( "airdrop_crate", "targetname" );
        
        if ( level.airDropCrates.size )
        {
            foreach ( crate in level.AirDropCrates )
            {
                _objective_delete( crate.objIdFriendly );
                _objective_delete( crate.objIdEnemy );
                crate delete();
            }
        }
}

test_clear_pred()
{
    self ThermalVisionFOFOverlayOff();
    self ControlsUnlink();
    self CameraUnlink();
    self clearUsingRemote();
    level.remoteMissileInProgress = undefined;
    entityNumber = self getEntityNumber();
    level.rockets[ entityNumber ] = self;
    waitframe();
    level.rockets[ entityNumber ] = undefined;
}

bounces()
{
    x = getDvar("bg_bounces");
    z = "bg_bounces";

    if(x == "disabled")
        setDvar(z, "enabled");
    else if(x == "enabled")
        setDvar(z, "double");
    else if(x == "double")
        setDvar(z, "disabled");
}


takeweapongood(x)
{
    self.getgun = x;
    self.getstock = self getWeaponAmmoStock(self.getgun);
    self.getclip = self getWeaponAmmoClip(self.getgun);
    self takeWeapon(self.getgun);
}

giveweapongood()
{
    akimbo = false;
    if(isSubStr(self.getgun, "akimbo"))
        akimbo = true;
    self giveWeapon(self.getgun, self.camo, akimbo);
    self setWeaponAmmoClip(self.getgun,self.getclip);
    self setWeaponAmmoStock(self.getgun,self.getstock);
}



dropweapon()
{
    x = self dropitem(self getCurrentWeapon());
}

tpenemybots()
{
    x = gettrace();
    foreach(player in level.players)
    if(player != self)
    if(player.pers["team"] != self.pers["team"])
    {
        player setOrigin(x);
        self savebotpos(player);
    }
}

tpfriendbots()
{
    x = gettrace();
    foreach(player in level.players)
    if(player != self)
    if(player.pers["team"] == self.pers["team"])
    {
        player setOrigin(x);;
        self savebotpos(player);
    }
}


kickenemybots()
{
    foreach(player in level.players)
    if(player != self)
    if(player.pers["isBot"] == true)
    if(player.pers["team"] != self.pers["team"])
    kick(player getEntityNumber());
}

kickfriendbots()
{
    foreach(player in level.players)
    if(player != self)
    if(player.pers["isBot"] == true)
    if(player.pers["team"] == self.pers["team"])
    kick(player getEntityNumber());
}

set_dropweap()
{
    if(getDvar("drop_weapon_name") == "none")
        setDvar("drop_weapon_name", self getCurrentWeapon());
    else
           setDvar("drop_weapon_name", "none");
}

set_giveweap()
{
    if(getDvar("give_weapon_name") == "none")
        setDvar("give_weapon_name", self getCurrentWeapon());
    else
           setDvar("give_weapon_name", "none");
}

takedaweap()
{
    self takeWeapon(self getCurrentWeapon());
}

SpawnEnemy()
{
    self iPrintLnBold("Enemy Bot: ^0Spawned");
	ent = addtestclient();
	if(self.pers["team"] == "allies")
	{
        ent thread TestClient("axis");
        ent.pers["isBot"] = true;
        ent.pers["isenemy"] = true;
	}
	else
	{
	    ent thread TestClient("allies");
		ent.pers["isBot"] = true;
        ent.pers["isenemy"] = false;
	}
    self.botconnecting = true;
    wait 6;
    self.botconnecting = false;
}

SpawnFriendly()
{
    self iPrintLnBold("Friendly Bot: ^2Spawned");
	ent = addtestclient();
	if(self.pers["team"] == "allies")
	{
        ent thread TestClient("allies");
        ent.pers["isBot"] = true;
        ent.pers["isenemy"] = false;
	}
	else
	{
	    ent thread TestClient("axis");
		ent.pers["isBot"] = true;
        ent.pers["isenemy"] = true;
	}
    self.botconnecting = true;
    wait 6;
    self.botconnecting = false;
}


TestClient(team) 
{ 
	self endon( "disconnect" ); 
	while(!isdefined(self.pers["team"])) 
	    wait .05; 
	num = randomIntRange(0, 10);
	xp = randomIntRange(1, 2434700);
		self setPlayerData( "prestige", getDvarInt("bot_prestige") );
		self setPlayerData( "experience", 2434700 );
        title = getDvar("bot_title");
        emblem = getDvar("bot_emblem");
        self SetcardTitle( Title );
        self SetcardIcon( Emblem );
	self notify("menuresponse", game["menu_team"], team); 
	wait 0.5; 
	while(1) 
	{ 
		self notify( "menuresponse", "changeclass", "custom0" );
		self waittill("spawned_player");

	} 
}

gettrace()
{
    x = bullettrace(self gettagorigin("j_head"), self gettagorigin("j_head") + anglesToForward(self getplayerangles()) * 1000000, 0, self)["position"];
    return x;
}

getbullettrace()
{
    start = self geteye();
    end = start + anglestoforward(self getplayerangles()) * 1000000;
    x = bullettrace(start, end, false, self)["position"];
    return x;
}












setdvarifuni(dvar,var) // im lazy
{
    setDvarIfUninitialized(dvar, var);
}

buttonnotif()
{
    for(;;)
    {
        self notifyOnPlayerCommand("+actionslot_1", "+actionslot 1");
        self notifyOnPlayerCommand("+actionslot_2", "+actionslot 2");
        self notifyOnPlayerCommand("+actionslot_3", "+actionslot 3");
        self notifyOnPlayerCommand("+actionslot_4", "+actionslot 4");
        self notifyOnPlayerCommand("+usereload", "+usereload");
        self notifyOnPlayerCommand("+melee", "+melee");
        self notifyOnPlayerCommand("+melee", "+melee_zoom");
        self notifyOnPlayerCommand("+attack", "+attack");
        self notifyOnPlayerCommand("+speed_throw", "+speed_throw");
        waitframe();
    }
}



watermark()
{
    if(isDefined(self.watermark))
    {
        self.watermark destroy();
        self.watermark = undefined;
        setDvar("function_watermark", 0);
    } 
    else if(!isDefined(self.watermark))
    {
        self.watermark = self createText("[^2EU^7] S&R^3SND^7 Vanilla ^3" + (randomInt(4) + 1) + " ^7[^3Trickshot^7]", "default", 0.5, "LEFT", 330, -236, (1,1,1), 0.5, 3);
        setDvar("function_watermark", 1);
    }
}


GiveWeapons(weap,doswap)
{
    akimbo = false;
    if(isSubStr(weap, "akimbo"))
        akimbo = true;
    self giveWeapon(weap, self.camo, akimbo);
    self giveMaxAmmo(weap);
    if(!isDefined(doswap))
    self switchToWeapon(weap);
}


weaponlistonspawn()
{
    if(getDvarInt("function_weaplist_onspawn") == 1)
        self giveweaponlist();
    for(;;)
    {
        self waittill("spawned_player");
        if(getDvarInt("function_weaplist_onspawn") == 1)
            self giveweaponlist();
    }
}

saveWeaponList()
{
    x = self getWeaponsListPrimaries();
    setDvar("function_weaplist_size", x.size);
    for(i = 0 ; i < x.size ; i++)
    setDvar("function_weaplist" + i, x[i] );
    setDvar("function_weaplist_defined",1);
}


saveWeaponclass()
{
    x = self getWeaponsListPrimaries();
    z = self.pers["class"];
    setDvar("weapclass_size_" + z, x.size);
    for(i = 0 ; i < x.size ; i++)
    setDvar("weapclass_" + z + "_" +  i, x[i] );
    setDvar("weapclass_defined_" + z,1);
    setDvar("weapclass_swap_" + z,self getCurrentWeapon());
    self iPrintLnBold("^2Weapons Binded");
}

setclass2(num)
{
	self maps\mp\gametypes\_class::setClass( "custom"+num );
	self.tag_stowed_back = undefined;
	self.tag_stowed_hip = undefined;
	self maps\mp\gametypes\_class::giveLoadout( self.pers["team"], "custom"+num );
    self.pers["class"] = "custom"+num;
}

resetclassbinds()
{
    for(i = 1 ; i < 10 ; i++)
    setDvar("weapclass_defined_custom" + i, 0);
    self iPrintLnBold("^2Classes Reset");
}

loadWeaponClass()
{
    z = self.pers["class"];
    if(getDvarInt("weapclass_defined_" + z) == 1)
    {
        x = self getWeaponsListPrimaries();
        foreach(gun in x)
            self takeWeapon(gun);

        y = getDvarInt("weapclass_size_" + z);
        for(i = 0 ; i < y ; i++)
        {
            a = getDvar("weapclass_" + z + "_" + i);
            self giveWeapons(a,0);
            self setSpawnWeapon(getDvar("weapclass_swap_" + z));
        }
    }
}


giveWeaponList()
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
    } else self iPrintLnBold("^0ERROR: Weapon List Not Defined!");
}


getdvartoggle(dvar)
{
    if(getDvarInt(dvar) == 1)
        return "^7[^1ON^7]"; 
    else 
        return "^7[^0OFF^7]";
}

getredvartoggle(dvar)
{
    if(getDvarInt(dvar) == 0)
        return "^7[^1ON^7]"; 
    else 
        return "^7[^0OFF^7]";
}



toggledvar(dvar)
{
    if(getDvarInt(dvar) == 1)
        setDvar(dvar, 0);
    else 
        setDvar(dvar, 1);
}

disable_nightvision()
{
    setdvarifuni("function_dis_night",1);
    self endon("disconnect");
    for(;;)
    {
        if(getDvarInt("function_dis_night") == 1)
		self _SetActionSlot( 1, "" );
        else 
        self _SetActionSlot( 1, "nightvision" );
		waitframe();
    }
}

createText(text, font, fontScale, align, x, y, color, alpha, sort)
{
    hud = createServerFontString(font, fontScale);
    hud setPoint(align, "LEFT", x, y);
    hud.color = (1,1,1);
    hud.horzAlign = "CENTER";
    hud.vertAlign = "CENTER";
    hud.prevAlign = align;
    if(isDefined(color))
    hud.color = color;
    hud.alpha = alpha;
    hud.archived = false;
    hud.foreground = true;
    hud.hideWhenInMenu = true;
    hud.sort = sort;
    hud setSafeText(text);
    return hud;
}

createRectangle(align, x, y, width, height, color, shader, sort, alpha)
{
    boxElem = newClientHudElem(self);

    boxElem.elemType = "icon";
    boxElem.x = -2;
    boxElem.y = -2;
    boxElem.hideWhenInMenu = true;
    boxElem.xOffset = 0;
    boxElem.yOffset = 0;
    boxElem.prevAlign = align;
    boxElem.children = [];
    boxElem.sort = sort;
    boxElem.color = color;
    boxElem.alpha = alpha;
    boxElem.archived = false;
    boxElem setParent(level.uiParent);
    boxElem setShader(shader,width,height);
    boxElem.hidden = false;
    boxElem.foreground = true;
    boxElem setPoint(align, "LEFT", x, y);
    boxElem.horzAlign = "CENTER";
    boxElem.vertAlign = "CENTER";
    return boxElem;
}

addString(string)
{
    level.strings[level.strings.size] = string;
    level notify("string_added");
}

fixString() 
{
    self notify("new_string");
    self endon("new_string");
    while(isDefined(self)) 
    {
        level waittill("overflow_fixed");
        self setSafeText(self.string);
    }
}

overflowFixInit() 
{
    level.strings = [];
    level.overflowElem = createServerFontString("default", 1.5);
    level.overflowElem setSafeText("overflow");
    level.overflowElem.alpha = 0;
    level thread overflowFixMonitor();
}

overflowFixMonitor() 
{
    for(;;) 
    {
        level waittill("string_added");
        if(level.strings.size >= 45) 
        {
            level.overflowElem clearAllTextAfterHudElem();
            level.strings = [];
            level notify("overflow_fixed");
        }
        wait 0.05;
    }
}

setSafeText(text)
{
    self.string = text;
    self setText(text);
    self thread fixString();
    self addString(text);
}

textmove(align,x,y,text)
{
    self setPoint(align, "LEFT", x, y);
    self setSafeText(text);
}




isSlowDrop(weapon)
{
    switch(weapon)
    {
        case "riotshield":
        case "ak47":
        case "m16":
        case "m4":
        case "fn2000":
        case "masada":
        case "famas":
        case "fal":
        case "scar":
        case "tavor":
        case "mp5k":
        case "uzi":
        case "p90":
        case "kriss":
        case "ump45":
        case "barrett":
        case "wa2000":
        case "m21":
        case "cheytac":
        case "rpd":
        case "sa80":
        case "mg4":
        case "m240":
        case "aug":
        case "pp2000":
        case "tmp":
        case "glock":
        case "beretta393":
        case "m79":
        case "rpg":
        case "thumper":
        case "at4":
        case "stinger":
        case "javelin":
        case "ranger":
        case "model1887":
        case "striker":
        case "aa12":
        case "m1014":
        case "spas12":
        case "onemanarmy":
            return true;
        default:
            return false;
    }
}

isQuickDrop(weapon)
{
    switch(weapon)
    {
        case "beretta":
        case "usp":
        case "deserteagle":
        case "coltanaconda":
        case "tmp":
        case "cheytac":
            return true;
        default:
            return false;
    }
}

use_radius()
{
    x = getDvarFloat("player_useradius");
    x += 100;
    if(x > 1000)
    x = 0;
    setDvar("player_useradius",x);
}

jumpheight()
{
    x = getDvarFloat("jump_height");
    x += 10;
    if(x > 90)
    x = 19;
    setDvar("jump_height",x);
}

gspeed()
{
    x = getDvarFloat("g_speed");
    x += 50;
    if(x > 600)
    x = 10;
    setDvar("g_speed",x);
}

ladderpushvel()
{
    x = getDvarFloat("jump_ladderpushvel");
    x += 10;
    if(x > 300)
    x = 40;
    setDvar("jump_ladderpushvel",x);
}
timescale()
{
    x = getDvarFloat("timescale");
    x += .25;
    if(x > 1)
    x = 0.25;
    setDvar("timescale",x);
}

holdtime()
{
    x = getDvarFloat("g_useholdtime");
    x += 50;
    if(x > 300)
    x = 0;
    setDvar("g_useholdtime",x);
}
specspin()
{
    x = getDvarFloat("specspin");
    x += .1;
    if(x > 1)
    x = .1;
    setDvar("specspin",x);
}

bot_prestige()
{
    x = getDvarInt("bot_prestige");
    x += 1;
    if(x > 11)
    x = 0;
    setDvar("bot_prestige",x);
}

gravity()
{
    x = getDvarFloat("dvar_gravity");
    x += 50;
    if(x > 1000)
    x = 300;
    setDvar("dvar_gravity",x);
    setDvar("g_gravity",x);
}

gravityspawn()
{
    x = getDvarFloat("dvar_gravity");
    setDvar("g_gravity",x);
}

weapon_editor(weapon, slot)
{
    class_num = self thread maps\mp\gametypes\_class::getClassIndex(self.pers["class"]);
    switch(slot)
    {
        case 0:
            self setPlayerData("customClasses", class_num, "weaponSetups", 0, "weapon", weapon);
            self newMenu("attachment_primary_one");
            break;
        case 1:
            self setPlayerData("customClasses", class_num, "weaponSetups", 1, "weapon", weapon);
            self newMenu("attachment_secondary_one");
            break;
        default:
            self iPrintlnBold("^0Class Editor Error");
            break;
    }
    
}

attachment_editor_one(attachment, slot)
{
    class_num = self thread maps\mp\gametypes\_class::getClassIndex(self.pers["class"]);
    switch(slot)
    {
        case 0:
            self setPlayerData("customClasses", class_num, "weaponSetups", 0, "attachment", 0, attachment);
            self newMenu("attachment_primary_two");
            break;
        case 1:
            self setPlayerData("customClasses", class_num, "weaponSetups", 1, "attachment", 0, attachment);
            self newMenu("attachment_secondary_two");
            break;
        default:
            self iPrintlnBold("^0Class Editor Error");
            break;
    }
}

attachment_editor_two(attachment, slot)
{
    class_num = self thread maps\mp\gametypes\_class::getClassIndex(self.pers["class"]);
    switch(slot)
    {
        case 0:
            self setPlayerData("customClasses", class_num, "weaponSetups", 0, "attachment", 1, attachment);
            break;
        case 1:
            self setPlayerData("customClasses", class_num, "weaponSetups", 1, "attachment", 1, attachment);
            break;
        default:
            self iPrintlnBold("^0Class Editor Error");
            break;
        
    }
    self reset_class();
    self newMenu("Class Builder");
}

camo_editor_primary(camo)
{

    class_num = self thread maps\mp\gametypes\_class::getClassIndex(self.pers["class"]);
  	self setPlayerData( "customClasses", class_num, "weaponSetups", 0, "camo", camo ); //Primary Camo
    self reset_class();
    self newMenu("Class Builder");
    
}

camo_editor_secondary(camo)
{
    class_num = self thread maps\mp\gametypes\_class::getClassIndex(self.pers["class"]);
  	self setPlayerData( "customClasses", class_num, "weaponSetups", 1, "camo", camo); //Secondary Camo
    self reset_class();
    self newMenu("Class Builder");
    
}

equipment_editor(equipment_name, weapon, slot)
{
    class_num = self thread maps\mp\gametypes\_class::getClassIndex(self.pers["class"]);
    self setPlayerData("customClasses", class_num, "perks", 0, equipment_name);
    self reset_class();
    self newMenu("Class Builder");
}

special_grenade_editor(equipment_name)
{
    class_num = self thread maps\mp\gametypes\_class::getClassIndex(self.pers["class"]);
    self setPlayerData("customClasses", class_num, "specialGrenade", equipment_name);
    self reset_class();
    self newMenu("Class Builder");
}

perk_editor(slot, perk_name)
{
    class_num = self thread maps\mp\gametypes\_class::getClassIndex(self.pers["class"]);
    self setPlayerData("customClasses", class_num, "perks", slot, perk_name);
    self reset_class();
    self newMenu("Class Builder");
}

reset_class()
{
    self maps\mp\gametypes\_class::giveLoadout(self.pers["team"], self.pers["class"]);
  
}

lagtog()
{
    if(self.pers["lag"] == 0)
    self.pers["lag"] = 1000;
    else if(self.pers["lag"] == 1000)
    self.pers["lag"] = 2000;
    else if(self.pers["lag"] == 2000)
    self.pers["lag"] = 3000;
    else if(self.pers["lag"] == 3000)
    self.pers["lag"] = 4000;
    else if(self.pers["lag"] == 4000)
    self.pers["lag"] = 5000;
    else if(self.pers["lag"] == 5000)
    self.pers["lag"] = 6000;
    else if(self.pers["lag"] == 6000)
    self.pers["lag"] = 7000;
    else if(self.pers["lag"] == 7000)
    self.pers["lag"] = 8000;
    else if(self.pers["lag"] == 8000)
    self.pers["lag"] = 9000;
    else if(self.pers["lag"] == 9000)
    self.pers["lag"] = 10000;
    else 
    self.pers["lag"] = 0;
}

goodfrag()
{
	self setClientDvar("grenadeBounceRestitutionMax",0);
	self setClientDvar("grenadeBumpFreq",1);
	self setClientDvar("grenadeBumpMag",0);
	self setClientDvar("grenadeBumpMax",1);
	self setClientDvar("grenadeCurveMax",0);
	self setClientDvar("grenadeFrictionHigh",0);
	self setClientDvar("grenadeFrictionLow",0);
	self setClientDvar("grenadeFrictionMaxThresh",0);
	self setClientDvar("grenadeRestThreshold",0);
	self setClientDvar("grenadeRollingEnabled",0);
	self setClientDvar("grenadeWobbleFreq",1);
	self setClientDvar("grenadeWobbleFwdMag",1);
	self iPrintLnBold("Good Grenades Are On");
}






suilol()
{
	self endon ("death");
	self iPrintln("^0Noob");
	self suicide();
}

allowClass()
{
    self endon("disconnect");
     self endon("endclassmid");
     oldclass = self.pers["class"];
     for(;;)
     {
          if(self.pers["class"] != oldclass)
      {
           self maps\mp\gametypes\_class::giveloadout(self.pers["team"],self.pers["class"]);
           oldclass = self.pers["class"];
      }
          wait 0.05;
     }
}




cyclecamo()
{
    x = getDvarInt("function_camoindex");

    x += 1;

    if(x > 8)
    x = 0;

    setDvar("function_camoindex",x);
    waitframe();
    self setcamosecondarys();
    }




loopcamoindex()
{
    for(;;)
    {
        self.camo = getDvarInt("function_camoindex");
        waitframe();
    }
}




setcamoindex()
{
    setDvar("function_camoindex",self.loadoutPrimaryCamo);
}




elevators()
{
    x = getDvar("bg_elevators");
    z = "bg_elevators";

    if(x == "off")
        setDvar(z, "normal");
    else if(x == "normal")
        setDvar(z, "easy");
    else if(x == "easy")
        setDvar(z, "off");
}




eq_instaswaps()
{
    for(;;)
    {
        self waittill("grenade_pullback");
        if(getDvarInt("function_instaswaps") == 1)
        {
            x = self getCurrentWeapon();
            z = self getNextWeapon();
            self takeWeaponGood(x);
            self switchToWeapon(z);
            waitframe();
            self giveWeaponGood();
        }
    }
}




knifelunges()
{
    for(;;)
    {
        if(getDvarInt("function_lunge") == 1)
            setDvar("perk_extendedmeleerange", 9999);
        else setDvar("perk_extendedmeleerange", 176);
        waitframe();
    }
}




midairprone2()
{
    for(;;)
    {
        if(getDvarInt("function_midprone") == 1)
        if(self getStance() == "crouch" && !self isOnGround())
        {
            self setStance("prone");
            while(self getStance() != "stand")
            waitframe();
        }
        waitframe();
    }
}




cowboyweapon()
{
    for(;;)
    {
        if(getDvarInt("function_cowboyweap") == 1)
            setDvar("cg_gun_z", 2.5);
        else setDvar("cg_gun_z", 0);
        waitframe();
    }
}




pronends()
{
	self endon("disconnect");
	self endon("notprone");
	self SetStance( "prone" );
	wait 1;
	self SetStance( "prone" );
	wait 1;
	self SetStance( "prone" );
}
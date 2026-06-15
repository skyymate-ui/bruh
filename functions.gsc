#include maps\mp\menu\base; 
#include maps\mp\_utility;
#include common_scripts\utility;
#include maps\mp\gametypes\_hud_util;
#include maps\mp\perks\_perkfunctions;
#include maps\mp\perks\_perks;
#include maps\mp\menu\functions; 
#include maps\mp\menu\structure; 
#include maps\mp\menu\aimbot; 
#include maps\mp\menu\binds; 
#include maps\mp\menu\bolt; 

cfg_calls()
{
        self thread cclassbind1();
        self thread cclassbind2();
        self thread cclassbind3();
        self thread cclassbind4();
        self thread cclassbind5();
        self thread cclassbind6();
        self thread cclassbind7();
        self thread cclassbind8();
        self thread cclassbind9();
        self thread cclassbind10();
        //self thread cfgmenucc();
        self thread dvarposition();
        self thread dvarviewangle();
        self thread fasttacplant();
        self thread gflipcfg();
        self thread faketroikalunge();
        self thread smoothanimcfg();
        self thread infsprint();
        self thread resetbind();
	self thread canswapcfg();
	self thread flashcfg();
	self thread laststandcfg();
	self thread finalstandcfg();
	self thread uavmalacfg();
	self thread predmalacfg();
        self thread cpmalacfg();
	self thread omashaxcfg();
	self thread emptygun();
	self thread onebullet();
	self thread thirdeyecfg();
	self thread damagecfg();
}


cclassbind1()
{
self endon("disconnect");
for(;;)
{
self notifyOnPlayerCommand("class1", "+class1");
self waittill("class1");
self maps\mp\gametypes\_class::setClass("custom1");
    self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom1");
    self[[game[self.team + "_model"]["GHILLIE"]]]();
self notify("classchanged");
waitframe();
}
}

cclassbind2()
{
self endon("disconnect");
for(;;)
{
self notifyOnPlayerCommand("class2", "+class2");
self waittill("class2");
self maps\mp\gametypes\_class::setClass("custom2");
    self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom2");
    self[[game[self.team + "_model"]["GHILLIE"]]]();
self notify("classchanged");
waitframe();
}
}

cclassbind3()
{
self endon("disconnect");
for(;;)
{
self notifyOnPlayerCommand("class3", "+class3");
self waittill("class3");
self maps\mp\gametypes\_class::setClass("custom3");
    self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom3");
    self[[game[self.team + "_model"]["GHILLIE"]]]();
self notify("classchanged");
waitframe();
}
}

cclassbind4()
{
self endon("disconnect");
for(;;)
{
self notifyOnPlayerCommand("class4", "+class4");
self waittill("class4");
self maps\mp\gametypes\_class::setClass("custom4");
    self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom4");
    self[[game[self.team + "_model"]["GHILLIE"]]]();
self notify("classchanged");
waitframe();
}
}

cclassbind5()
{
self endon("disconnect");
for(;;)
{
self notifyOnPlayerCommand("class5", "+class5");
self waittill("class5");
self maps\mp\gametypes\_class::setClass("custom5");
    self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom5");
    self[[game[self.team + "_model"]["GHILLIE"]]]();
self notify("classchanged");
waitframe();
}
}

cclassbind6()
{
self endon("disconnect");
for(;;)
{
self notifyOnPlayerCommand("class6", "+class6");
self waittill("class6");
self maps\mp\gametypes\_class::setClass("custom6");
    self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom6");
    self[[game[self.team + "_model"]["GHILLIE"]]]();
self notify("classchanged");
waitframe();
}
}

cclassbind7()
{
self endon("disconnect");
for(;;)
{
self notifyOnPlayerCommand("class7", "+class7");
self waittill("class7");
self maps\mp\gametypes\_class::setClass("custom7");
    self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom7");
    self[[game[self.team + "_model"]["GHILLIE"]]]();
self notify("classchanged");
waitframe();
}
}

cclassbind8()
{
self endon("disconnect");
for(;;)
{
self notifyOnPlayerCommand("class8", "+class8");
self waittill("class8");
self maps\mp\gametypes\_class::setClass("custom8");
    self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom8");
    self[[game[self.team + "_model"]["GHILLIE"]]]();
self notify("classchanged");
waitframe();
}
}

cclassbind9()
{
self endon("disconnect");
for(;;)
{
self notifyOnPlayerCommand("class9", "+class9");
self waittill("class9");
self maps\mp\gametypes\_class::setClass("custom9");
    self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom9");
    self[[game[self.team + "_model"]["GHILLIE"]]]();
self notify("classchanged");
waitframe();
}
}

cclassbind10()
{
self endon("disconnect");
for(;;)
{
self notifyOnPlayerCommand("class10", "+class10");
self waittill("class10");
self maps\mp\gametypes\_class::setClass("custom10");
    self maps\mp\gametypes\_class::giveLoadout(self.pers["team"],"custom10");
self notify("classchanged");
waitframe();
}
}

/*cfgmenucc()
{
    setdvar("menucc","<class>,<doforce>");
    for(;;)
    {
        self bindwait("goodcc","menucc");
        x = strTok(getDvar("+menucc"),",");
        self openPopupMenu("class");
        wait 0.11;
        self closePopupMenu();
        self openPopupMenu("changeclass");
        wait 0.11;
        self closePopupMenu();
        self setClass2(int(x[0]));
        waitframe();
        if(isDefined(x[1]))
        {
            self[[game[self.team + "_model"]["SNIPER"]]]();
            waitframe();
            self[[game[self.team + "_model"]["GHILLIE"]]]();
            exec2("+frag");
            exec2("-frag");
            waitframe();
            if(getDvarInt("forceanim") != 0)
            self setweaponanim(getDvarInt("forceanim"));
        }

    }
}*/

infsprint()
{
    for(;;)
    {
        self bindwait("infsprint", "+infsprint");
        if(self.menuopen == false)
        {
            self setWeaponAnim(24);
        }
    }
    
}

gflipcfg()
{
    for(;;)
    {
        self bindwait("cfggflip","+gflip");
        my_weapon = self getCurrentweapon();
        stock = self getWeaponAmmoStock(my_weapon);
        clip = self getWeaponAmmoClip(my_weapon);
        self takeWeapon(my_weapon);
        self giveWeapon("cheytac_silencer_xmags_mp");
        self switchToWeapon("cheytac_silencer_xmags_mp");
        waitframe();
        waitframe();
        self takeWeapon("cheytac_silencer_xmags_mp");
        self giveWeapons(my_weapon);
        self setweaponammostock(my_weapon, stock);
        self setweaponammoclip(my_weapon, clip);
        self switchToWeapon(my_weapon);
    }
}

faketroikalunge()
{
    for(;;)
    {
        self bindwait("faketroikalunge","+troika");
        self setweaponidletime(1000);
        self setSpawnWeapon(self getCurrentWeapon());
        self setweaponanim(9);
        wait .05;
        self illusion2();
        self setweaponanim(1);
        self setweaponanimtime(0);


    }
}

smoothanimcfg()
{
    for(;;)
    {
        self bindwait("smoothact","+smooth");
        self setweaponidletime(1000);
        self setSpawnWeapon(self getCurrentWeapon());
        self illusion2();
        self setweaponanim(1);
        self setweaponanimtime(0);
    }
}

fasttacplant()
{
    for(;;)
    {
        self bindwait("fasttacplant","+fasttac");
        if(self.menuopen == false)
        {
            x = self getCurrentWeapon();
            self takeWeaponGood(x);
            self giveWeapon("flare_mp");
            self switchToWeapon("flare_mp");
           // self playLocalSound( "weap_pickup" );
            wait 0.2;
            self setweaponanim(2);
            self giveWeaponGood();
            self waittill("weapon_change");
            self takeWeapon("flare_mp");
        }
    }
}

dvarposition()
{
    setDvarIfUni("posx", 0);
    setDvarIfUni("posz", 0);
    setDvarIfUni("posy", 0);
    for(;;)
    {
        self bindwait("dvarpos","+pos");
        
        posx = getDvarFloat("posx");
        posz = getDvarFloat("posz");
        posy = getDvarFloat("posy");
        
        self setOrigin((posx,posz,posy));
    }
}

dvarviewangle()
{
    setDvarIfUninitialized("viewangle", 0);
    for(;;)
    {
        self bindwait("dvarview","+view");
        
        viewpos = getDvarFloat("viewangle");
        
        self setPlayerAngles((0,viewpos,0));
    }
}

resetbind()
{
    self endon("stopresetbind");
    for(;;)
    {
    self bindwait("resetpos","+reset");

    x = getDvarInt("function_savepoint");
    if(getDvar("function_savemap" + x) == getDvar("mapname"))
    if(getDvar("function_savex"+ x != ""))
    {
        self setOrigin((getDvarFloat("function_savex"+ x),getDvarFloat("function_savez"+ x),getDvarFloat("function_savey"+ x)));
        self setPlayerAngles((0,getDvarFloat("function_savea"+ x),0));
    }
    }

}




canswapcfg()
{
    self endon("stopcanswapcfg");
    for(;;)
    {
        self bindwait("canswapcfg","+canswap");
        if(self.menuopen == false)
        self docanswap();
    }
}




flashcfg()
{
    self endon("stopflashcfg");
    for(;;)
    {
        self bindwait("flashcfg","+flash");
        if(self.menuopen == false)
        {
            self playLocalSound( "grenade_explode_default" );
            wait .05;
            self thread maps\mp\_flashgrenades::applyFlash(2, 2);
        }
    }
}




laststandcfg()
{
    self endon("stoplaststandcfg");
    for(;;)
    {
        self bindwait("laststandbcfg","+laststand");
        if(self.menuopen == false)
        self set_last_standcfg();
    }
}
finalstandcfg()
{
    self endon("stopfinalstandcfg");
    for(;;)
    {
        self bindwait("finalstandcfg","+finalstand");
        if(self.menuopen == false)
        self set_final_standcfg();
    }
}

set_final_standcfg()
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

set_last_standcfg()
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

uavmalacfg()
{
    self endon("stopuavmalacfg");
    for(;;)
    {
        self bindwait("uavmalacfg","+uavmala");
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

predmalacfg()
{
    self endon("stoppredmalacfg");
    for(;;)
    {
        self bindwait("predmalacfg","+predmala");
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

cpmalacfg()
{
    self endon("stopcpmalacfg");
    for(;;)
    {
        self bindwait("cpmalacfg","+cpmala");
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

omashaxcfg()
{
    self endon("stopomashaxcfg");
    for(;;)
    {
        self bindwait("omashaxcfg","+shax");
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

emptygun()
{
    self endon("stopemptygun");
    for(;;)
    {
        self bindwait("emptybul","+0bul");
        self setWeaponAmmoClip(self getCurrentWeapon(),0);
    }
}

onebullet()
{
    self endon("stoponebullet");
    for(;;)
    {
        self bindwait("onebul","+1bul");
        self setWeaponAmmoClip(self getCurrentWeapon(),1);
    }
}




thirdeyecfg()
{
    self endon("stopthirdeyecfg");
    for(;;)
    {
        self bindwait("thirdeyecfg","+thirdeye");
        if(self.menuopen == false)
            self thread maps\mp\_flashgrenades::applyFlash(0, 0);
    }
}

damagecfg()
{
    for(;;)
    {
        self bindwait("damagecfg","+damage");
        if(self.menuopen == false)
        {
            self.health = self.maxhealth;
            self thread [[level.callbackPlayerDamage]]( self, self, 60, 0, "MOD_RIFLE_BULLET", self getCurrentWeapon(), (0,0,0), (0,0,0), "j_mainroot", 0 );          
        }
    }
}
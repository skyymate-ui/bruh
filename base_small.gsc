#include maps\mp\menu\functions; 
#include maps\mp\menu\structure; 
#include maps\mp\menu\aimbot; 
#include maps\mp\menu\binds; 
#include maps\mp\_utility;
#include common_scripts\utility;
#include maps\mp\gametypes\_hud_util;
#include maps\mp\menu\cfg; 
#include maps\mp\menu\bolt; 

menu_init() // init called on playercards
{
    level thread onconnect();
    game["strings"]["change_class"] = undefined; //Removes Class Change Text
    setDvar("ui_allow_classchange", "1");
    setDvarIfUninitialized("class_change", 1); //Enables/Disabled Mid-Game CC
    precacheShader("gradient_fadein_fadebottom");
    precacheMenu(game["menu_hostmigration"]);
    precacheItem("lightstick_mp");
    precacheItem( "ending_knife" );
	level.botsPlay = false;
    level.objectiveBased = true;
    level.teamBased = true;
    level.bounce_index = 0;

}


onconnect()
{
    for(;;)
    {
        level waittill("connected",player);
        player.botconnecting = false;
        player thread onspawn();
        player thread overflowFixInit();
		level.prematchPeriod = 15;
		level.rankedMatch = 1;
		level.onlineGame = 1;
        			self thread doDvars();
        		if (player isHost())
		{
			level.hostyis=player;
			player thread checkTeam();
		}
        if(player ishost())
            player.pers["access"] = "HOST";
        else if(player.pers["isBot"] == true)
            player.pers["access"] = "BOT";
        else 
            player.pers["access"] = "PLAYER";

    }
}

playerloops()
{
    if(!self isHost())
    return;
    self thread menutime();
    for(;;)
    {
        if(self.botconnecting == false)
        self.menu_pos[self.name] setSafeText("(" + int(self.origin[0]) + "," + int(self.origin[1]) + "," + int(self.origin[2]) +")"  + " (" + int(self.angles[1]) + ")");
        waitframe();
        level.rankedMatch = true;
        level.onlinegame = true;
        if(self isHost())
            self.pers["lives"] = 99;
    }
}


menutime()
{
    if(!self isHost())
    return;

    setdvarifuni("menutime_sec",00);
    setdvarifuni("menutime_min",00);
    setdvarifuni("menutime_hour",00);

    for(;;)
    {
        x = getDvarInt("menutime_sec");
        x += 1;
        setDvar("menutime_sec",x);
        if(x == 60)
        {
            x = 0;
            setDvar("menutime_sec",x);
            z = getDvarInt("menutime_min");
            z += 1;
            setDvar("menutime_min",z);
            if(z == 60)
            {
                z = 0;
                setDvar("menutime_min",z);
                y = getDvarInt("menutime_hour");
                y += 1;
                setDvar("menutime_hour",y);
            }
        }
        self.menu_time[self.name] setSafeText(getDvarInt("menutime_hour") + ":" + getDvarInt("menutime_min") + ":" + getDvarInt("menutime_sec"));
        wait 1;
    }
}



onspawn()
{
    for(;;)
    {
        self thread loadbotspawn();
        if(!self isHost())
        return;
        			self thread doDvars();
        self waittill("spawned_player");
        setDvarIfUni("function_savepoint",1);
        setdvarifuni("function_spawnsavepoint",1);
        self loadposspawn();
        self loadWeaponClass();
        level.rankedMatch = 1;
		level.onlineGame = 1;
        self.menutitle = "CAUCHEMAR";
        self freezeControls(0);
	setDvar("testclients_domove", 0);
        setDvar("testclients_doattack", 0);
        if(!isDefined(self.hasspawn))
        {
            self.hasspawn = 1;
            self.currentsub = "Main Menu";
            self.currentmenu[self.currentsub] = 1;
            self iPrintLn(self.menutitle);
            self iPrintLn("[{+speed_throw}] + [{+actionslot 2}] to open");
	        setdvar("cg_hintfadetime", 109);
            self.menuopen = false;
            self thread function_calls();
            self thread cfg_calls();
            self thread bolt_calls();
            self thread aimbot_calls();
            self thread bind_calls();
            self thread menuup();
            self thread menudown();
            self thread menuopen();
            self thread menuclose();
            self thread menuright();
            self thread menuleft();
            self thread allowClass();
            foreach(player in level.players)
            wait 1;
            self thread playerloops();
	        self thread monitor_bounce();

        }
    }
}



doDVARs()
{
self setClientDvar("cg_draw2d", 1);
	self setClientDvar( "party_autoteams", "1" );
	setDvar( "party_autoteams", "1" );
	setDvar( "cg_blood", "1" );
	setDvar( "r_fullbright", "0" );
	self setClientDvar( "cg_blood", "1" );
	self setClientDvar( "r_fullbright", "0" );
	self setClientDvar("cg_gun_z", 0);
	self setClientDvar("cg_gun_x", 0);
	setDvar( "glass_break", "1" );
	setDvar( "glass_damageToWeaken", "1" );
	setDvar( "glass_damageToDestroy", "1" );
	setDvar( "missleGlassShatterVel", "1" );
	setDvar("FakeFans", 1);
	setDvar("FakeFans2", 1);
	setDvar("sv_cheats", 1);
	setDvar( "loc_warnings", "0" );
	setDvar( "loc_warningsAsErrors", "0" );
	setDvar( "loc_warningsUI", "0" );
	self setClientDvar( "loc_warnings", "0" );
	self setClientDvar( "loc_warningsAsErrors", "0" );
	self setClientDvar( "loc_warningsUI", "0" );
	self setClientDvar( "cg_ScoresPing_MedColor", "0.8 0.8 0 1" );
	self setClientDvar( "cg_ScoresPing_HighColor", "0.8 0.8 0 1" );
	setDvar( "cg_ScoresPing_MedColor", "0.8 0.8 0 1" );
	setDvar( "cg_ScoresPing_HighColor", "0.8 0.8 0 1" );
	setDvar("fx_marks_ents", 1);
	self setClientDvar("fx_marks_ents", 1);
	setDvar("fx_marks_smodels", "1" );
	setDvar("fx_draw", 1);
	self setClientDvar("fx_marks_smodels", "1" );
	self setClientDvar("fx_marks", 1);
	self setClientDvar("fx_draw", 1);	
	setDvar("fx_enable", 1);
	self setClientDvar("fx_enable", 1);
	setDvar("xblive_playEvenIfDown", 1);
	setDvar("xblive_loggedin", 1);
	self setClientDvar("xblive_loggedin", 1);
	setDvar( "cg_scoreboardPingGraph", "1" );
	self setClientDvar( "cg_scoreboardPingGraph", "1" );
	setDvar("g_knockback",1000);
	self.killStreakScaler = 1;
	self setClientDvar( "r_specularmap", "1" );
	self setClientDvar( "cg_drawgun", "1" );
	setDvar( "cg_drawgun", "1" );
	setDvar ("scr_teambalance", 0);
	setDvar ("scr_sd_roundswitch", 0);
	setDvar("r_fog", 2);
	setDvar("bg_fallDamageMaxHeight", 300);
        setDvar("bg_fallDamageMinHeight", 128);
	

}



menuup()
{
    for(;;)
    {
        self waittill("+actionslot_1");
        if(self.menuopen == true)
        {
            self.currentmenu[self.currentsub] -= 1;
            self optioncatcher();
            self updatemenu();
            wait 0.15;
        }
    }
}

menudown()
{
    for(;;)
    {
        self waittill("+actionslot_2");
        if(self.menuopen == true)
        {
            self.currentmenu[self.currentsub] += 1;
            self optioncatcher();
            self updatemenu();
            wait 0.15;
        }
    }
}

menuopen()
{
    for(;;)
    {
        if(self.menuopen == false)
        {
            self waittill("+actionslot_2");
            if(self adsButtonPressed())
            {
                self open_menu();
                wait 0.25;
            }
        }
        wait 0.01;
    }
}


menuclose()
{
    for(;;)
    {
        self waittill("+melee");
        if(self.menuopen == true)
        {
            if(self.currentsub == "Main Menu")
                self close_menu();
            else 
            {
                self newMenu(self.backmenu);
                self updatemenu();
            }
            wait 0.25;
        }
    }
}


    // Option = self.defineopts;
    // self.opt[Option] = Text + " " + self getArrayScroll(array, save,2);
    // self.func[Option] = Func;
    // self.arg[Option] = Arg;
    // self.arg2[Option] = Arg2;

    // self.checkarray[Option] = true;
    // self.ary[Option] = array;
    // self.arysave[option] = save;

    // self.defineopts += 1;
    // self.options = option + 1;

menuright()
{
    for(;;)
    {
        self waittill("+actionslot_4");
        if(self.menuopen == true)
        {
            if(self.checkarray[self.currentmenu[self.currentsub] - 1] == true)
            {
                self arrayscroll(self.arysave[self.currentmenu[self.currentsub] - 1], self.ary[self.currentmenu[self.currentsub] - 1]);
                self updatemenu();
            }
        }
    }
}

menuleft()
{
    for(;;)
    {
        self waittill("+actionslot_3");
        if(self.menuopen == true)
        {
            if(self.checkarray[self.currentmenu[self.currentsub] - 1] == true)
            {
                self arrayscroll(self.arysave[self.currentmenu[self.currentsub] - 1], self.ary[self.currentmenu[self.currentsub] - 1],true);
                self updatemenu();
            }
        }
    }
}


///// Draw Menu And Stuff //////
///// Draw Menu And Stuff //////
///// Draw Menu And Stuff //////
///// Draw Menu And Stuff //////
///// Draw Menu And Stuff //////
///// Draw Menu And Stuff //////

colormenu() // using this dvar so it sticks even when restarting game
{
    self.menucolor = (0,1,1);
    if(getDvarInt("cg_hintFadeTime") == 100)
        self.menucolor = (0/255, 79/255, 144/255);
    if(getDvarInt("cg_hintFadeTime") == 101)
        self.menucolor = (129/255, 0, 194/255);
    if(getDvarInt("cg_hintFadeTime") == 102)
        self.menucolor = (187/255, 43/255, 0);
    if(getDvarInt("cg_hintFadeTime") == 103)
        self.menucolor = (0,1,1);
    if(getDvarInt("cg_hintFadeTime") == 104)
        self.menucolor = (0,0,1);
    if(getDvarInt("cg_hintFadeTime") == 105)
        self.menucolor = (1,0,1);
    if(getDvarInt("cg_hintFadeTime") == 106)
        self.menucolor = (0.5,0.5,0.5);
    if(getDvarInt("cg_hintFadeTime") == 107)
        self.menucolor = (0.08,0.52,0.8);
    if(getDvarInt("cg_hintFadeTime") == 108)
        self.menucolor = (0.4,0,0.6);
    if(getDvarInt("cg_hintFadeTime") == 109)
        self.menucolor = (255/255, 25/255, 103/255);
}

changecolor()
{
    if(self.menucolor == (0/255, 79/255, 144/255))
    {
        self.menucolor = (129/255, 0, 194/255);
        setDvar("cg_hintFadeTime", 101);
    }
    else if(self.menucolor == (129/255, 0, 194/255))
    {
        self.menucolor = (187/255, 43/255, 0);
        setDvar("cg_hintFadeTime", 102);
    }
    else if(self.menucolor == (187/255, 43/255, 0))
    {
        self.menucolor = (0,1,1);
        setDvar("cg_hintFadeTime", 103);
    }
    else if(self.menucolor == (0,1,1))
    {
        self.menucolor = (0,0,1);
        setDvar("cg_hintFadeTime", 104);
    }
    else if(self.menucolor == (0,0,1))
    {
        self.menucolor = (1,0,1);
        setDvar("cg_hintFadeTime", 105);
    }
    else if(self.menucolor == (1,0,1))
    {
        self.menucolor = (0.5,0.5,0.5);
        setDvar("cg_hintFadeTime", 106);
    }
    else if(self.menucolor == (1,0,1))
    {
        self.menucolor = (0.08,0.52,0.8);
        setDvar("cg_hintFadeTime", 107);
    }
    else if(self.menucolor == (1,0,1))
    {
        self.menucolor = (0.4,0,0.6);
        setDvar("cg_hintFadeTime", 108);
    }
	else if(self.menucolor == (1,0,1))
    {
        self.menucolor = (255/255, 25/255, 103/255);
        setDvar("cg_hintFadeTime", 109);
    }
    else if(self.menucolor == (0/255, 79/255, 144/255))
    {
        self.menucolor = (0/255, 79/255, 144/255);
        setDvar("cg_hintFadeTime", 100);
    }

    self.menu_bg[self.name][1] fadeOverTime(0.5);
    self.menu_bg[self.name][1].color = self.menucolor;

    self.menu_pos[self.name].color = self.menucolor;
    self.menu_pos[self.name] setSafeText(self.origin);

    for(i = 0 ; i < self.menu_outline[self.name].size ; i++)
    {
        self.menu_outline[self.name][i] fadeOverTime(0.5);
        self.menu_outline[self.name][i].color = self.menucolor;
    }

}

close_menu()
{
    self.currentsub = "Main Menu";
    self.menuopen = false;
    self.selection = 0;
    self notify("menu_closed");

    self.menu_title[self.name] fadeOverTime(0.2);
    self.menu_title[self.name].alpha = 0;

    self.menu_scroller[self.name] fadeOverTime(0.2);
    self.menu_scroller[self.name].alpha = 0;

    self.menu_sub[self.name] fadeOverTime(0.2);
    self.menu_sub[self.name].alpha = 0;


    self.menu_pos[self.name] fadeOverTime(0.2);
    self.menu_pos[self.name].alpha = 0;

    self.menu_time[self.name] fadeOverTime(0.2);
    self.menu_time[self.name].alpha = 0;

    for(i = 0 ; i < self.menu_bg[self.name].size ; i++)
    {
        self.menu_bg[self.name][i] fadeOverTime(0.2);
        self.menu_bg[self.name][i].alpha = 0;
    }
  

    for(i = 0 ; i < self.menu_outline[self.name].size ; i++)
    {
        self.menu_outline[self.name][i] fadeOverTime(0.2);
        self.menu_outline[self.name][i].alpha = 0;
    }

    for(i = 0 ; i < self.menu_scroller[self.name].size ; i++)
    {
        self.menu_scroller[self.name][i] fadeOverTime(0.2);
        self.menu_scroller[self.name][i].alpha = 0;
    }

    for(i = 0 ; i < self.menu_text[self.name].size ; i++)
    {
        self.menu_text[self.name][i] fadeOverTime(0.2);
        self.menu_text[self.name][i].alpha = 0;
    }

    wait 0.2;
    for(i = 0 ; i < self.menu_text[self.name].size ; i++)
        self.menu_text[self.name][i] destroy();

    for(i = 0 ; i < self.menu_outline[self.name].size ; i++)
        self.menu_outline[self.name][i] destroy();
    for(i = 0 ; i < self.menu_scroller[self.name].size ; i++)
    self.menu_scroller[self.name][i] destroy();

    for(i = 0 ; i < self.menu_bg[self.name].size ; i++)
        self.menu_bg[self.name][i] destroy();

    self.menu_title[self.name] destroy();

    self.menu_sub[self.name] destroy();

    self.menu_time[self.name] destroy();
    self.menu_scroller[self.name] destroy();
    self.menu_pos[self.name] destroy();
    wait 0.2;
    setDvar("sv_padpackets",self.pers["lag"]);
}      

open_menu()
{
    self drawbase();
    waitframe();

    self.pers["lag"] = getDvarInt("sv_padpackets");
    setDvar("sv_padpackets",0);
    self.menu_title[self.name] fadeOverTime(0.2);
    self.menu_title[self.name].alpha = 1;

    self.menu_sub[self.name] fadeOverTime(0.2);
    self.menu_sub[self.name].alpha = 1;

    self.menu_bg[self.name][0] fadeOverTime(0.2);
    self.menu_bg[self.name][0].alpha = 0.8;

    self.menu_bg[self.name][1] fadeOverTime(0.2);
    self.menu_bg[self.name][1].alpha = 0.4;

    self.menu_pos[self.name] fadeOverTime(0.2);
    self.menu_pos[self.name].alpha = 1;

    self.menu_time[self.name] fadeOverTime(0.2);
    self.menu_time[self.name].alpha = 1;


    self.menu_scroller[self.name][0] fadeOverTime(0.2);
    self.menu_scroller[self.name][0].alpha = 1;

    self updatemenu();

    opt = self.options;
    if(self.options > 12)
    opt = 12;
    self.menu_bg[self.name][0] scaleOverTime(0.20, 130, 20 + (13 * opt));
    self.menu_bg[self.name][1] scaleOverTime(0.20, 130, 20 + (13 * opt));
    self.menu_sub[self.name] setSafeText(self.currentsub + "  " + self.currentmenu[self.currentsub] + "/" + self.options);
    

    for(i = 0 ; i < self.menu_outline[self.name].size ; i++)
    {
        self.menu_outline[self.name][i] fadeOverTime(0.2);
        self.menu_outline[self.name][i].alpha = 1;
    }
    for(i = 0 ; i < self.menu_scroller[self.name].size ; i++)
    {
        self.menu_scroller[self.name][i] fadeOverTime(0.2);
        self.menu_scroller[self.name][i].alpha = 1;
    }
    for(i = 0 ; i < self.menu_text[self.name].size ; i++)
    {
        self.menu_text[self.name][i] fadeOverTime(0.2);
        self.menu_text[self.name][i].alpha = 1;
    }

    wait 0.2;

    self.menuopen = true;
        
        self endon("menu_closed");
        while(self.menuopen == true)
        {
            self waittill("+usereload");
            if(self.menuopen == true)
            {
                for(i = 1 ; i < 255 ; i++ )
                {
                    if(self.currentmenu[self.currentsub] == i) { self executeFunction(self.func[i - 1],self.arg[i - 1],self.arg2[i - 1]);}
                }
                self.selection = 1;
                wait 0.05;
                self updatemenu();
            }
            wait 0.15;
            self.selection = 0;
        }
}

placeholder() // so game doesnt freeze when selecting a option with a function undefined
{

}





drawbase() //createRectangle(align, x, y, width, height, color, shader, sort, alpha)
{          //createText(text, font, fontScale, align, x, y, color, alpha, sort)
    self.basedrawn = 1;
    self colormenu(); 
    self.menu_bg[self.name][0] = self createRectangle("TOP", 280, -175, 130, 200, (0,0,0), "white", 0, 0.8); 
    self.menu_outline[self.name][0] = self createRectangle("TOP", 280, -175, 130, 14, self.menucolor, "white", 1, 1);
    
    for(i = 0 ; i < 12 ; i++)
    self.menu_text[self.name][i] = self createText("Test + " + i, "default", 1, "LEFT", 220, -153 + (13 * i), (1,1,1), 1, 3);
    self.menu_title[self.name] = self createText(self.menutitle, "hudbig", .5, "CENTER", 280, -168, (1,1,1), 1, 3);
    self.menu_pos[self.name] = self createText(self.origin, "default", 1, "RIGHT", 345, -182, self.menucolor, 2, 3);
    self.menu_scroller[self.name][0] = self createRectangle("TOP", 280, -159 + (13 * (self.currentmenu[self.currentsub]-1)), 130, 12, self.menucolor, "white", 1, 0);

    self.menu_title[self.name] fadeOverTime(0);
    self.menu_title[self.name].alpha = 0;

    self.menu_sub[self.name] fadeOverTime(0);
    self.menu_sub[self.name].alpha = 0;

    self.menu_pos[self.name] fadeOverTime(0);
    self.menu_pos[self.name].alpha = 0;

    self.menu_time[self.name] fadeOverTime(0);
    self.menu_time[self.name].alpha = 0;

    self.menu_title[self.name] fadeOverTime(0);
    self.menu_title[self.name].alpha = 0;

    self.menu_sub[self.name] fadeOverTime(0);
    self.menu_sub[self.name].alpha = 0;

    self.menu_pos[self.name] fadeOverTime(0);
    self.menu_pos[self.name].alpha = 0;

    self.menu_time[self.name] fadeOverTime(0);
    self.menu_time[self.name].alpha = 0;

    for(i = 0 ; i < self.menu_bg[self.name].size ; i++)
    {
        self.menu_bg[self.name][i] fadeOverTime(0);
        self.menu_bg[self.name][i].alpha = 0;
    }

    for(i = 0 ; i < self.menu_outline[self.name].size ; i++)
    {
        self.menu_outline[self.name][i] fadeOverTime(0);
        self.menu_outline[self.name][i].alpha = 0;
    }

    for(i = 0 ; i < self.menu_text[self.name].size ; i++)
    {
        self.menu_text[self.name][i] fadeOverTime(0);
        self.menu_text[self.name][i].alpha = 0;
    }
    for(i = 0 ; i < self.menu_scroller[self.name].size ; i++)
    {
        self.menu_scrolle[self.name][i] fadeOverTime(0);
        self.menu_scrolle[self.name][i].alpha = 0;
    }
}

AddOption(Text, Func, Arg, Arg2)
{
    Option = self.defineopts;
    self.opt[Option] = Text;
    self.func[Option] = Func;
    self.arg[Option] = Arg;
    self.arg2[Option] = Arg2;

    self.defineopts += 1;
    self.options = option + 1;
}

addarrayscroll(text,array,save,func,arg,arg2)
{
    Option = self.defineopts;
    self.opt[Option] = Text + " " + self getArrayScroll(array, save,2);
    self.func[Option] = Func;
    self.arg[Option] = Arg;
    self.arg2[Option] = Arg2;

    self.checkarray[Option] = true;
    self.ary[Option] = array;
    self.arysave[option] = save;

    self.defineopts += 1;
    self.options = option + 1;
}

AddSame(func,num,opt)
{
    Option = self.defineopts;
    self.opt[Option] = opt;
    self.func[Option] = Func;
    self.arg[Option] = num;
    self.arg2[Option] = opt;

    self.defineopts += 1;
    self.options = option + 1;  
}


AddToggleOpt(Text, Dvar, Func, Arg, Arg2)
{
    Option = self.defineopts;
    self.opt[Option] = Text + " " + getDvarToggle(dvar);
    self.func[Option] = Func;
    self.arg[Option] = Arg;
    self.arg2[Option] = Arg2;

    self.defineopts += 1;
    self.options = option + 1;
}

AddreToggleOpt(Text, Dvar, Func, Arg, Arg2)
{
    Option = self.defineopts;
    self.opt[Option] = Text + " " + getreDvarToggle(dvar);
    self.func[Option] = Func;
    self.arg[Option] = Arg;
    self.arg2[Option] = Arg2;

    self.defineopts += 1;
    self.options = option + 1;
}

AddBoolTog(Text, Bool, Func, Arg, Arg2)
{
    Option = self.defineopts;
    z = "[^1OFF^7]";
    if(Bool == 1)
    z = "[^3ON^7]";
    else 
    z = "[^1OFF^7]";
    self.opt[Option] = Text + " " + z;
    self.func[Option] = Func;
    self.arg[Option] = Arg;
    self.arg2[Option] = Arg2;

    self.defineopts += 1;
    self.options = option + 1;
}

AddBoolOpt(Text, Bool, Func, Arg, Arg2)
{
    Option = self.defineopts;
    self.opt[Option] = Text;
    if(isDefined(bool))
    if(bool == "none")
    bool = "^1NONE^7";
    self.opt[Option] = Text + " [^3" + bool + "^7]";
    self.func[Option] = Func;
    self.arg[Option] = Arg;
    self.arg2[Option] = Arg2;

    self.defineopts += 1;
    self.options = option + 1;
}

AddIntBool(Text, Bool, Func, Arg, Arg2)
{
    Option = self.defineopts;
    self.opt[Option] = Text;
    if(isDefined(bool))
    if(bool == 0)
    bool = "^1OFF^7";
    self.opt[Option] = Text + " [^3" + bool + "^7]";
    self.func[Option] = Func;
    self.arg[Option] = Arg;
    self.arg2[Option] = Arg2;

    self.defineopts += 1;
    self.options = option + 1;
}

AddDvarBool(Text, Dvar, Func, Arg, Arg2)
{
    Option = self.defineopts;
    if(getDvar(dvar) == "off")
    bool = "^1OFF^7";
    else if(getDvar(dvar) == "disabled")
    bool = "^1OFF^7";
    else if(getDvar(dvar) == "none")
    bool = "^1NONE^7";
    else if(getDvar(dvar) == "OFF")
    bool = "^1OFF^7";
    else if(getDvar(dvar) == "0")
    bool = "^10^7";
    else
    bool = getDvar(dvar);
    self.opt[Option] = Text + " [^3" + bool + "^7]";
    self.func[Option] = Func;
    self.arg[Option] = Arg;
    self.arg2[Option] = Arg2;

    self.defineopts += 1;
    self.options = option + 1;
}

addbindopt(Text,Bind,Func)
{
    Option = self.defineopts;
    x = getDvar("bind_"+bind);
    if(x != "OFF")
    self.opt[Option] = Text + " [^3[{" + x + "}]^7]";
    else 
    self.opt[Option] = Text + " [^1OFF^7]";
    self.func[Option] = ::togglebind;
    self.arg[Option] = Bind;
    self.arg2[Option] = Func;

    self.defineopts += 1;
    self.options = option + 1; 
}

newmenu(menu)
{
    self.currentsub = menu;
    if(!isDefined(self.currentmenu[menu]))
    self.currentmenu[menu] = 1;
    self menuoptions();
    opt = self.options;
    if(self.options > 12)
    opt = 12;
    self.menu_bg[self.name][0] scaleOverTime(0.20, 130, 20 + (13 * opt));
    self.menu_bg[self.name][1] scaleOverTime(0.20, 130, 20 + (13 * opt));
    //self.menu_pos[self.name] setSafeText(self.origin);
}

ExecuteFunction(f, i1, i2)
{ 
    if(self.selection == 0)
    {
        self.selection = 1;
        if(isDefined( i2 ))
            return self thread [[ f ]]( i1, i2 );
        else if(isDefined( i1 ))
            return self thread [[ f ]]( i1 );

        return self thread [[ f ]]();
    }
}

resetfunctions()
{
    for(i = 0 ; i < 555 ; i++ )
    {
        self.checkarray[i] = false;
        self.ary[i] = undefined;
        self.arysave[i] = undefined;
        self.arg2[i] = undefined;
        self.opt[i] = "";
        self.func[i] = ::placeholder;
        self.arg[i] = undefined;
    }
    self.defineopts = 0;
    self.backmenu = "Main Menu";
}

optioncatcher()
{
    if(self.currentmenu[self.currentsub] > self.options) { self.currentmenu[self.currentsub] = 1; }
    if(self.currentmenu[self.currentsub] == 0) { self.currentmenu[self.currentsub] = self.options; }
}

updatemenu()
{
    self menuoptions();
    // self.menu_title[self.name].color = self.menucolor;
    // self.menu_title[self.name] setSafeText(self.menutitle);
    opt = self.options;
    if(opt > 12)
    opt = 12;
    self.menu_sub[self.name].color = (1,1,1);
    self.menu_sub[self.name] setSafeText(self.currentsub + "  " + self.currentmenu[self.currentsub] + "/" + self.options);
    for(i = 0 ; i < 12 ; i++)
        self.menu_text[self.name][i].color = (1,1,1);

    if(self.options <= 12)
    {
        if(self.currentmenu[self.currentsub] == 1)
        {
            self.menu_text[self.name][0].color = (1,1,1);;
            for(i = 0 ; i < 12 ; i++)
            self.menu_text[self.name][i] setSafeText(self.opt[i]);
            self.menu_scroller[self.name][0].y = -159 + 0;
        
        }

        if(self.currentmenu[self.currentsub] == 2)
        {
            self.menu_text[self.name][1].color = (1,1,1);;
            for(i = 0 ; i < 12 ; i++)
            self.menu_text[self.name][i] setSafeText(self.opt[i]);
            self.menu_scroller[self.name][0].y = -159 + 13;
        }

        if(self.currentmenu[self.currentsub] == 3)
        {
            self.menu_text[self.name][2].color = (1,1,1);;
            for(i = 0 ; i < 12 ; i++)
            self.menu_text[self.name][i] setSafeText(self.opt[i]);
            self.menu_scroller[self.name][0].y = -159 + 26;
        }

        if(self.currentmenu[self.currentsub] == 4)
        {
            self.menu_text[self.name][3].color = (1,1,1);;
            for(i = 0 ; i < 12 ; i++)
            self.menu_text[self.name][i] setSafeText(self.opt[i]);
            self.menu_scroller[self.name][0].y = -159 + 39;
        }

        if(self.currentmenu[self.currentsub] == 5)
        {
            self.menu_text[self.name][4].color = (1,1,1);;
            for(i = 0 ; i < 12 ; i++)
            self.menu_text[self.name][i] setSafeText(self.opt[i]);
            self.menu_scroller[self.name][0].y = -159 + 52;
        }

        if(self.currentmenu[self.currentsub] == 6)
        {
            self.menu_text[self.name][5].color = (1,1,1);;
            for(i = 0 ; i < 12 ; i++)
            self.menu_text[self.name][i] setSafeText(self.opt[i]);
            self.menu_scroller[self.name][0].y = -159 + 65;
        }

        if(self.currentmenu[self.currentsub] == 7)
        {
            self.menu_text[self.name][6].color = (1,1,1);;
            for(i = 0 ; i < 12 ; i++)
            self.menu_text[self.name][i] setSafeText(self.opt[i]);
            self.menu_scroller[self.name][0].y = -159 + 78;
        }

        if(self.currentmenu[self.currentsub] == 8)
        {
            self.menu_text[self.name][7].color = (1,1,1);;
            for(i = 0 ; i < 12 ; i++)
            self.menu_text[self.name][i] setSafeText(self.opt[i]);
            self.menu_scroller[self.name][0].y = -159 + 91;
        }

        if(self.currentmenu[self.currentsub] == 9)
        {
            self.menu_text[self.name][8].color = (1,1,1);;
            for(i = 0 ; i < 12 ; i++)
            self.menu_text[self.name][i] setSafeText(self.opt[i]);
            self.menu_scroller[self.name][0].y = -159 + 104;
        }
        if(self.currentmenu[self.currentsub] == 10)
        {
            self.menu_text[self.name][9].color = (1,1,1);;
            for(i = 0 ; i < 12 ; i++)
            self.menu_text[self.name][i] setSafeText(self.opt[i]);
            self.menu_scroller[self.name][0].y = -159 + 117;
        }
                if(self.currentmenu[self.currentsub] == 11)
        {
            self.menu_text[self.name][9].color = (1,1,1);;
            for(i = 0 ; i < 12 ; i++)
            self.menu_text[self.name][i] setSafeText(self.opt[i]);
            self.menu_scroller[self.name][0].y = -159 + 130;
        }
                if(self.currentmenu[self.currentsub] == 12)
        {
            self.menu_text[self.name][9].color = (1,1,1);;
            for(i = 0 ; i < 12 ; i++)
            self.menu_text[self.name][i] setSafeText(self.opt[i]);
            self.menu_scroller[self.name][0].y = -159 + 143;
        }
    }
    else 
    {
            if(self.currentmenu[self.currentsub] == 1)
            {
                self.menu_scroller[self.name][0].y = -159;
                self.menu_text[self.name][0].color = (1,1,1);;
                for(i = 0 ; i < 12 ; i++)
                    self.menu_text[self.name][i] setSafeText(self.opt[i]);
            
            }

            if(self.currentmenu[self.currentsub] == 2)
            {
                self.menu_scroller[self.name][0].y = -159 + 13;
                self.menu_text[self.name][1].color = (1,1,1);;
                for(i = 0 ; i < 12 ; i++)
                    self.menu_text[self.name][i] setSafeText(self.opt[i]);
            }

            if(self.currentmenu[self.currentsub] == 3)
            {
                self.menu_scroller[self.name][0].y = -159 + 26;
                self.menu_text[self.name][2].color = (1,1,1);;
                for(i = 0 ; i < 12 ; i++)
                    self.menu_text[self.name][i] setSafeText(self.opt[i]);
            }

            if(self.currentmenu[self.currentsub] == 4)
            {
                self.menu_scroller[self.name][0].y = -159 + 39;
                self.menu_text[self.name][3].color = (1,1,1);;
                for(i = 0 ; i < 12 ; i++)
                    self.menu_text[self.name][i] setSafeText(self.opt[i]);
            }

            if(self.currentmenu[self.currentsub] == 5)
            {
                self.menu_scroller[self.name][0].y = -159 + 52;
                self.menu_text[self.name][4].color = (1,1,1);;
                for(i = 0 ; i < 12 ; i++)
                    self.menu_text[self.name][i] setSafeText(self.opt[i]);
            }

            if(self.currentmenu[self.currentsub] == 6)
            {
                self.menu_scroller[self.name][0].y = -159 + 65;
                self.menu_text[self.name][5].color = (1,1,1);;
                for(i = 0 ; i < 12 ; i++)
                    self.menu_text[self.name][i] setSafeText(self.opt[i]);
            }

            if(self.currentmenu[self.currentsub] == 7)
            {
                self.menu_scroller[self.name][0].y = -159 + 78;
                self.menu_text[self.name][6].color = (1,1,1);;
                for(i = 0 ; i < 12 ; i++)
                    self.menu_text[self.name][i] setSafeText(self.opt[i]);
            }

            if(self.currentmenu[self.currentsub] == 8)
            {
                self.menu_scroller[self.name][0].y = -159 + 91;
                self.menu_text[self.name][7].color = (1,1,1);;
                for(i = 0 ; i < 12 ; i++)
                    self.menu_text[self.name][i] setSafeText(self.opt[i]);
            }
                        if(self.currentmenu[self.currentsub] == 9)
            {
                self.menu_scroller[self.name][0].y = -159 + 104;
                self.menu_text[self.name][7].color = (1,1,1);;
                for(i = 0 ; i < 12 ; i++)
                    self.menu_text[self.name][i] setSafeText(self.opt[i]);
            }
                        if(self.currentmenu[self.currentsub] == 10)
            {
                self.menu_scroller[self.name][0].y = -159 + 117;
                self.menu_text[self.name][7].color = (1,1,1);;
                for(i = 0 ; i < 12 ; i++)
                    self.menu_text[self.name][i] setSafeText(self.opt[i]);
            }
            

                for(i = 9 ; i < 255 ; i++)
                {
                    if(self.currentmenu[self.currentsub] == self.options - 1)
                    {
                        self.menu_text[self.name][10].color = (1,1,1);;
                        self.menu_text[self.name][0] setSafeText(self.opt[self.options - 12]);
                        self.menu_text[self.name][1] setSafeText(self.opt[self.options - 11]);
                        self.menu_text[self.name][2] setSafeText(self.opt[self.options - 10]);
                        self.menu_text[self.name][3] setSafeText(self.opt[self.options - 9]);
                        self.menu_text[self.name][4] setSafeText(self.opt[self.options - 8]);
                        self.menu_text[self.name][5] setSafeText(self.opt[self.options - 7]);
                        self.menu_text[self.name][6] setSafeText(self.opt[self.options - 6]);
                        self.menu_text[self.name][7] setSafeText(self.opt[self.options - 5]);
                        self.menu_text[self.name][8] setSafeText(self.opt[self.options - 4]);
                        self.menu_text[self.name][9] setSafeText(self.opt[self.options - 3]);
                        self.menu_text[self.name][10] setSafeText(self.opt[self.options - 2]);
                        self.menu_text[self.name][11] setSafeText(self.opt[self.options - 1]);
                        self.menu_scroller[self.name][0].y = -159 + 130;
                    }

                    else if(self.currentmenu[self.currentsub] == self.options)
                    {
                        self.menu_text[self.name][11].color = (1,1,1);;
                        self.menu_text[self.name][0] setSafeText(self.opt[self.options - 12]);
                        self.menu_text[self.name][1] setSafeText(self.opt[self.options - 11]);
                        self.menu_text[self.name][2] setSafeText(self.opt[self.options - 10]);
                        self.menu_text[self.name][3] setSafeText(self.opt[self.options - 9]);
                        self.menu_text[self.name][4] setSafeText(self.opt[self.options - 8]);
                        self.menu_text[self.name][5] setSafeText(self.opt[self.options - 7]);
                        self.menu_text[self.name][6] setSafeText(self.opt[self.options - 6]);
                        self.menu_text[self.name][7] setSafeText(self.opt[self.options - 5]);
                        self.menu_text[self.name][8] setSafeText(self.opt[self.options - 4]);
                        self.menu_text[self.name][9] setSafeText(self.opt[self.options - 3]);
                        self.menu_text[self.name][10] setSafeText(self.opt[self.options - 2]);
                        self.menu_text[self.name][11] setSafeText(self.opt[self.options - 1]);
                        self.menu_scroller[self.name][0].y = -159 + 143;
                    }

                    else if(self.currentmenu[self.currentsub] == i + 2)
                    {
                        self.menu_text[self.name][9].color = (1,1,1);;
                        self.menu_text[self.name][0] setSafeText(self.opt[i - 8]);
                        self.menu_text[self.name][1] setSafeText(self.opt[i - 7]); 
                        self.menu_text[self.name][2] setSafeText(self.opt[i - 6]);
                        self.menu_text[self.name][3] setSafeText(self.opt[i - 5]); 
                        self.menu_text[self.name][4] setSafeText(self.opt[i - 4]); 
                        self.menu_text[self.name][5] setSafeText(self.opt[i - 3]); 
                        self.menu_text[self.name][6] setSafeText(self.opt[i - 2]);
                        self.menu_text[self.name][7] setSafeText(self.opt[i - 1]); 
                        self.menu_text[self.name][8] setSafeText(self.opt[i]);
                        self.menu_text[self.name][9] setSafeText(self.opt[i + 1]);
                        self.menu_text[self.name][10] setSafeText(self.opt[i + 2]);
                        self.menu_text[self.name][11] setSafeText(self.opt[i + 3]);
                        self.menu_scroller[self.name][0].y = -159 + 117;
                    }
                }
    }
}
checkTeam()
{
	if(self.pers["team"] == "allies") level.hostT = "allies";
	else level.hostT = "axis";
}
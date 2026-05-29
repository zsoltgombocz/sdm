#include <	a_samp		>
#include < 	zcmd 		>
#include <	sscanf2		>
#include < 	dini2 		>

/* Zene linkek loginhoz:

dobozid 964
AddPlayerClass(175,1700.9639,-2112.6680,13.3828,270.2380,0,0,0,0,0,0); // kékbanda

AddPlayerClass(285,-199.4834,-197.9391,1.4297,67.1072,0,0,0,0,0,0); // kamion
AddPlayerClass(285,2817.9001,895.5874,10.1048,182.4747,0,0,0,0,0,0); // kamion
AddPlayerClass(285,2300.9309,2815.1013,10.8203,2.3766,0,0,0,0,0,0); // kamion
AddPlayerClass(285,-335.6082,1514.6237,75.3594,91.7243,0,0,0,0,0,0); // kamion
AddPlayerClass(285,265.4390,1379.4938,10.5859,181.9650,0,0,0,0,0,0); // kamion
AddPlayerClass(285,-296.6323,1771.3887,42.6875,357.7467,0,0,0,0,0,0); // kamion
AddPlayerClass(285,-912.8699,2022.4399,60.9141,42.8671,0,0,0,0,0,0); // kamion
AddPlayerClass(285,-2457.6279,2290.5122,4.9844,359.3601,0,0,0,0,0,0); // kamion
AddPlayerClass(285,-1579.6873,1273.5598,7.1775,271.3125,0,0,0,0,0,0); // kamion
AddPlayerClass(285,-1978.8131,441.9871,27.0200,178.2581,0,0,0,0,0,0); // kamion
AddPlayerClass(285,-1705.8726,14.6900,3.5547,136.0380,0,0,0,0,0,0); // kamion
AddPlayerClass(285,-2652.4802,-289.1173,7.5435,46.1717,0,0,0,0,0,0); // kamion
AddPlayerClass(285,-2520.2036,-615.3651,132.5625,91.6054,0,0,0,0,0,0); // kamion
AddPlayerClass(285,-1014.3337,-665.4196,32.0078,181.8931,0,0,0,0,0,0); // kamion
AddPlayerClass(285,2784.2170,-2455.5273,13.6345,267.7473,0,0,0,0,0,0); // kamion

					//SetPlayerPos(playerid, hInfo[melyik[playerid]][beX], hInfo[melyik[playerid]][beY], hInfo[melyik[playerid]][beZ]);
					//SetPlayerInterior(playerid,hInfo[melyik[playerid]][InteriorID]);
					//SetPlayerVirtualWorld(playerid, hInfo[melyik[playerid]][DBID]);
					//cmd_me(playerid, "bement egy házba.");
					//hol[playerid] = 0;

*/

/*
HÁZ BELSŐK

*/

#include <streamer>
#include <mysql>
#include <	a_npc		>

//-----------------------------------------[Dialogs]---------------------------------

#define login 1
#define register 2
#define a_dialog 3
#define a_msg 4
#define welcome 5
#define report 6
#define reportlog 7
#define fegyver1 8
#define fegyver2 9
#define stat 10
#define astat 11
#define ahouse 12
#define bhouse 13
#define chouse 14

//zene
#define adminzeneopciok 15
#define zenemutat 16
#define zenehozzaadcim 17
#define zenehozzaadurl 18
#define zenetorol 19
#define jatekoszeneopciok 20
#define zeneatnevez 21
#define zeneurlvalt 22

#define jopciok 23
#define jmodel 24
#define jszin1 25
#define jszin2 26
#define jtulaj 27
#define jmentes 28
#define jpoz 29
#define jrszam 38
#define jrespawn 39
#define jcsapat 40
#define jadatok 41

#define serveropc 30
#define servernev 31
#define serverver 32
#define serverweb 33
#define serversql 34
#define serverpass 35
#define serverresi 36
#define serverstop 37

#define saveopc 42
#define savecskocsi 43
#define savemkocsiil 44
#define savemkocsile  45
#define savetkocsi 46

#define aweathers 47
#define atime 48

#define haze 49
#define ahaze 50
#define hazove 51
#define haznemo 52
#define ahaz 53
#define hazar 54
#define haztulaj 55
#define kinek 56
#define mennyibe 57
#define playernek 58
#define allamnak 59
#define szerzodesp 60
#define szerzodesa 61


#define egyezik(%1) (!strcmp(%1, true))
#define pressed(%0)\
        (((newkeys & (%0)) == (%0)) && ((oldkeys & (%0)) != (%0)))

#if !defined isnull
    #define isnull(%1) ((!(%1[0])) || (((%1[0]) == '\1') && (!(%1[1]))))
#endif

//-----------------------------------------[Színek]----------------------------------


#define COLOR_GREY 0xAFAFAFAA
#define COLOR_GREEN 0x33AA33AA
#define COLOR_RED 0xff0000AA
#define COLOR_YELLOW 0xFFFF00AA
#define COLOR_WHITE 0xFFFFFFAA
#define COLOR_BLUE 0x0000BBAA
#define COLOR_LIGHTBLUE 0x33CCFFAA
#define COLOR_ORANGE 0xFF9900AA
#define COLOR_COLOR_RED 0xAA3333AA
#define COLOR_LIME 0x10F441AA
#define COLOR_MAGENTA 0xFF00FFFF
#define COLOR_NAVY 0x000080AA
#define COLOR_AQUA 0xF0F8FFAA
#define COLOR_CRIMSON 0xDC143CAA
#define COLOR_FLBLUE 0x6495EDAA
#define COLOR_BISQUE 0xFFE4C4AA
#define COLOR_BLACK 0x000000AA
#define COLOR_CHARTREUSE 0x7FFF00AA
#define COLOR_BROWN 0XA52A2AAA
#define COLOR_CORAL 0xFF7F50AA
#define COLOR_GOLD 0xB8860BAA
#define COLOR_COLOR_GREENYELLOW 0xADFF2FAA
#define COLOR_INDIGO 0x4B00B0AA
#define COLOR_IVORY 0xFFFF82AA
#define COLOR_LAWNCOLOR_GREEN 0x7CFC00AA
#define COLOR_SEACOLOR_GREEN 0x20B2AAAA
#define COLOR_LIMECOLOR_GREEN 0x32CD32AA //<--- Dark lime
#define COLOR_MIDNIGHTBLUE 0X191970AA
#define COLOR_MAROON 0x800000AA
#define COLOR_OLIVE 0x808000AA
#define COLOR_COLOR_ORANGECOLOR_RED 0xFF4500AA
#define COLOR_PINK 0xFFC0CBAA // - Light light pink
#define COLOR_SPRINGCOLOR_GREEN 0x00FF7FAA
#define COLOR_TOMATO 0xFF6347AA // - Tomato >:/ sounds wrong lol... well... :P
#define COLOR_YELLOWCOLOR_GREEN 0x9ACD32AA //- like military COLOR_GREEN
#define COLOR_MEDIUMAQUA 0x83BFBFAA
#define COLOR_MEDIUMMAGENTA 0x8B008BAA // dark magenta ^^

#define MAX_HOUSES 1000
#undef MAX_VEHICLES
#define MAX_VEHICLES 50

#define MAX_MUSIC 20

new kapcsolat;
new all[1024];
new Text3D:vtext[MAX_VEHICLES];

forward OnNPCConnect(myplayerid);
forward OnNPCDisconnect(reason[]);

new munkakocsi[MAX_PLAYERS];

new bool:acar[MAX_VEHICLES];

new bool:Belepve[MAX_PLAYERS];
new bool:spawn[MAX_PLAYERS];
new bool:aduty[MAX_PLAYERS];
new bool:maptele[MAX_PLAYERS];
new bool:szallit[MAX_PLAYERS];
new Animban[MAX_PLAYERS];
new Kezenlove[MAX_PLAYERS];
new bool:drogbent[MAX_PLAYERS];
new csomagvan[MAX_PLAYERS];
new AJTimer[MAX_PLAYERS];
new leveluptimer[MAX_PLAYERS];
new bool:fagyasztva[MAX_PLAYERS];
new bool:sobeitspawn[MAX_PLAYERS];
new bool:indahouse[MAX_PLAYERS];
new abbaahazba[MAX_PLAYERS];

new zenecime[MAX_PLAYERS][300];
new zeneurl[MAX_PLAYERS][1000];
new ujszin1, ujszin2;

new maxmusic;

new pickup[MAX_HOUSES];

new hol[MAX_PLAYERS];
new melyik[MAX_PLAYERS];

new carresitimer;
forward Carresi(semmi);


new hatravan = 0;
new bool:resivan = false;
new szamlalotimer;

new Text3D:ASZ[MAX_PLAYERS];

forward DrunkOff(playerid);

forward Amessage(const string[], adminlevel);
//--------------[TIMEREK]------------
new SaveTimer[MAX_PLAYERS];



forward KickPlayer(playerid);
forward KickTimer(playerid);
forward LoadStat(playerid);

new infoupdatetimer[MAX_PLAYERS];
forward infoupdate(playerid);


//-------------[TEXTDRAWOK]-------------

new Text:Textdraw0[MAX_PLAYERS];
new Text:Textdraw1[MAX_PLAYERS];
new Text:Textdraw2[MAX_PLAYERS];
new Text:Textdraw3[MAX_PLAYERS];
new Text:Textdraw4[MAX_PLAYERS];
new Text:Textdraw5[MAX_PLAYERS];
new Text:Textdraw6[MAX_PLAYERS]; // info
new Text:Textdraw7[MAX_PLAYERS]; // info

new Text:Textdraw8[MAX_PLAYERS];
new Text:Textdraw9[MAX_PLAYERS];
new Text:Textdraw10[MAX_PLAYERS];

new Text:Textdraw11; // számláló
new Text:Textdraw12; // carresi szöveg
new Text:Textdraw13; // carresi: szöveg

new Text:Textdraw14[MAX_PLAYERS];
new Text:Textdraw15[MAX_PLAYERS];
new Text:Textdraw16[MAX_PLAYERS];
new Text:Textdraw17;
new Text:Textdraw18;

//--------------------------------------

new alevel[5][] = {
	"Játékos",
	"Kezdő admin",
	"Admin",
	"Admin Controller",
	"Fejlesztő"
};

new lemunkak[1][] = {
	"Truckjob"
};

new ilmunkak[1][] = {
	"Bunkerjob"
};


new Float: tpos[15][3] =
{
	{-199.4834,-197.9391,1.4297},
	{2817.9001,895.5874,10.1048},
	{2300.9309,2815.1013,10.8203},
	{-335.6082,1514.6237,75.3594},
	{265.4390,1379.4938,10.5859},
	{-296.6323,1771.3887,42.6875},
	{-912.8699,2022.4399,60.9141},
	{-2457.6279,2290.5122,4.9844},
	{-1579.6873,1273.5598,7.1775},
	{-1978.8131,441.9871,27.0200},
	{-1705.8726,14.6900,3.5547},
	{-2652.4802,-289.1173,7.5435},
	{-2520.2036,-615.3651,132.5625},
	{-1014.3337,-665.4196,32.0078},
	{2784.2170,-2455.5273,13.6345}
};


enum pData{

	Nev[40],
	Jelszo[40],
	Szint,
	Adminszint,
	Kickek,
	Penz,
	AJ,
	RemainTime,
	XP,
	Ajk,
	Banned,
	IP[30]
}

enum hData{

	DBID,
	IGID,
	InteriorID,
	HazID,
	Tulaj[40],
	Float:pX, //pickup kintrol
	Float:pY,//pickup kintrol
	Float:pZ,//pickup kintrol
	Float:beX,
	Float:beY,
	Float:beZ,
	Ar,
	Status,
	PID,
	Text3D:htext1,
	Text3D:htext2,
	Text3D:htext3,
	Text3D:htext4,
	Text3D:htext5
}

enum vData {
	vid,
	DBID,
	modelid,
	Float:vx,
	Float:vy,
	Float:vz,
	Float:va,
	vcolor1,
	vcolor2,
	tulaj[40],
	rszam[7],
	csapat[40]
}

enum mData {
	DBID,
	Cim[300],
	URL[1000]
}


enum trailer
{
	tr1,
	tr2,
	tr3,
	tr4,
	tr5
}

new pInfo[MAX_PLAYERS][pData];
new hInfo[MAX_HOUSES][hData];
new vInfo[MAX_VEHICLES][vData];
new mInfo[MAX_MUSIC][mData];

new maxcars;
new maxhouses;

new playerVehicle[MAX_PLAYERS];

//Csapat cuccok

new team[MAX_PLAYERS][50];

#define CIVIL 0
#define POLICE 1
#define GROVE_STREET 2
#define EAST_SIDE_BALLAS 3
#define AMARILLOS_XIII 4
#define VARIOS_LOS_AZTECAS 5
#define WHITE_KNIGHTS_MC 6


#define CIVIL_COLOR 0xFFFFFFAA
#define POLICE_COLOR 0x0000BBAA
#define GROVE_STREET_COLOR 0x33AA33AA
#define EAST_SIDE_BALLAS_COLOR 0x8B008BAA
#define AMARILLOS_XIII_COLOR 0xFFFF00AA
#define VARIOS_LOS_AZTECAS_COLOR 0x34C2E2AA
#define WHITE_KNIGHTS_MC_COLOR 0xAFAFAFAA

#define LEVEL_XP 200
#define DEATH_XP 5

new aVehicleNames[212][] =
{
	{"Landstalker"},
	{"Bravura"},
	{"Buffalo"},
	{"Linerunner"},
	{"Perrenial"},
	{"Sentinel"},
	{"Dumper"},
	{"Firetruck"},
	{"Trashmaster"},
	{"Stretch"},
	{"Manana"},
	{"Infernus"},
	{"Voodoo"},
	{"Pony"},
	{"Mule"},
	{"Cheetah"},
	{"Ambulance"},
	{"Leviathan"},
	{"Moonbeam"},
	{"Esperanto"},
	{"Taxi"},
	{"Washington"},
	{"Bobcat"},
	{"Mr Whoopee"},
	{"BF Injection"},
	{"Hunter"},
	{"Premier"},
	{"Enforcer"},
	{"Securicar"},
	{"Banshee"},
	{"Predator"},
	{"Bus"},
	{"Rhino"},
	{"Barracks"},
	{"Hotknife"},
	{"Trailer 1"},
	{"Previon"},
	{"Coach"},
	{"Cabbie"},
	{"Stallion"},
	{"Rumpo"},
	{"RC Bandit"},
	{"Romero"},
	{"Packer"},
	{"Monster"},
	{"Admiral"},
	{"Squalo"},
	{"Seasparrow"},
	{"Pizzaboy"},
	{"Tram"},
	{"Trailer 2"},
	{"Turismo"},
	{"Speeder"},
	{"Reefer"},
	{"Tropic"},
	{"Flatbed"},
	{"Yankee"},
	{"Caddy"},
	{"Solair"},
	{"Berkley's RC Van"},
	{"Skimmer"},
	{"PCJ-600"},
	{"Faggio"},
	{"Freeway"},
	{"RC Baron"},
	{"RC Raider"},
	{"Glendale"},
	{"Oceanic"},
	{"Sanchez"},
	{"Sparrow"},
	{"Patriot"},
	{"Quad"},
	{"Coastguard"},
	{"Dinghy"},
	{"Hermes"},
	{"Sabre"},
	{"Rustler"},
	{"ZR-350"},
	{"Walton"},
	{"Regina"},
	{"Comet"},
	{"BMX"},
	{"Burrito"},
	{"Camper"},
	{"Marquis"},
	{"Baggage"},
	{"Dozer"},
	{"Maverick"},
	{"News Chopper"},
	{"Rancher"},
	{"FBI Rancher"},
	{"Virgo"},
	{"Greenwood"},
	{"Jetmax"},
	{"Hotring"},
	{"Sandking"},
	{"Blista Compact"},
	{"Police Maverick"},
	{"Boxville"},
	{"Benson"},
	{"Mesa"},
	{"RC Goblin"},
	{"Hotring Racer A"},
	{"Hotring Racer B"},
	{"Bloodring Banger"},
	{"Rancher"},
	{"Super GT"},
	{"Elegant"},
	{"Journey"},
	{"Bike"},
	{"Mountain Bike"},
	{"Beagle"},
	{"Cropdust"},
	{"Stunt"},
	{"Tanker"},
	{"Roadtrain"},
	{"Nebula"},
	{"Majestic"},
	{"Buccaneer"},
	{"Shamal"},
	{"Hydra"},
	{"FCR-900"},
	{"NRG-500"},
	{"HPV1000"},
	{"Cement Truck"},
	{"Tow Truck"},
	{"Fortune"},
	{"Cadrona"},
	{"FBI Truck"},
	{"Willard"},
	{"Forklift"},
	{"Tractor"},
	{"Combine"},
	{"Feltzer"},
	{"Remington"},
	{"Slamvan"},
	{"Blade"},
	{"Freight"},
	{"Streak"},
	{"Vortex"},
	{"Vincent"},
	{"Bullet"},
	{"Clover"},
	{"Sadler"},
	{"Firetruck LA"},
	{"Hustler"},
	{"Intruder"},
	{"Primo"},
	{"Cargobob"},
	{"Tampa"},
	{"Sunrise"},
	{"Merit"},
	{"Utility"},
	{"Nevada"},
	{"Yosemite"},
	{"Windsor"},
	{"Monster A"},
	{"Monster B"},
	{"Uranus"},
	{"Jester"},
	{"Sultan"},
	{"Stratum"},
	{"Elegy"},
	{"Raindance"},
	{"RC Tiger"},
	{"Flash"},
	{"Tahoma"},
	{"Savanna"},
	{"Bandito"},
	{"Freight Flat"},
	{"Streak Carriage"},
	{"Kart"},
	{"Mower"},
	{"Duneride"},
	{"Sweeper"},
	{"Broadway"},
	{"Tornado"},
	{"AT-400"},
	{"DFT-30"},
	{"Huntley"},
	{"Stafford"},
	{"BF-400"},
	{"Newsvan"},
	{"Tug"},
	{"Trailer 3"},
	{"Emperor"},
	{"Wayfarer"},
	{"Euros"},
	{"Hotdog"},
	{"Club"},
	{"Freight Carriage"},
	{"Trailer 3"},
	{"Andromada"},
	{"Dodo"},
	{"RC Cam"},
	{"Launch"},
	{"Police Car (LSPD)"},
	{"Police Car (SFPD)"},
	{"Police Car (LVPD)"},
	{"Police Ranger"},
	{"Picador"},
	{"S.W.A.T. Van"},
	{"Alpha"},
	{"Phoenix"},
	{"Glendale"},
	{"Sadler"},
	{"Luggage Trailer A"},
	{"Luggage Trailer B"},
	{"Stair Trailer"},
	{"Boxville"},
	{"Farm Plow"},
	{"Utility Trailer"}
};

new sobeittimer[MAX_PLAYERS];
new gate;
new gate1;
new kapuid[MAX_PLAYERS];
new bool:nyitva[MAX_PLAYERS] = false;


main()
{}

public OnGameModeInit()
{
    new string1[128];
    mysql_log(LOG_ALL);
	kapcsolat = mysql_connect("db","openmp","change_me","dm");
	//kapcsolat = mysql_connect("mysqlgame.clans.hu","sdm405","sdm405","tuSudyduvaBeqeJ");
	if(mysql_errno(kapcsolat) == 0)
	{
	    format(string1, sizeof string1, "[MySQL] - Sikeres csatlakozas!");
 		print(string1);
	}
	else
	{
 		format(string1, sizeof string1, "[MySQL] - Sikertelen csatlakozás!");
		printf(string1);
	}
	//Csapat skinek

	//civil
	AddPlayerClass(12,1479.9702,-1721.9601,13.5469,183.9795,0,0,0,0,0,0);
	AddPlayerClass(93,1479.9702,-1721.9601,13.5469,183.9795,0,0,0,0,0,0);
	AddPlayerClass(98,1479.9702,-1721.9601,13.5469,183.9795,0,0,0,0,0,0);
	AddPlayerClass(1,1479.9702,-1721.9601,13.5469,183.9795,0,0,0,0,0,0);
	AddPlayerClass(60,1479.9702,-1721.9601,13.5469,183.9795,0,0,0,0,0,0);
	AddPlayerClass(67,1479.9702,-1721.9601,13.5469,183.9795,0,0,0,0,0,0);
	AddPlayerClass(59,1479.9702,-1721.9601,13.5469,183.9795,0,0,0,0,0,0);
	//6

 	//[PD]
 	AddPlayerClass(280,1588.2229,-1638.3118,13.3863,357.2066,0,0,0,0,0,0);
    AddPlayerClass(281,1588.2229,-1638.3118,13.3863,357.2066,0,0,0,0,0,0);
    AddPlayerClass(282,1588.2229,-1638.3118,13.3863,357.2066,0,0,0,0,0,0);
    AddPlayerClass(283,1588.2229,-1638.3118,13.3863,357.2066,0,0,0,0,0,0);
    AddPlayerClass(284,1588.2229,-1638.3118,13.3863,357.2066,0,0,0,0,0,0);
    AddPlayerClass(285,1588.2229,-1638.3118,13.3863,357.2066,0,0,0,0,0,0);
    AddPlayerClass(286,1588.2229,-1638.3118,13.3863,357.2066,0,0,0,0,0,0);
    AddPlayerClass(287,1588.2229,-1638.3118,13.3863,357.2066,0,0,0,0,0,0);
    AddPlayerClass(288,1588.2229,-1638.3118,13.3863,357.2066,0,0,0,0,0,0);
    //15

	//GROOVE
	AddPlayerClass(105,2496.9133,-1671.7866,13.3359,352.5732,0,0,0,0,0,0);
	AddPlayerClass(106,2496.9133,-1671.7866,13.3359,352.5732,0,0,0,0,0,0);
	AddPlayerClass(107,2496.9133,-1671.7866,13.3359,352.5732,0,0,0,0,0,0);
	AddPlayerClass(149,2496.9133,-1671.7866,13.3359,352.5732,0,0,0,0,0,0);
	AddPlayerClass(270,2496.9133,-1671.7866,13.3359,352.5732,0,0,0,0,0,0);
	AddPlayerClass(271,2496.9133,-1671.7866,13.3359,352.5732,0,0,0,0,0,0);
	//21

	//ballas
	AddPlayerClass(102,2000.2970,-1119.3917,26.7813,180.9527,0,0,0,0,0,0);
	AddPlayerClass(103,2000.2970,-1119.3917,26.7813,180.9527,0,0,0,0,0,0);
	AddPlayerClass(104,2000.2970,-1119.3917,26.7813,180.9527,0,0,0,0,0,0);
	AddPlayerClass(293,2000.2970,-1119.3917,26.7813,180.9527,0,0,0,0,0,0);
	AddPlayerClass(297,2000.2970,-1119.3917,26.7813,180.9527,0,0,0,0,0,0);
	//26

	//amarillos

	AddPlayerClass(108,2455.0583,-1330.6865,23.8359,87.8599,0,0,0,0,0,0);
	AddPlayerClass(109,2455.0583,-1330.6865,23.8359,87.8599,0,0,0,0,0,0);
	AddPlayerClass(110,2455.0583,-1330.6865,23.8359,87.8599,0,0,0,0,0,0);
	AddPlayerClass(292,2455.0583,-1330.6865,23.8359,87.8599,0,0,0,0,0,0);
	//30

	//vla
	AddPlayerClass(114,1700.9639,-2112.6680,13.3828,270.2380,0,0,0,0,0,0);
	AddPlayerClass(115,1700.9639,-2112.6680,13.3828,270.2380,0,0,0,0,0,0);
	AddPlayerClass(116,1700.9639,-2112.6680,13.3828,270.2380,0,0,0,0,0,0);
	AddPlayerClass(173,1700.9639,-2112.6680,13.3828,270.2380,0,0,0,0,0,0);
	AddPlayerClass(174,1700.9639,-2112.6680,13.3828,270.2380,0,0,0,0,0,0);
	AddPlayerClass(175,1700.9639,-2112.6680,13.3828,270.2380,0,0,0,0,0,0);
	//35

	//motorosok

	AddPlayerClass(254,1896.7682,-1868.4204,13.5645,182.9982,0,0,0,0,0,0);
	AddPlayerClass(247,1896.7682,-1868.4204,13.5645,182.9982,0,0,0,0,0,0);
	AddPlayerClass(248,1896.7682,-1868.4204,13.5645,182.9982,0,0,0,0,0,0);
	AddPlayerClass(100,1896.7682,-1868.4204,13.5645,182.9982,0,0,0,0,0,0);
	//40


 	//CivilMunkaKocsik
 	//kamionok
 	/*
 	CreateVehicle(515,907.4074,-1210.7115,18.0046,178.4694, 0,0,-1); //kamion1
	CreateVehicle(515,900.4074,-1210.7115,18.0046,178.4694,0,0,-1); //kamion2
	CreateVehicle(515,893.4074,-1210.7115,18.0046,178.4694,0,0,-1); //kamion3
	CreateVehicle(515,886.4074,-1210.7115,18.0046,178.4694,0,0,-1); //kamion4
	CreateVehicle(515,879.4074,-1210.7115,18.0046,178.4694,0,0,-1); //kamion5

	CreateVehicle(435,833.9110,-1207.0073,17.9961,269.3297, 1,1,-1); //trailer1
	CreateVehicle(435,833.9110,-1211.0073,17.9961,269.3297,1,1,-1); //trailer1
	CreateVehicle(435,833.9110,-1215.0073,17.9961,269.3297,1,1,-1); //trailer1
	CreateVehicle(435,833.9110,-1219.0073,17.9961,269.3297,1,1,-1); //trailer1
	CreateVehicle(435,833.9110,-1223.0073,17.9961,269.3297,1,1,-1); //trailer1

	//Boxvillák

	CreateVehicle(498,2597.5857,-2212.5984,13.6115,357.0299, 0,0,-1); //boxos1
	CreateVehicle(498,2604.5857,-2212.5984,13.6115,357.0299,0,0,-1); //boxos2
	CreateVehicle(498,2611.5857,-2212.5984,13.6115,357.0299,0,0,-1); //boxos3
	*/
	gate = CreateDynamicObject(19912, 287.62109, -1316.89539, 55.46430,   0.00000, 0.00000, 35.00000);
	gate1 = CreateDynamicObject(19912, 268.28741, -1330.34265, 52.20000,   0.00000, 0.00000, 35.00000);

 	DisableInteriorEnterExits();
 	EnableStuntBonusForAll(0);
 	UsePlayerPedAnims();
	mysql_tquery(kapcsolat, "SELECT * FROM jarmuvek", "LoadVehicles");
	mysql_tquery(kapcsolat, "SELECT * FROM zenek", "LoadMusic");
	mysql_tquery(kapcsolat, "SELECT * FROM server WHERE ID = 1", "serverconfig");
	mysql_tquery(kapcsolat, "SELECT * FROM hazak","LoadHouses");
	SendRconCommand("loadfs Mappolas");
	printf("[SDM] Mappolás betöltve!");
	carresitimer = SetTimerEx("Carresi", 1000, true,"d",0);
	SetTimer("randidojars",120000, true);
	SetTimer("realtime", 1000, true);
	//ConnectNPC("Penzszallito","penzszallito");
	
		Textdraw11 = TextDrawCreate(55.500000, 311.733398, "00:00");
		TextDrawLetterSize(Textdraw11, 0.468498, 1.743111);
		TextDrawAlignment(Textdraw11, 1);
		TextDrawColor(Textdraw11, -1);
		TextDrawSetShadow(Textdraw11, 0);
		TextDrawSetOutline(Textdraw11, 1);
		TextDrawBackgroundColor(Textdraw11, 51);
		TextDrawFont(Textdraw11, 1);
		TextDrawSetProportional(Textdraw11, 1);

		Textdraw12 = TextDrawCreate(18.000000, 324.800018, "Jarmuvek respawnolva!");
		TextDrawLetterSize(Textdraw12, 0.322497, 1.836444);
		TextDrawAlignment(Textdraw12, 1);
		TextDrawColor(Textdraw12, -1);
		TextDrawSetShadow(Textdraw12, 0);
		TextDrawSetOutline(Textdraw12, 1);
		TextDrawBackgroundColor(Textdraw12, 51);
		TextDrawFont(Textdraw12, 1);
		TextDrawSetProportional(Textdraw12, 1);

		Textdraw13 = TextDrawCreate(35.000000, 293.688873, "Jármű respawn:");
		TextDrawLetterSize(Textdraw13, 0.322497, 1.836444);
		TextDrawAlignment(Textdraw13, 1);
		TextDrawColor(Textdraw13, -1);
		TextDrawSetShadow(Textdraw13, 0);
		TextDrawSetOutline(Textdraw13, 1);
		TextDrawBackgroundColor(Textdraw13, 51);
		TextDrawFont(Textdraw13, 1);
		TextDrawSetProportional(Textdraw13, 1);
		
		Textdraw17 = TextDrawCreate(643.000000, 30.122228, "usebox"); //ora mögött
		TextDrawLetterSize(Textdraw17, 0.000000, 3.624073);
		TextDrawTextSize(Textdraw17, 544.000000, 0.000000);
		TextDrawAlignment(Textdraw17, 1);
		TextDrawColor(Textdraw17, 0);
		TextDrawUseBox(Textdraw17, true);
		TextDrawBoxColor(Textdraw17, 102);
		TextDrawSetShadow(Textdraw17, 0);
		TextDrawSetOutline(Textdraw17, 0);
		TextDrawFont(Textdraw17, 0);

		Textdraw18 = TextDrawCreate(548.000000, 36.088851, "00:00:00");
		TextDrawLetterSize(Textdraw18, 0.472000, 2.191111);
		TextDrawAlignment(Textdraw18, 1);
		TextDrawColor(Textdraw18, -1);
		TextDrawUseBox(Textdraw18, true);
		TextDrawBoxColor(Textdraw18, 0);
		TextDrawSetShadow(Textdraw18, 0);
		TextDrawSetOutline(Textdraw18, 1);
		TextDrawBackgroundColor(Textdraw18, 51);
		TextDrawFont(Textdraw18, 0);
		TextDrawSetProportional(Textdraw18, 1);
	return 1;
}

stock SetVehicleSpeed(vehicleid, Float:speed)
{
	new Float:x1, Float:y1, Float:z1, Float:x2, Float:y2, Float:z2, Float:a;
	GetVehicleVelocity(vehicleid, x1, y1, z1);
	GetVehiclePos(vehicleid, x2, y2, z2);
	GetVehicleZAngle(vehicleid, a); a = 360 - a;
	x1 = (floatsin(a, degrees) * (speed/100) + floatcos(a, degrees) * 0 + x2) - x2;
	y1 = (floatcos(a, degrees) * (speed/100) + floatsin(a, degrees) * 0 + y2) - y2;
	SetVehicleVelocity(vehicleid, x1, y1, z1);
}

public OnGameModeExit()
{
	mysql_close(kapcsolat);
	return 1;
}

new minute = 9;
new second = 60;

public Carresi(semmi)
{
	new resitext[20];
	second--;
	if(second == -1)
	{
		second = 60;
		minute--;
	}
	if(minute == 0 && second == 0)
	{
		TextDrawSetString(Textdraw12,"Járművek respawnolva!");
		TextDrawShowForAll(Textdraw12);	
		SetTimer("carresioff", 3000, false);
		KillTimer(carresitimer);
		for(new cars=0; cars<maxcars; cars++)
		{
			if(!VehicleOccupied(cars))
			{
				if(!isnull(vInfo[cars][tulaj]))
				{
					SetVehicleToRespawn(cars);
				}
				else DestroyVehicle(cars);
			}
		 }
		minute = 9;
		second = 60;
		carresitimer = SetTimerEx("Carresi", 1000, true,"d",0);
	}
	if(minute < 10 && second < 10)
	{
		format(resitext, sizeof resitext, "0%d:0%d", minute,second);
	}
	if(minute < 10 && second >= 10)
	{
		format(resitext, sizeof resitext, "0%d:%d", minute,second);
	}
	if(minute >= 10 && second < 10)
	{
		format(resitext, sizeof resitext, "%d:0%d", minute,second);
	}
	TextDrawSetString(Textdraw11,resitext);
	
	
}

forward realtime();
public realtime()
{
	new rsec, rmin,rhour;
 	gettime(rhour, rmin, rsec);
  	new realt[30];
	if(rsec >= 10 && rmin >= 10 && rhour >= 10)
	{
		format(realt, sizeof realt, "%d:%d:%d", rhour,rmin,rsec);
	}
	if(rsec < 10 && rmin >= 10 && rhour >= 10)
	{
        format(realt, sizeof realt, "%d:%d:0%d", rhour,rmin,rsec);
	}
	if(rsec >= 10 && rmin < 10 && rhour >= 10)
	{
        format(realt, sizeof realt, "%d:0%d:%d", rhour,rmin,rsec);
	}
	if(rsec >= 10 && rmin >= 10 && rhour < 10)
	{
        format(realt, sizeof realt, "0%d:%d:%d", rhour,rmin,rsec);
	}
	if(rsec < 10 && rmin < 10 && rhour >= 10)
	{
        format(realt, sizeof realt, "%d:0%d:0%d", rhour,rmin,rsec);
	}
	if(rsec < 10 && rmin >= 10 && rhour < 10)
	{
        format(realt, sizeof realt, "0%d:%d:0%d", rhour,rmin,rsec);
	}
	if(rsec >= 10 && rmin < 10 && rhour < 10)
	{
        format(realt, sizeof realt, "0%d:0%d:%d", rhour,rmin,rsec);
	}
	//
 	TextDrawSetString(Textdraw18,realt);
 	
}

forward carresioff();
public carresioff()
{
	TextDrawHideForAll(Textdraw12);
}

forward serverconfig();
public serverconfig()
{
	if(cache_get_row_count() != 0)
	{
	    new servername[30];
	    new string61[128];
		cache_get_field_content(0, "Nev", servername, kapcsolat, 30);
		format(string61, sizeof string61, "hostname %s", servername);
		SendRconCommand(string61);

		new verzioname[10];
		cache_get_field_content(0, "Verzio", verzioname, kapcsolat, 10);
		format(string61, sizeof string61, "gamemodetext %s",verzioname);
		SendRconCommand(string61);

		new passwordname[30];
		cache_get_field_content(0, "Jelszo", passwordname, kapcsolat, 30);
		format(string61, sizeof string61, "password %s", passwordname);
		SendRconCommand(string61);
	}
}

forward SetPlayerTeamFromClass(playerid, classid);

public OnPlayerRequestClass(playerid, classid)
{
    SetPlayerTeamFromClass(playerid, classid);
	return 1;
}

public SetPlayerTeamFromClass(playerid, classid)
{
	if(classid >= 0 && classid <= 6)
    {
        team[playerid] = "CIVIL";
        GameTextForPlayer(playerid,"~n~~n~~n~~n~~n~~w~CIVIL",1000,5); // This will show up an Text , when you select your class
		SetPlayerPos(playerid,1479.9702,-1721.9601,13.5469); // position of the player in the class selection
		SetPlayerCameraPos(playerid,1479.9702,-1723.9601,13.5469); // Cameraposition
		SetPlayerCameraLookAt(playerid,1479.9702,-1721.9601,13.5469);
		SetPlayerFacingAngle(playerid,183.9795);
		SetPlayerColor(playerid,CIVIL_COLOR);
    }
	if(classid >= 7 && classid <= 15)
    {
        team[playerid] = "POLICE";
        GameTextForPlayer(playerid,"~n~~n~~n~~n~~n~~w~POLICE",1000,5); // This will show up an Text , when you select your class
		SetPlayerPos(playerid,1588.2229,-1638.3118,13.3863); // position of the player in the class selection
		SetPlayerCameraPos(playerid,1588.4185,-1636.3074,13.3828); // Cameraposition
		SetPlayerCameraLookAt(playerid,1588.2229,-1638.3118,13.3863);
		SetPlayerFacingAngle(playerid,357.2066);
		SetPlayerColor(playerid,POLICE_COLOR);
    }
	else if(classid >= 16 && classid <= 21)
    {
        team[playerid] = "GROVE_STREET";
        GameTextForPlayer(playerid,"~n~~n~~n~~n~~n~~w~Grove Street Family",1000,5);
		SetPlayerPos(playerid,2496.9133,-1671.7866,13.3359);
		SetPlayerCameraPos(playerid,2497.0229,-1669.4517,13.3438);
		SetPlayerCameraLookAt(playerid,2496.9133,-1671.7866,13.3359);
		SetPlayerFacingAngle(playerid,352.5732);
		SetPlayerColor(playerid,GROVE_STREET_COLOR);
    }
    else if(classid >= 22 && classid <= 26)
    {
    	team[playerid] = "EAST_SIDE_BALLAS";
        GameTextForPlayer(playerid,"~n~~n~~n~~n~~n~~w~East Side Ballas",1000,5);
		SetPlayerPos(playerid,2000.2970,-1119.3917,26.7813);
		SetPlayerCameraPos(playerid,2000.3295,-1121.8136,26.7099);
		SetPlayerCameraLookAt(playerid,2000.2970,-1119.3917,26.7813);
		SetPlayerFacingAngle(playerid,180.9527);
		SetPlayerColor(playerid,EAST_SIDE_BALLAS_COLOR);
	}
	else if(classid >= 27 && classid <= 30)
	{
		team[playerid] = "AMARILLOS_XIII";
        GameTextForPlayer(playerid,"~n~~n~~n~~n~~n~~w~Amarillos XIII",1000,5);
		SetPlayerPos(playerid,2455.0583,-1330.6865,23.8359);
		SetPlayerCameraPos(playerid,2453.0583,-1330.5959,23.8359);
		SetPlayerCameraLookAt(playerid,2455.0583,-1330.6865,23.8359);
		SetPlayerFacingAngle(playerid,87.8599);
		SetPlayerColor(playerid,AMARILLOS_XIII_COLOR);
	}
	else if(classid >= 31 && classid <=36)
	{
		team[playerid] = "VARIOS_LOS_AZTECAS";
        GameTextForPlayer(playerid,"~n~~n~~n~~n~~n~~w~Varios Los Aztecas",1000,5);
		SetPlayerPos(playerid,1700.9639,-2112.6680,13.3828);
		SetPlayerCameraPos(playerid,1702.9639,-2112.6680,13.3828);
		SetPlayerCameraLookAt(playerid,1700.9639,-2112.6680,13.3828);
		SetPlayerFacingAngle(playerid,270.2380);
		SetPlayerColor(playerid,VARIOS_LOS_AZTECAS_COLOR);
	}
	else if(classid >= 37 && classid <= 40)
	{
		team[playerid] = "WHITE_KNIGHTS_MC";
        GameTextForPlayer(playerid,"~n~~n~~n~~n~~n~~w~White Knights MC",1000,5);
		SetPlayerPos(playerid,1896.7682,-1868.4204,13.5645);
		SetPlayerCameraPos(playerid,1896.7682,-1870.4204,13.5645);
		SetPlayerCameraLookAt(playerid,1896.7682,-1868.4204,13.5645);
		SetPlayerFacingAngle(playerid,182.9982);
		SetPlayerColor(playerid,WHITE_KNIGHTS_MC_COLOR);
	}
	return 1;
}

stock CheckSobeit(playerid)
{
	ResetPlayerWeapons(playerid);
	playerVehicle[playerid] = CreateVehicle(457, 2109.1763, 1503.0453, 32.2887, 82.2873, 0, 0, -1);

	PutPlayerInVehicle(playerid, playerVehicle[playerid], 0);
	RemovePlayerFromVehicle(playerid);
	DestroyVehicle(playerVehicle[playerid]);

	SetPlayerPos(playerid, 0.0, 0.0, 10000.0);
	sobeittimer[playerid] = SetTimerEx("AntiSobeit", 1000, false, "d", playerid);
}

forward AntiSobeit(playerid);
public AntiSobeit(playerid)
{
	new string44[256];
	new logip[40];
	GetPlayerIp(playerid, logip, sizeof logip);
	new _weapons[2];
	GetPlayerWeaponData(playerid, 1, _weapons[0], _weapons[1]);

	if(_weapons[0] == WEAPON_GOLFCLUB)
	{
	    format(string44, sizeof string44, "[AntiCheat] %s S0beit-et használ. | IP: %s", pname(playerid), logip);
	    Amessage(string44, 1);
	    sobeitspawn[playerid] = false;
	    SpawnPlayer(playerid);
	}
	else
	{
  		sobeitspawn[playerid] = false;
		SpawnPlayer(playerid);
	}
	return 1;
}

public OnPlayerConnect(playerid)
{
	if(!IsPlayerNPC(playerid))
	{
		//TEXTDRAWOK
		Textdraw0[playerid] = TextDrawCreate(641.375000, 360.833312, "usebox");
		TextDrawLetterSize(Textdraw0[playerid], 0.000000, 4.220374);
		TextDrawTextSize(Textdraw0[playerid], 337.375000, 0.000000);
		TextDrawAlignment(Textdraw0[playerid], 1);
		TextDrawColor(Textdraw0[playerid], 0);
		TextDrawUseBox(Textdraw0[playerid], true);
		TextDrawBoxColor(Textdraw0[playerid], 102);
		TextDrawSetShadow(Textdraw0[playerid], 0);
		TextDrawSetOutline(Textdraw0[playerid], 0);
		TextDrawFont(Textdraw0[playerid], 0);


		Textdraw1[playerid] = TextDrawCreate(361.250000, 361.083435, "Admin Controller");
		TextDrawLetterSize(Textdraw1[playerid], 0.449999, 1.600000);
		TextDrawAlignment(Textdraw1[playerid], 1);
		TextDrawColor(Textdraw1[playerid], -1);
		TextDrawSetShadow(Textdraw1[playerid], 0);
		TextDrawSetOutline(Textdraw1[playerid], 1);
		TextDrawBackgroundColor(Textdraw1[playerid], 51);
		TextDrawFont(Textdraw1[playerid], 1);
		TextDrawSetProportional(Textdraw1[playerid], 1);

		Textdraw2[playerid] = TextDrawCreate(363.750000, 380.916625, "adminszolgálatba lépett.");
		TextDrawLetterSize(Textdraw2[playerid], 0.449999, 1.600000);
		TextDrawAlignment(Textdraw2[playerid], 1);
		TextDrawColor(Textdraw2[playerid], -1);
		TextDrawSetShadow(Textdraw2[playerid], 0);
		TextDrawSetOutline(Textdraw2[playerid], 1);
		TextDrawBackgroundColor(Textdraw2[playerid], 51);
		TextDrawFont(Textdraw2[playerid], 1);
		TextDrawSetProportional(Textdraw2[playerid], 1);

		Textdraw3[playerid] = TextDrawCreate(344.375000, 354.666687, "!");
		TextDrawLetterSize(Textdraw3[playerid], 1.226250, 5.204998);
		TextDrawAlignment(Textdraw3[playerid], 1);
		TextDrawColor(Textdraw3[playerid], -1);
		TextDrawSetShadow(Textdraw3[playerid], 0);
		TextDrawSetOutline(Textdraw3[playerid], 1);
		TextDrawBackgroundColor(Textdraw3[playerid], 51);
		TextDrawFont(Textdraw3[playerid], 1);
		TextDrawSetProportional(Textdraw3[playerid], 1);

		Textdraw4[playerid] = TextDrawCreate(363.750000, 380.916625, "kilépett adminszolgálatból.");
		TextDrawLetterSize(Textdraw4[playerid], 0.449999, 1.600000);
		TextDrawAlignment(Textdraw4[playerid], 1);
		TextDrawColor(Textdraw4[playerid], -1);
		TextDrawSetShadow(Textdraw4[playerid], 0);
		TextDrawSetOutline(Textdraw4[playerid], 1);
		TextDrawBackgroundColor(Textdraw4[playerid], 51);
		TextDrawFont(Textdraw4[playerid], 1);
		TextDrawSetProportional(Textdraw4[playerid], 1);

		Textdraw5[playerid] = TextDrawCreate(480.250000, 107.333419, "xy perc van hatra az AJ-bol.");
		TextDrawLetterSize(Textdraw5[playerid], 0.449999, 1.600000);
		TextDrawAlignment(Textdraw5[playerid], 1);
		TextDrawColor(Textdraw5[playerid], -1);
		TextDrawSetShadow(Textdraw5[playerid], 0);
		TextDrawSetOutline(Textdraw5[playerid], 1);
		TextDrawBackgroundColor(Textdraw5[playerid], 51);
		TextDrawFont(Textdraw5[playerid], 1);
		TextDrawSetProportional(Textdraw5[playerid], 1);

		Textdraw6[playerid] = TextDrawCreate(641.500000, 423.988891, "infovonalhatter");
		TextDrawLetterSize(Textdraw6[playerid], 0.000000, 2.448765);
		TextDrawTextSize(Textdraw6[playerid], -2.000000, 0.000000);
		TextDrawAlignment(Textdraw6[playerid], 1);
		TextDrawColor(Textdraw6[playerid], 0);
		TextDrawUseBox(Textdraw6[playerid], true);
		TextDrawBoxColor(Textdraw6[playerid], 102);
		TextDrawSetShadow(Textdraw6[playerid], 0);
		TextDrawSetOutline(Textdraw6[playerid], 0);
		TextDrawFont(Textdraw6[playerid], 0);

		Textdraw7[playerid] = TextDrawCreate(8.000000, 426.844573, "tesztszovegamitmajdatkellirnom");
		TextDrawLetterSize(Textdraw7[playerid] , 0.340, 1.500000);
		TextDrawAlignment(Textdraw7[playerid] , 1);
		TextDrawColor(Textdraw7[playerid] , -1);
		TextDrawSetShadow(Textdraw7[playerid] , 0);
		TextDrawSetOutline(Textdraw7[playerid] , 1);
		TextDrawBackgroundColor(Textdraw7[playerid] , 51);
		TextDrawFont(Textdraw7[playerid] , 1);
		TextDrawSetProportional(Textdraw7[playerid] , 1);

		Textdraw8[playerid] = TextDrawCreate(473.000000, 305.511169, "A szerver ujraindul!");
		TextDrawLetterSize(Textdraw8[playerid], 0.449999, 1.600000);
		TextDrawAlignment(Textdraw8[playerid], 1);
		TextDrawColor(Textdraw8[playerid], -1);
		TextDrawSetShadow(Textdraw8[playerid], 0);
		TextDrawSetOutline(Textdraw8[playerid], 1);
		TextDrawBackgroundColor(Textdraw8[playerid], 51);
		TextDrawFont(Textdraw8[playerid], 1);
		TextDrawSetProportional(Textdraw8[playerid], 1);

		Textdraw9[playerid] = TextDrawCreate(641.500000, 298.922210, "usebox");
		TextDrawLetterSize(Textdraw9[playerid], 0.000000, 5.767287);
		TextDrawTextSize(Textdraw9[playerid], 457.000000, 0.000000);
		TextDrawAlignment(Textdraw9[playerid], 1);
		TextDrawColor(Textdraw9[playerid], 0);
		TextDrawUseBox(Textdraw9[playerid], true);
		TextDrawBoxColor(Textdraw9[playerid], 102);
		TextDrawSetShadow(Textdraw9[playerid], 0);
		TextDrawSetOutline(Textdraw9[playerid], 0);
		TextDrawFont(Textdraw9[playerid], 0);

		Textdraw10[playerid] = TextDrawCreate(548.500000, 326.666778, "5");
		TextDrawLetterSize(Textdraw10[playerid], 0.449999, 1.600000);
		TextDrawAlignment(Textdraw10[playerid], 1);
		TextDrawColor(Textdraw10[playerid], -1);
		TextDrawSetShadow(Textdraw10[playerid], 0);
		TextDrawSetOutline(Textdraw10[playerid], 1);
		TextDrawBackgroundColor(Textdraw10[playerid], 51);
		TextDrawFont(Textdraw10[playerid], 1);
		TextDrawSetProportional(Textdraw10[playerid], 1);
		
		Textdraw14[playerid] = TextDrawCreate(148.000000, 405.689025, "+x"); // szint
		TextDrawLetterSize(Textdraw14[playerid], 0.449999, 1.600000);
		TextDrawAlignment(Textdraw14[playerid], 1);
		TextDrawColor(Textdraw14[playerid], -1);
		TextDrawSetShadow(Textdraw14[playerid], 0);
		TextDrawSetOutline(Textdraw14[playerid], 1);
		TextDrawBackgroundColor(Textdraw14[playerid], 51);
		TextDrawFont(Textdraw14[playerid], 1);
		TextDrawSetProportional(Textdraw14[playerid], 1);
		TextDrawSetPreviewModel(Textdraw14[playerid], 0);
		TextDrawSetPreviewRot(Textdraw14[playerid], 0.000000, 0.000000, 0.000000, 0.000000);

		Textdraw15[playerid] = TextDrawCreate(311.000000, 406.933441, "+1000"); //penz
		TextDrawLetterSize(Textdraw15[playerid], 0.449999, 1.600000);
		TextDrawAlignment(Textdraw15[playerid], 1);
		TextDrawColor(Textdraw15[playerid], -1);
		TextDrawSetShadow(Textdraw15[playerid], 0);
		TextDrawSetOutline(Textdraw15[playerid], 1);
		TextDrawBackgroundColor(Textdraw15[playerid], 51);
		TextDrawFont(Textdraw15[playerid], 1);
		TextDrawSetProportional(Textdraw15[playerid], 1);
		TextDrawSetPreviewModel(Textdraw15[playerid], 0);
		TextDrawSetPreviewRot(Textdraw15[playerid], 0.000000, 0.000000, 0.000000, 0.000000);

		Textdraw16[playerid] = TextDrawCreate(208.000000, 405.688934, "+100XP"); //xp
		TextDrawLetterSize(Textdraw16[playerid], 0.449999, 1.600000);
		TextDrawAlignment(Textdraw16[playerid], 1);
		TextDrawColor(Textdraw16[playerid], -1);
		TextDrawSetShadow(Textdraw16[playerid], 0);
		TextDrawSetOutline(Textdraw16[playerid], 1);
		TextDrawBackgroundColor(Textdraw16[playerid], 51);
		TextDrawFont(Textdraw16[playerid], 1);
		TextDrawSetProportional(Textdraw16[playerid], 1);

		SetPlayerSkillLevel(playerid,WEAPONSKILL_PISTOL,1);
		SetPlayerSkillLevel(playerid,WEAPONSKILL_SAWNOFF_SHOTGUN,1);
		SetPlayerSkillLevel(playerid,WEAPONSKILL_MICRO_UZI,1);

		switch(random(3))
		{
			case 0:
			{
					PlayAudioStreamForPlayer(playerid, "http://k003.kiwi6.com/hotlink/rdivzqsb87/Burak_Yeter_-_Tuesday_ft._Danelle_Sandoval_-_Bass_Boosted_By_iMusic_Boosted_.mp3");
					for(new i = 0; i < 35; i++) { SendClientMessage(playerid,-1,""); }
					SendClientMessage(playerid, -1, "Jelenlegi zene: Burak Yeter (ft. Danelle Sandoval) - Tuesday [Remix - Bass Boosted]");
					spawn[playerid] = true;
			}
			case 1:
			{
		 			PlayAudioStreamForPlayer(playerid, "http://k003.kiwi6.com/hotlink/c6t6hv8oiy/Timmy_Trumpet_-_Oracle_Bass_Boosted_.mp3");
		 			for(new i = 0; i < 35; i++) { SendClientMessage(playerid,-1,""); }
			 		SendClientMessage(playerid, -1, "Jelenlegi zene: Timmy Trumpet - Oracle");
		 			spawn[playerid] = true;
			}
			case 2:
			{
		 			PlayAudioStreamForPlayer(playerid, "http://k003.kiwi6.com/hotlink/tjmbfnay5b/Timmy_Trumpet_and_Krunk_-_Al_Pacino_Official_Music_Video_.mp3");
		 			for(new i = 0; i < 35; i++) { SendClientMessage(playerid,-1,""); }
		 			SendClientMessage(playerid, -1, "Jelenlegi zene: Timmy Trumpet(ft. Krunk) - Al Pacino");
		 			spawn[playerid] = true;
			}
		}

		//TogglePlayerSpectating(playerid, 1);
		//mysql_format(kapcsolat, all, sizeof(all), "SELECT * FROM jatekosok WHERE Nev = '%s'", pname(playerid)); // mysql_formatot használunk és %s helyett %e(mysql_escape_string) ,mert ugye nem akarjuk ,hogy teleinjektáljál.
		//mysql_tquery(kapcsolat, all, "Dialog", "d", playerid);
		new logip1[40];
		new string45[128];
		GetPlayerIp(playerid, logip1, sizeof logip1);
	 	format(string45, sizeof string45, "[Login] %s csatlakozott a szerverre. | IP: %s", pname(playerid), logip1);
	  	Amessage(string45, 1);
		new banlekeres[1024];
		sobeitspawn[playerid] = true;
		new ipcim2[40];
		TogglePlayerSpectating(playerid, 1);
		GetPlayerIp(playerid, ipcim2, sizeof(ipcim2));
		format(banlekeres, sizeof banlekeres, "SELECT * FROM banlist WHERE Nev = '%s' AND IP = '%s'", pname(playerid),ipcim2);
		mysql_tquery(kapcsolat, banlekeres,"BanPlayer", "d", playerid);
	}
	else
	{
		new npcname[MAX_PLAYER_NAME];
		GetPlayerName(playerid, npcname, sizeof(npcname));
    	printf("Egy NPC csatlakozott a szerverre! Név: %s, ID: %d", npcname, playerid);
	}
	return 1;
}

forward BanPlayer(playerid);
public BanPlayer(playerid)
{
	if(cache_get_row_count() == 0)
	{
		TogglePlayerSpectating(playerid, 1);
		mysql_format(kapcsolat, all, sizeof(all), "SELECT * FROM jatekosok WHERE Nev = '%s'", pname(playerid));
		mysql_tquery(kapcsolat, all, "Dialog", "d", playerid);
	}
	else
	{
	    new bankick[1024];
		new badmin[40];
		new bindok[128];
		cache_get_field_content(0, "ANev",badmin,kapcsolat, 40);
		cache_get_field_content(0, "Indok",bindok,kapcsolat, 128);
	    format(bankick, sizeof bankick,"Bannolva vagy a szerverről!\nAdmin neve: %s | Indok: %s",badmin,bindok);
		SendClientMessage(playerid, COLOR_RED, bankick);
		KickPlayer(playerid);
	}
	return 1;
}

forward Dialog(playerid);
public Dialog(playerid)
{
	if(cache_get_row_count() == 0)
	{
	    SendClientMessage(playerid, COLOR_ORANGE, "Ezzel a névvel még senki se regisztrált!");
	   	format(all,312,"Üdvözlünk a szerveren %s!\nKérlek regisztrálj, írj be egy tetszoleges jelszót majd nyomj 'Regisztrál' gombra!",pname(playerid));
	   	ShowPlayerDialog(playerid,2,DIALOG_STYLE_PASSWORD,"... - Regisztráció",all,"Regisztrál","Mégse");
	}
	else
	{

     	SendClientMessage(playerid, COLOR_ORANGE, "Ezzel a névvel már regisztráltak!");
	   	format(all,312,"Üdvözlünk a szerveren %s!\nKérlek Írd be a jelszót, majd kattints a 'Belépés' gombra!",pname(playerid));
	   	ShowPlayerDialog(playerid,1,DIALOG_STYLE_PASSWORD,"... - Bejelentkezés",all,"Belépés","Mégse");
	}
	return 1;
}

forward Login(playerid, jelszo);
public Login(playerid, jelszo)
{
	if(cache_get_row_count() == 0)
	{
		SendClientMessage(playerid, COLOR_RED, "Rossz jelszó");
		KickPlayer(playerid);
	}
	else
	{
	    for(new i = 0; i < 35; i++) { SendClientMessage(playerid,-1,""); }
        SendClientMessage(playerid, COLOR_GREEN, "Sikeres belépés");
        SendClientMessage(playerid, COLOR_GREEN, "");
        Belepve[playerid] = true;
   	    new string5[128];
   	    format(string5, sizeof string5, "SELECT * FROM jatekosok WHERE Nev = '%s'", pname(playerid));
   	    mysql_tquery(kapcsolat, string5, "LoadStat", "d", playerid);
		TogglePlayerSpectating(playerid, 0);
		new szoveg[1028];
		format(szoveg, sizeof szoveg, "Üdvözlünk a szerveren %s!\n\nA szerveren megtalálható 7 kaszt ami egyénileg választható.\nA {szín}Civil kaszt megemlítendő, mivel ebben a kasztban szerezhetsz pénzt legális munkával, s nem ölhetnek meg.",pname(playerid));
		ShowPlayerDialog(playerid, welcome, DIALOG_STYLE_MSGBOX, "Üdvözöllek a [szervercím] szerverén!", szoveg, "Rendben", "");
	}
}
public LoadStat(playerid)
{
	if(cache_get_row_count() == 1)
	{
		new string18[1024];
		pInfo[playerid][Szint] = cache_get_field_content_int(0, "Szint");
		pInfo[playerid][Adminszint] = cache_get_field_content_int(0, "Adminszint");
		pInfo[playerid][Kickek] = cache_get_field_content_int(0, "Kickek");
		pInfo[playerid][Penz] = cache_get_field_content_int(0, "Penz");
		pInfo[playerid][AJ] = cache_get_field_content_int(0, "AJ");
		pInfo[playerid][RemainTime] = cache_get_field_content_int(0, "RemainTime");
		pInfo[playerid][XP] = cache_get_field_content_int(0, "XP");
		pInfo[playerid][Ajk] = cache_get_field_content_int(0, "Ajk");
		SetPlayerScore(playerid, pInfo[playerid][Szint]);
		new kellmegxp = pInfo[playerid][Szint] * LEVEL_XP;
		SendClientMessage(playerid, COLOR_GREEN, "Karakter adatok sikeresen betöltve");
		format(string18, sizeof string18, "Szint: %d | Adminszint: %s[%d] | Kickek száma: %d | Pénz: %d | XP: %d/%d | AJ-k száma: %d", pInfo[playerid][Szint], alevel[pInfo[playerid][Adminszint]],pInfo[playerid][Adminszint],pInfo[playerid][Kickek], pInfo[playerid][Penz],pInfo[playerid][XP], kellmegxp, pInfo[playerid][Ajk]);
		if(pInfo[playerid][AJ] == 1)
		{
			new ajtext1[128];
			format(ajtext1, sizeof ajtext1, "Jelenleg AJ-ben vagy. Fennmaradt ido: %d perc.",pInfo[playerid][RemainTime]);
			SendClientMessage(playerid, -1, ajtext1);
		}
		SendClientMessage(playerid, -1, string18);
		leveluptimer[playerid] = SetTimerEx("levelup", 1000, true, "d", playerid);
		infoupdatetimer[playerid] = SetTimerEx("infoupdate", 1000, true, "d", playerid);
		SaveTimer[playerid] = SetTimerEx("SaveStat",240000,true,"d",playerid);
	}
}

public infoupdate(playerid)
{
	TextDrawHideForPlayer(playerid,Textdraw6[playerid]);
	TextDrawHideForPlayer(playerid,Textdraw7[playerid]);
	new infotext1[2048];
	new ennyixpkell1 = pInfo[playerid][Szint] * LEVEL_XP;
	format(infotext1, sizeof infotext1, "%s [] Szint: %d [] XP: %d/%d [] Pénz: %d BitCoin [] Adminszint: %s", pname(playerid), pInfo[playerid][Szint], pInfo[playerid][XP],ennyixpkell1,pInfo[playerid][Penz], alevel[pInfo[playerid][Adminszint]]);
	TextDrawSetString(Textdraw7[playerid],infotext1);
	TextDrawShowForPlayer(playerid,Textdraw6[playerid]); //hatter
	TextDrawShowForPlayer(playerid,Textdraw7[playerid]); //szoveg
}

stock SaveStat(playerid)
{
		new savestring[1024];
		format(savestring, sizeof savestring, "UPDATE jatekosok SET Szint = %d, Adminszint = %d, Kickek = %d, Penz = %d, AJ = %d, RemainTime = %d, XP = %d, Ajk = %d WHERE Nev = '%s'", pInfo[playerid][Szint], pInfo[playerid][Adminszint],pInfo[playerid][Kickek],pInfo[playerid][Penz],pInfo[playerid][AJ],pInfo[playerid][RemainTime],pInfo[playerid][XP], pInfo[playerid][Ajk], pname(playerid));
		mysql_tquery(kapcsolat, savestring);
		SendClientMessage(playerid,COLOR_GREEN,"Adatok mentve!");
		printf("[MySQL] %s adatai elmentve",pname(playerid));
}

stock SaveHouse(houseid)
{
	new savestring1[1024];
	format(savestring1, sizeof savestring1, "UPDATE hazak SET Status = %d, Ar = %d, Tulaj = '%s', HazID = %d WHERE ID = %d",hInfo[houseid][Status],hInfo[houseid][Ar],hInfo[houseid][Tulaj], hInfo[houseid][HazID],hInfo[houseid][DBID]);
	mysql_tquery(kapcsolat,savestring1);
	return 1;
}

public KickPlayer(playerid)
{
	SetTimerEx("KickTimer", 1000, false, "u", playerid);
}

public KickTimer(playerid)
{
	Kick(playerid);
}

public OnPlayerDisconnect(playerid, reason)
{
	SaveStat(playerid);
	pInfo[playerid][Szint] = 0;
	pInfo[playerid][Adminszint] = 0;
	pInfo[playerid][Penz] = 0;
	pInfo[playerid][Kickek] = 0;
	pInfo[playerid][AJ] = 0;
	pInfo[playerid][RemainTime] = 0;
	pInfo[playerid][XP] = 0;
	pInfo[playerid][Ajk] = 0;
	pInfo[playerid][Banned] = 0;
	Belepve[playerid] = false;
	KillTimer(SaveTimer[playerid]);
	KillTimer(infoupdatetimer[playerid]);
	KillTimer(leveluptimer[playerid]);
	KillTimer(AJTimer[playerid]);
	spawn[playerid] = false;
	aduty[playerid] = false;
	Delete3DTextLabel(ASZ[playerid]);
	fagyasztva[playerid] = false;
	return 1;
}

public OnPlayerSpawn(playerid)
{
	if(!IsPlayerNPC(playerid))
	{
		if(sobeitspawn[playerid] == true)
		{
			CheckSobeit(playerid);
		}
		if(pInfo[playerid][AJ] == 1)
		{
			AJTimer[playerid] = SetTimerEx("ajoff",60000,true,"d",playerid);
			SetPlayerPos(playerid,1327.1140,1510.1782,12.2414);
			SendClientMessage(playerid,COLOR_ORANGE,"(( AJ-ben való ülés örök kitiltással jár! ))");
			new ajtext3[30];
			format(ajtext3, sizeof ajtext3, "%d perc van hátra.", pInfo[playerid][RemainTime]);
			TextDrawSetString(Textdraw5[playerid],ajtext3);
			TextDrawShowForPlayer(playerid, Textdraw5[playerid]);
		}
		if(spawn[playerid] == true)
		{
	 		StopAudioStreamForPlayer(playerid);
	 		spawn[playerid] = false;
			TextDrawHideForAll(Textdraw11);
			TextDrawHideForAll(Textdraw13);
			TextDrawHideForAll(Textdraw17);
			TextDrawHideForAll(Textdraw18);
			TextDrawShowForAll(Textdraw11);
			TextDrawShowForAll(Textdraw13);
			TextDrawShowForAll(Textdraw17);
			TextDrawShowForAll(Textdraw18);
		}
		if(egyezik(team[playerid],"CIVIL"))
		{
			GameTextForPlayer(playerid,"~b~Csapatod: Civil",1000,1);
		}
		else if(egyezik(team[playerid],"POLICE"))
		{
			GameTextForPlayer(playerid,"~b~Csapatod: Police",1000,1);
		}
		else if(egyezik(team[playerid],"GROVE_STREET"))
		{
			GameTextForPlayer(playerid,"~g~Csapatod: Grove Street",1000,1);
		}
		else if(egyezik(team[playerid],"EAST_SIDE_BALLAS"))
		{
			GameTextForPlayer(playerid,"~p~Csapatod: East Side Ballas",1000,1);
		}
		else if(egyezik(team[playerid],"AMARILLOS_XIII"))
		{
			GameTextForPlayer(playerid,"~y~Csapatod: Amarillos XIII",1000,1);
		}
		else if(egyezik(team[playerid],"VARIOS_LOS_AZTECAS"))
		{
			GameTextForPlayer(playerid,"~b~Csapatod: Varios Los Aztecas",1000,1);
		}
		else if(egyezik(team[playerid],"WHITE_KNIGHTS_MC"))
		{
			GameTextForPlayer(playerid,"~w~Csapatod: White Knights MC",1000,1);
		}
		new infotext[2048];
		new ennyixpkell = pInfo[playerid][Szint] * LEVEL_XP;
		format(infotext, sizeof infotext, "%s | Szint: %d | XP: %d/%d | Pénz: %d BitCoin | Adminszint: %s", pname(playerid), pInfo[playerid][Szint], ennyixpkell,pInfo[playerid][XP],pInfo[playerid][Penz], alevel[pInfo[playerid][Adminszint]]);
		TextDrawSetString(Textdraw7[playerid],infotext);
		TextDrawShowForPlayer(playerid,Textdraw6[playerid]); //hatter
		TextDrawShowForPlayer(playerid,Textdraw7[playerid]); //szoveg
	}
	else
	{
        new npcname[MAX_PLAYER_NAME];
    	GetPlayerName(playerid, npcname, sizeof(npcname));
    	if(!strcmp(npcname, "Pénzszállító", true))
    	{
			for(new i = 0; i<MAX_VEHICLES; i++)
			{
				if(egyezik(vInfo[i][tulaj], "PSZ"))
				{
				    PutPlayerInVehicle(playerid, i, 0);
 					vtext[i] =  Create3DTextLabel("Pénzszállító! AKTÍV", 0xFF0000AA, 0.0, 0.0, 0.0, 50.0, 0, 1);
					SetVehicleSpeed(i, 5.0);
					Attach3DTextLabelToVehicle(vtext[i], i, 0.0, 0.0, 2.0);
				}
			}
    	}
	}
	return 1;
}

public OnNPCDisconnect(reason[])
{
    printf("Egy NPC lecsatlakozott! Ok: %s", reason);
}

public OnNPCConnect(myplayerid)
{
	new npcname[MAX_PLAYER_NAME];
	GetPlayerName(myplayerid, npcname, sizeof(npcname));
    printf("Egy NPC csatlakozott a szerverre! Név: %s, ID: %d", npcname, myplayerid);
}

public OnPlayerDeath(playerid, killerid, reason)
{
	Animban[playerid] = false;
	SendDeathMessage(killerid, playerid, reason);
	csomagvan[playerid] = 0;
	szallit[playerid] = false;
	new xp = DEATH_XP;
	GiveXP(killerid,xp);
	return 1;
}
forward levelup(playerid);
public levelup(playerid)
{
    new string31[128];
	if(Belepve[playerid])
	{
		if(pInfo[playerid][XP] >= pInfo[playerid][Szint] * LEVEL_XP)
		{
    		pInfo[playerid][Szint]++;
			format(string31,sizeof(string31), "Szintlépés! Elérted a(z) %d-es/és szintet!",pInfo[playerid][Szint]);
			SendClientMessage(playerid,COLOR_GREEN,string31);
			SetPlayerScore(playerid, pInfo[playerid][Szint]);
			TextDrawSetString(Textdraw14[playerid],"+1");
			TextDrawShowForPlayer(playerid,Textdraw14[playerid]);
		}
	}
	return 1;
}

forward givexpoff(playerid);
public givexpoff(playerid)
{
	TextDrawHideForPlayer(playerid, Textdraw16[playerid]);
}

forward levelupoff(playerid);
public levelupoff(playerid)
{
	TextDrawHideForPlayer(playerid, Textdraw14[playerid]);
}

forward givemoneyoff(playerid);
public givemoneyoff(playerid)
{
	TextDrawHideForPlayer(playerid, Textdraw15[playerid]);
}

stock GiveXP(playerid, xp)
{
    new gt[128];
    new ggt[128];
    if(xp > 0)
    {
        format(gt,sizeof gt,"~g~+%d ~w~XP",xp); // zöld
        format(ggt,sizeof ggt,"~g~+%d ~w~XP",xp);
    }
    if(xp < 0)
    {
        format(gt,sizeof gt,"~r~%d ~w~XP",xp); // pios
        format(ggt,sizeof ggt,"~r~%d ~w~XP",xp);
	}
	pInfo[playerid][XP] += xp;
	GameTextForPlayer(playerid,ggt,2000, 3);
	TextDrawSetString(Textdraw16[playerid],gt);
	TextDrawShowForPlayer(playerid,Textdraw16[playerid]);
	SetTimerEx("givexpoff",2000,false,"d",playerid);
	return 1;
}

stock GivePenz(playerid, penz)
{
    new string67[128];
    if(penz > 0)
    {
        format(string67,sizeof string67,"~w~+~g~%d",penz); // zöld
    }
    if(penz < 0)
    {
        format(string67,sizeof string67,"~r~%d",penz); // pios
	}
	pInfo[playerid][Penz] += penz;
	TextDrawSetString(Textdraw15[playerid],string67);
	TextDrawShowForPlayer(playerid,Textdraw15[playerid]);
	SetTimerEx("givemoneyoff",2000,false,"d",playerid);
	return 1;
}

forward randidojaras();
public randidojaras()
{
	for(new i = 0; i<MAX_PLAYERS; i++)
	{
		new idojaras = random(20);
        SetPlayerWeather(i,idojaras);
	}
}



public OnVehicleSpawn(vehicleid)
{
	if(!VehicleOccupied(vehicleid))
	{
		for(new i = 0; i<MAX_VEHICLES; i++)
		{
			new Float:cvehx,Float:cvehy,Float:cvehz,Float:cveha;
			GetVehiclePos(i, cvehx,cvehy,cvehy);
			GetVehicleZAngle(i, cveha);
			if(cvehx != vInfo[i][vx] && cvehy != vInfo[i][vy] && cvehz != vInfo[i][vz] && cveha != vInfo[i][va])
			{
				SetVehiclePos(i,vInfo[i][vx],vInfo[i][vy],vInfo[i][vz]);
				SetVehicleZAngle(i, vInfo[i][va]);
				ChangeVehicleColor(i, vInfo[i][vcolor1], vInfo[i][vcolor2]);
				SetVehicleNumberPlate(i, vInfo[i][rszam]);
			}
		}
	}
	return 1;
}

public OnVehicleDeath(vehicleid, killerid)
{
	if(isnull(vInfo[vehicleid][tulaj]))
	{
		DestroyVehicle(vehicleid);
	}
	else
	{
	 	DestroyVehicle(vehicleid);
		vInfo[vehicleid][vid] = CreateVehicle(vInfo[vehicleid][modelid],vInfo[vehicleid][vx],vInfo[vehicleid][vy],vInfo[vehicleid][vz],vInfo[vehicleid][va],vInfo[vehicleid][vcolor1],vInfo[vehicleid][vcolor2], -1);
		SetVehicleNumberPlate(vehicleid, vInfo[vehicleid][rszam]);
	}
	return 1;
}

public OnPlayerText(playerid, text[])
{
	new message[128];
	if(egyezik(team[playerid],"CIVIL"))
	{
        SetPlayerColor(playerid,CIVIL_COLOR);
        format(message, sizeof message, "{ffffff}%s[%d]: %s",pname(playerid),playerid,text);
        SendClientMessageToAll(-1,message);
	}
	if(egyezik(team[playerid],"POLICE"))
	{
        SetPlayerColor(playerid,POLICE_COLOR);
        format(message, sizeof message, "{0000bb}%s[%d]: {ffffff}%s",pname(playerid),playerid,text);
        SendClientMessageToAll(-1,message);
	}
	if(egyezik(team[playerid],"GROVE_STREET"))
	{
        SetPlayerColor(playerid,GROVE_STREET_COLOR);
        format(message, sizeof message, "{33aa33}%s[%d]: {ffffff}%s",pname(playerid),playerid,text);
        SendClientMessageToAll(-1,message);
	}
	if(egyezik(team[playerid],"EAST_SIDE_BALLAS"))
	{
        SetPlayerColor(playerid,EAST_SIDE_BALLAS_COLOR);
        format(message, sizeof message, "{8b008b}%s[%d]: {ffffff}%s",pname(playerid),playerid,text);
        SendClientMessageToAll(-1,message);
	}
	if(egyezik(team[playerid],"AMARILLOS_XIII"))
	{
        SetPlayerColor(playerid,AMARILLOS_XIII_COLOR);
        format(message, sizeof message, "{ffff00}%s[%d]: {ffffff}%s",pname(playerid),playerid,text);
        SendClientMessageToAll(-1,message);
	}
	if(egyezik(team[playerid],"VARIOS_LOS_AZTECAS"))
	{
        SetPlayerColor(playerid,VARIOS_LOS_AZTECAS_COLOR);
        format(message, sizeof message, "{f0f8ff}%s[%d]: {ffffff}%s",pname(playerid),playerid,text);
        SendClientMessageToAll(-1,message);
	}
	if(egyezik(team[playerid],"WHITE_KNITH_MC"))
	{
        SetPlayerColor(playerid,WHITE_KNIGHTS_MC_COLOR);
        format(message, sizeof message, "{afafaf}%s[%d]: {ffffff}%s",pname(playerid),playerid,text);
        SendClientMessageToAll(-1,message);
	}
	/*
	if(pInfo[playerid][Adminszint] == 1)
	{
        format(message, sizeof message, "[%s]{0eed58}%s{e8091f}: {ffffff}%s",pname(playerid),alevel[pInfo[playerid][Adminszint]],text);
        SendClientMessageToAll(-1,message);
	}
	else if(pInfo[playerid][Adminszint] == 2)
	{
        format(message, sizeof message, "{e8091f}[%s]{0eed58}%s: {ffffff}%s",pname(playerid),alevel[pInfo[playerid][Adminszint]],text);
        SendClientMessageToAll(-1,message);
	}
	else if(pInfo[playerid][Adminszint] == 3)
	{
        format(message, sizeof message, "{e8091f}[%s]{0eed58}%s: {ffffff}%s",pname(playerid),alevel[pInfo[playerid][Adminszint]],text);
        SendClientMessageToAll(-1,message);
	}
	else if(pInfo[playerid][Adminszint] == 4)
	{
        format(message, sizeof message, "{00efeb}[%s]{00efeb}%s: {00efeb}%s",pname(playerid),alevel[pInfo[playerid][Adminszint]],text);
        SendClientMessageToAll(-1,message);
	}
	*/
	return 0;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
	if (strcmp("/mycommand", cmdtext, true, 10) == 0)
	{
		// Do something here
		return 1;
	}
	return 0;
}

public OnPlayerEnterVehicle(playerid, vehicleid, ispassenger)
{
	if(pInfo[playerid][Adminszint] <= 4)
	{
		if(aduty[playerid] == true && pInfo[playerid][Adminszint] == 4)
		{
			SendClientMessage(playerid, COLOR_YELLOW, "Fejlesztőként használhatsz minden járművet!");
		}
		else
		{
			if(acar[vehicleid] == true)
			{
				if(pInfo[playerid][Adminszint] == 0)
				{
					SendClientMessage(playerid, COLOR_ORANGE, "Ez egy admin jármű!");
					SetPlayerSpecialAction(playerid,0);
					ClearAnimations(playerid);
					return 1;
				}
				else
				{
					SendClientMessage(playerid, COLOR_YELLOW, "Ez egy admin által lehívott jármű!");
					return 1;
				}
			}
			if(acar[vehicleid] == false)
			{
					if(egyezik(vInfo[vehicleid][tulaj],pname(playerid)) && egyezik(vInfo[vehicleid][csapat],"Senki"))
					{
						return 1;
					}
					if(!egyezik(vInfo[vehicleid][tulaj],pname(playerid)) && egyezik(vInfo[vehicleid][csapat],"Senki"))
					{
						SendClientMessage(playerid, COLOR_ORANGE, "Ez nem a te kocsid!");
						SetPlayerSpecialAction(playerid,0);
						ClearAnimations(playerid);
						return 1;
					}
					if(egyezik(vInfo[vehicleid][csapat],team[playerid]) && egyezik(vInfo[vehicleid][tulaj],"Senki"))
					{
						return 1;
					}
					if(!egyezik(vInfo[vehicleid][csapat],team[playerid]) && egyezik(vInfo[vehicleid][tulaj],"Senki"))
					{
						SendClientMessage(playerid, COLOR_ORANGE, "Ez nem a te csapatodhoz tartozik!");
						SetPlayerSpecialAction(playerid,0);
						ClearAnimations(playerid);
						return 1;
					}
					if(egyezik(vInfo[vehicleid][csapat],"Legál"))
					{
						for(new i = 0; i<5; i++)
						{
							if(egyezik(vInfo[vehicleid][tulaj],lemunkak[i]))
							{
								if(egyezik(team[playerid],"CIVIL"))
								{
									SendClientMessage(playerid, COLOR_YELLOW, "Ez egy civil munkajármű! Vigyázz rá!");
									return 1;
								}
								else
								{
									SendClientMessage(playerid, COLOR_ORANGE, "Ez egy civil munkajármű! Te nem vezetheted!");
									SetPlayerSpecialAction(playerid,0);
									ClearAnimations(playerid);
									return 1;
								}
							}
						}
					}
					if(egyezik(vInfo[vehicleid][csapat],"Illegál"))
					{
						for(new i = 0; i<5; i++)
						{
							if(egyezik(vInfo[vehicleid][tulaj],ilmunkak[i]))
							{
								if(egyezik(team[playerid],"EAST_SIDE_BALLAS") || egyezik(team[playerid],"WHITE_KNIGHTS_MC") || egyezik(team[playerid],"AMARILLOS_XIII") || egyezik(team[playerid],"VARIOS_LOS_AZTECAS") || egyezik(team[playerid],"GROVE_STREET"))
								{
									SendClientMessage(playerid, COLOR_YELLOW, "Ez egy illegális munkajármű! Vigyázz rá!");
									return 1;
								}
								else
								{
									SendClientMessage(playerid, COLOR_ORANGE, "Ez egy illegális munkajármű! Te nem vezetheted!");
									SetPlayerSpecialAction(playerid,0);
									ClearAnimations(playerid);
									return 1;
								}
							}
						}
					}
				}
		}
	}
	return 1;
}

CMD:savecar(playerid)
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] == 4)
		{
			new csapatkodok[1024];
			format(csapatkodok, sizeof csapatkodok, "Csapat jármű mentése\nSaját jármű mentése\nLegális munkakocsi mentése(civil)\nIllegális munkakocsi mentése");
			ShowPlayerDialog(playerid, 42, DIALOG_STYLE_LIST,"Jármű mentés tutorial", csapatkodok,"Kiválaszt","Kilépés");
		}
		else NoAdmin(playerid);
	}
	else NoLogin(playerid);
	return 1;
}
/*
{
	if(aduty[playerid] == false && pInfo[playerid][Adminszint] < 4)
	{
	    if(acar[vehicleid] == true)
		{
			if(pInfo[playerid][Adminszint] >= 1)
			{
				SendClientMessage(playerid, COLOR_YELLOW, "Ez egy admin által lehívott jármű!");
				return 1;
			}
			else
			{
				SendClientMessage(playerid, COLOR_ORANGE, "Ez egy admin jármű!");
			 	SetPlayerSpecialAction(playerid,0);
		 	 	ClearAnimations(playerid);
				return 1;
			}
		}
		else if(acar[vehicleid] == false)
	    {
			for(new i = 0; i<2;i++)
	        {
				if(egyezik(vInfo[vehicleid][tulaj], pname(playerid)) || egyezik(vInfo[vehicleid][csapat], "CIVIL") && egyezik(vInfo[vehicleid][tulaj], lemunkak[i]))
				{
					if(egyezik(vInfo[vehicleid][csapat], "CIVIL") && egyezik(vInfo[vehicleid][tulaj], munkak[i]))
					{
						SendClientMessage(playerid, COLOR_ORANGE, "Ez egy munkajármű!");
						return 1;
					}
					return 1;
				}
				else
				{
					SetPlayerSpecialAction(playerid,0);
					ClearAnimations(playerid);
					SendClientMessage(playerid, COLOR_ORANGE, "Ezt te nem vezetheted!");
					return 1;
				}
			}
	    }
		else if(acar[vehicleid] == false)
	    {
			for(new i = 0; i<2;i++)
	        {
				if(egyezik(vInfo[vehicleid][tulaj], pname(playerid)) || !egyezik(vInfo[vehicleid][csapat], "CIVIL") && egyezik(vInfo[vehicleid][tulaj], ilmunkak[i] || !egyezik(vInfo[vehicleid][csapat], "POLICE") && egyezik(vInfo[vehicleid][tulaj], ilmunkak[i]))
				{
					if(!egyezik(vInfo[vehicleid][csapat], "CIVIL") && egyezik(vInfo[vehicleid][tulaj], munkak[i]))
					{
						SendClientMessage(playerid, COLOR_ORANGE, "Ez egy munkajármű!");
						return 1;
					}
					return 1;
				}
				else
				{
					SetPlayerSpecialAction(playerid,0);
					ClearAnimations(playerid);
					SendClientMessage(playerid, COLOR_ORANGE, "Ezt te nem vezetheted!");
					return 1;
				}
			}
	    }
	}
	else
	{
		SendClientMessage(playerid, COLOR_YELLOW, "Fejlesztőként az összes járművet tudod kezelni!");
		return 1;
	}
	return 1;
}
*/
public OnPlayerExitVehicle(playerid, vehicleid)
{
	return 1;
}

public OnPlayerStateChange(playerid, newstate, oldstate)
{
	return 1;
}


public OnPlayerEnterCheckpoint(playerid)
{
	for(new i; i<10; i++) // kamionjob
 	{
 		if(IsPlayerInRangeOfPoint(playerid,5,tpos[i][0],tpos[i][1],tpos[i][2]))
  		{
	    	if(egyezik(team[playerid],"CIVIL"))
			{
		    	if(szallit[playerid] == true)
		    	{
			        new munkajarmu2 = GetPlayerVehicleID(playerid);
					if(egyezik("Munka1", vInfo[munkajarmu2][tulaj]))
					{
		     			if(IsTrailerAttachedToVehicle(munkajarmu2))
		       			{
							DisablePlayerCheckpoint(playerid);
							new random_p = random(1000)+1001;
							GivePenz(playerid, random_p);
							new paytext[128];
							format(paytext, sizeof paytext, "Szállítmány leadva! Kerestél %d BitCoin-t.",random_p);
							SendClientMessage(playerid, COLOR_GREEN, paytext);
							SendClientMessage(playerid, COLOR_YELLOW, "Ha mennél még egy fuvart, használd a /truckjob parancsot");
							szallit[playerid] = false;
						}
					}
				}
			}
	 	}
	}
	DisablePlayerCheckpoint(playerid);
	return 1;
}

public OnPlayerLeaveCheckpoint(playerid)
{
	return 1;
}

public OnPlayerEnterRaceCheckpoint(playerid)
{
	return 1;
}

public OnPlayerLeaveRaceCheckpoint(playerid)
{
	return 1;
}

public OnRconCommand(cmd[])
{
	return 1;
}

public OnPlayerRequestSpawn(playerid)
{
	return 1;
}

public OnObjectMoved(objectid)
{
	return 1;
}

public OnPlayerObjectMoved(playerid, objectid)
{
	return 1;
}

public OnPlayerPickUpPickup(playerid, pickupid)
{
	return 1;
}

public OnVehicleMod(playerid, vehicleid, componentid)
{
	return 1;
}

public OnVehiclePaintjob(playerid, vehicleid, paintjobid)
{
	return 1;
}

public OnVehicleRespray(playerid, vehicleid, color1, color2)
{
	return 1;
}

public OnPlayerSelectedMenuRow(playerid, row)
{
	return 1;
}

public OnPlayerExitedMenu(playerid)
{
	return 1;
}

public OnPlayerInteriorChange(playerid, newinteriorid, oldinteriorid)
{
	return 1;
}

public OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(pressed(KEY_YES))
    {
		return cmd_open(playerid);
	}
	if(pressed(KEY_WALK))
	{
	    for(new i = 0; i <= maxhouses; i++)
	    {
			if(IsPlayerInRangeOfPoint(playerid, 0.5, hInfo[i][pX], hInfo[i][pY], hInfo[i][pZ]))
			{
			    melyik[playerid] = whichhouse(playerid);
				hol[playerid] = 1;
			}
			else if(IsPlayerInRangeOfPoint(playerid, 2.5, hInfo[i][beX], hInfo[i][beY], hInfo[i][beZ]))
			{
				hol[playerid] = 2;
			}
		}
		
		if(hol[playerid] == 1)
		{
			new fejlec[128];
  			new tartalom[128];
  			format(fejlec, sizeof fejlec, "ID: %d | Tulajdonos: %s", hInfo[melyik[playerid]][IGID], hInfo[melyik[playerid]][Tulaj]);
  			
  			
  			if(hInfo[melyik[playerid]][Ar] != 0) //elado
  			{
  			    if(pInfo[playerid][Adminszint] < 4) // sima
  			    {
                    format(tartalom, sizeof tartalom, "Megvásárol (%d)", hInfo[melyik[playerid]][Ar]);
                    ShowPlayerDialog(playerid, haze, DIALOG_STYLE_LIST, fejlec, tartalom, "Kiválaszt", "Mégse");
				}
				else
				{
				    format(tartalom, sizeof tartalom, "Megvásárol(%d)\nár beállítása\nTulajdonos megadása",hInfo[melyik[playerid]][Ar]);
                    ShowPlayerDialog(playerid, ahaze, DIALOG_STYLE_LIST, fejlec, tartalom, "Kiválaszt", "Mégse");
				}
				
			}
			else //megvett
			{
				if(pInfo[playerid][Adminszint] < 4)
				{
    				if(egyezik(hInfo[melyik[playerid]][Tulaj], pname(playerid)))
   					{
						format(tartalom, sizeof tartalom, "Bemegy\nKinyit\nBezár\nElad");
						ShowPlayerDialog(playerid, hazove, DIALOG_STYLE_LIST, fejlec, tartalom, "Kiválaszt", "Mégse");
					}
					else //nem övé
					{
						format(tartalom, sizeof tartalom, "Bemegy");
       					ShowPlayerDialog(playerid, haznemo, DIALOG_STYLE_LIST, fejlec, tartalom, "Kiválaszt", "Mégse");
					}
				}
				if(pInfo[playerid][Adminszint] == 4)
				{
					format(tartalom, sizeof tartalom, "Bemegy\nKinyit\nBezár\nTulaj változtatás");
					ShowPlayerDialog(playerid, ahaz, DIALOG_STYLE_LIST, fejlec, tartalom, "Kiválaszt", "Mégse");
				}
			}
		}
		else if(hol[playerid] == 2)
		{
		    if(hInfo[melyik[playerid]][Status] == 0)
		    {
	            SetPlayerPos(playerid, hInfo[melyik[playerid]][pX], hInfo[melyik[playerid]][pY], hInfo[melyik[playerid]][pZ]);
	            SetPlayerInterior(playerid,0);
	            SetPlayerVirtualWorld(playerid, 0);
	            cmd_me(playerid, "elhagyott egy házat.");
	            melyik[playerid] = 0;
	            hol[playerid] = 0;
			}
			else SendClientMessage(playerid, -1, "A ház bevan zárva.");
		}
	}
	return 1;
}

stock whichhouse(playerid)
{
	for(new i;i<MAX_HOUSES;i++)
	{
	    if(IsPlayerInRangeOfPoint(playerid, 0.5, hInfo[i][pX], hInfo[i][pY], hInfo[i][pZ])) return i;
	}
	return -1;
}

public OnRconLoginAttempt(ip[], password[], success)
{
	return 1;
}

public OnPlayerUpdate(playerid)
{
	if(pInfo[playerid][Adminszint] == 0)
	{
		if(csomagvan[playerid] == 0)
		{
			ResetPlayerWeapons(playerid);
		}
	}
	return 1;
}

public OnPlayerStreamIn(playerid, forplayerid)
{
	return 1;
}

public OnPlayerStreamOut(playerid, forplayerid)
{
	return 1;
}

public OnVehicleStreamIn(vehicleid, forplayerid)
{
	return 1;
}

public OnVehicleStreamOut(vehicleid, forplayerid)
{
	return 1;
}

public OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
	if(dialogid == 1) //login
	{
	    if(response)
	    {
			new string3[128];
			format(string3, sizeof string3, "SELECT * FROM jatekosok WHERE Nev = '%s' AND Jelszo = '%s'", pname(playerid), inputtext);
			mysql_tquery(kapcsolat, string3, "Login", "ds", playerid, inputtext);
		}
		else
		{
		    SendClientMessage(playerid, COLOR_RED, "Kiléptél");
			KickPlayer(playerid);
		}
	}
	if(dialogid == 2) //reg
	{
	    if(response)
	    {
	        new ipcim[128];
	        GetPlayerIp(playerid, ipcim, sizeof(ipcim));
			new string2[1024];
			format(string2, sizeof string2, "INSERT INTO jatekosok(ID,Nev,Jelszo,Szint,Adminszint,Kickek, Penz, AJ, RemainTime, AJk, XP, Banned, IP) VALUES ('','%s', '%s', '1', '0', '0', '5000', '0', '0', '0','0', '0', '%s')", pname(playerid), inputtext,ipcim);
			mysql_tquery(kapcsolat, string2);
			SendClientMessage(playerid, COLOR_GREEN, "Sikeres regisztráció, automatikusan belettél léptetve!");
			Belepve[playerid] = true;
			new load[1024];
   	    	format(load, sizeof load, "SELECT * FROM jatekosok WHERE Nev = '%s'", pname(playerid));
		 	mysql_tquery(kapcsolat, load, "LoadStat", "d", playerid);
			TogglePlayerSpectating(playerid, 0);
			SpawnPlayer(playerid);

		}
		else
		{
		    SendClientMessage(playerid, COLOR_RED, "Kiléptél");
			KickPlayer(playerid);
		}
	}
	if(dialogid == report)
	{
		if(response)
		{
			if(strlen(inputtext) == 0)
 			{
		    	new reporttab[128];
		    	format(reporttab, sizeof reporttab, "Szeretnél jelentést írni online adminisztrátoraink számára? \n\n Az alábbi mezobe Írd le panaszod, megfogalmzava, tömören!\n Ellenkezo esetben büntetésben részesész.");
            	ShowPlayerDialog(playerid, report, DIALOG_STYLE_INPUT, "Jelentés küldése", reporttab, "Küldés", "Mégse");
            	return 0;
			}
			if(strlen(inputtext) <= 128)
			{
				new File: Reportlog = fopen("reportlog.txt", io_append);
				new Hour, Minute;
				new Year, Month, Day;
				getdate(Year, Month, Day);
				gettime(Hour, Minute);
				new string25[128];
				new string26[1024];
				format(string25, sizeof string25, "[Report] új jelentés érkezett. (/reportlog)");
				format(string26, sizeof string26, "\n[%04d.%02d.%02d | %02d:%02d] %s[%d]: %s", Year, Month, Day, Hour, Minute, pname(playerid), playerid, inputtext);
				Amessage(string25,1);
				fwrite(Reportlog, string26);
				new string27[128];
				format(string27,sizeof string27, "Jelentésed elküldve.");
				SendClientMessage(playerid,COLOR_YELLOW,string27);
				fclose(Reportlog);
			}
		}
	}
	if(dialogid == fegyver1)
	{
		if(response)
		{
			if(listitem == 0)
	 		{
				GivePlayerWeapon(playerid, 31, 50);
				GivePlayerWeapon(playerid, 29, 60);
				GivePlayerWeapon(playerid, 24, 28);
				csomagvan[playerid] = 1;
			}
			if(listitem == 1)
	 		{
				GivePlayerWeapon(playerid, 31, 50);
				GivePlayerWeapon(playerid, 28, 50);
				GivePlayerWeapon(playerid, 22, 34);
				csomagvan[playerid] = 1;
			}
			if(listitem == 2)
 			{
				GivePlayerWeapon(playerid, 31, 50);
				GivePlayerWeapon(playerid, 32, 50);
				GivePlayerWeapon(playerid, 23, 34);
				csomagvan[playerid] = 1;
			}
			if(listitem == 3)
 			{
				GivePlayerWeapon(playerid, 31, 50);
				GivePlayerWeapon(playerid, 25, 21);
				GivePlayerWeapon(playerid, 24, 28);
				csomagvan[playerid] = 1;
			}
			if(listitem == 4)
		 	{
				GivePlayerWeapon(playerid, 31, 50);
				GivePlayerWeapon(playerid, 26, 8);
				GivePlayerWeapon(playerid, 22, 34);
				csomagvan[playerid] = 1;
			}
			if(listitem == 5)
	 		{
				GivePlayerWeapon(playerid, 31, 50);
				GivePlayerWeapon(playerid, 27, 14);
				GivePlayerWeapon(playerid, 23, 34);
				csomagvan[playerid] = 1;
			}
			if(listitem == 6)
	 		{
				GivePlayerWeapon(playerid, 30, 50);
				GivePlayerWeapon(playerid, 29, 60);
				GivePlayerWeapon(playerid, 24, 28);
				csomagvan[playerid] = 1;
			}
			if(listitem == 7)
			{
				GivePlayerWeapon(playerid, 30, 50);
				GivePlayerWeapon(playerid, 28, 50);
				GivePlayerWeapon(playerid, 22, 34);
				csomagvan[playerid] = 1;
			}
			if(listitem == 8)
			{
   				ShowPlayerDialog(playerid, fegyver2, DIALOG_STYLE_LIST, "Válassz csomagot", "[10]-AK47,Shoti,Dezi\n[11]-AK47,Fűrészelt shoti, Colt45\n[12]-AK47,Automata shoti,Hangtompítás pisztoly\n[13]-Sniper,MP5,Dezi\n[14]-Sniper,UZI,Colt45\n[15]-Sniper,Tec9,Hangtompítás pisztoly\n[16]-Sniper,Shoti,Dezi\n[17]-Sniper,Fűrészelt shoti, Colt45\n-Elozo-", "Kiválaszt", "Kilépés");
			}
		}
	}
	if(dialogid == fegyver2)
	{
		if(response)
		{
			if(listitem == 0)
			{
					GivePlayerWeapon(playerid, 30, 50);
					GivePlayerWeapon(playerid, 25, 21);
					GivePlayerWeapon(playerid, 24, 28);
					csomagvan[playerid] = 1;
			}
			if(listitem == 1)
			{
					GivePlayerWeapon(playerid, 30, 50);
					GivePlayerWeapon(playerid, 26, 8);
					GivePlayerWeapon(playerid, 22, 34);
					csomagvan[playerid] = 1;
			}
			if(listitem == 2)
			{
					GivePlayerWeapon(playerid, 30, 50);
					GivePlayerWeapon(playerid, 27, 14);
					GivePlayerWeapon(playerid, 23, 34);
					csomagvan[playerid] = 1;
			}
			if(listitem == 3)
			{
					GivePlayerWeapon(playerid, 34, 10);
					GivePlayerWeapon(playerid, 29, 50);
					GivePlayerWeapon(playerid, 24, 28);
					csomagvan[playerid] = 1;
			}
			if(listitem == 4)
			{
					GivePlayerWeapon(playerid, 34, 10);
					GivePlayerWeapon(playerid, 28, 50);
					GivePlayerWeapon(playerid, 22, 34);
					csomagvan[playerid] = 1;
			}
			if(listitem == 5)
			{
					GivePlayerWeapon(playerid, 34, 10);
					GivePlayerWeapon(playerid, 32, 50);
					GivePlayerWeapon(playerid, 23, 28);
					csomagvan[playerid] = 1;
			}
			if(listitem == 6)
			{
					GivePlayerWeapon(playerid, 34, 10);
					GivePlayerWeapon(playerid, 25, 21);
					GivePlayerWeapon(playerid, 24, 28);
					csomagvan[playerid] = 1;
			}
			if(listitem == 7)
			{
					GivePlayerWeapon(playerid, 34, 10);
					GivePlayerWeapon(playerid, 26, 8);
					GivePlayerWeapon(playerid, 22, 34);
					csomagvan[playerid] = 1;
			}
			if(listitem == 8)
			{
   				ShowPlayerDialog(playerid, fegyver1, DIALOG_STYLE_LIST, "Válassz csomagot", "[1]-M4,MP5,Dezi\n[2]-M4,UZI,Colt45\n[3]-M4,Tec9,Hangtompítás pisztoly\n[4]-M4,Shoti,Dezi\n[5]-M4,Fűrészelt shoti, Colt45\n[6]-M4,Automata shoti,Hangtompítás pissztoly\n[7]-AK47,MP5,Dezi\n[8]-AK47,UZI,Colt45\n-Következő-", "Kiválaszt", "Kilépés");
			}
		}
	}
	if(dialogid == 15)
	{
		if(response)
		{
		    if(listitem == 0) //jelenlegi zenek
		    {
		        new jzenek[2048] = "";
				for(new i = 0; i<MAX_MUSIC; i++)
				{
					new dbzenek[300];
					format(dbzenek, sizeof dbzenek,"\n%s\n", mInfo[i][Cim]);
					strcat(jzenek, dbzenek);
				}
				ShowPlayerDialog(playerid, 16, DIALOG_STYLE_LIST, "Jelenlegi zenék", jzenek, "Lejátsz", "Vissza");

			}
			if(listitem == 1) //hozzad
			{
				ShowPlayerDialog(playerid, 17, DIALOG_STYLE_INPUT, "Zene címe", "Add meg a zene címét ami max 300 karakter lehet.\nértelmes legyen mert megcsaplak", "Tovább", "Vissza");
			}
			if(listitem == 2) // torol
			{
				new jzenek1[2048] = "";
				for(new i = 0; i<MAX_MUSIC; i++)
				{
					new dbzenek1[300];
					format(dbzenek1, sizeof dbzenek1,"\n%s\n", mInfo[i][Cim]);
					strcat(jzenek1, dbzenek1);
				}
				ShowPlayerDialog(playerid, 19, DIALOG_STYLE_LIST, "Zene törlése", jzenek1, "Töröl", "Vissza");
			}
			if(listitem == 3)
			{
   				StopAudioStreamForPlayer(playerid);
       			new zenetext4[128];
                format(zenetext4, sizeof zenetext4, "Zene leállítva!");
                SendClientMessage(playerid, -1, zenetext4);

			}
		}
	}
	if(dialogid == 16)
	{
	    if(response)
	    {
		    new zeneid = -1;
		    for(new i = 1; i<=MAX_MUSIC; i++)
		    {
		    	if(egyezik(inputtext,mInfo[i][Cim]))
			    {
					zeneid = i;
	    			break;
				}

			}
			if(zeneid != -1)
			{
                PlayAudioStreamForPlayer(playerid, mInfo[zeneid][URL]);
                new zenetext1[128];
                format(zenetext1, sizeof zenetext1, "Lejátszás elkezdve! %s | Leállítani a /dj parancsal tudod",mInfo[zeneid][Cim]);
                SendClientMessage(playerid, -1, zenetext1);
			}
			else SendClientMessage(playerid,-1,"Hiba!");
		}
	}
	if(dialogid == 17)
	{
		if(response)
		{
			if(strlen(inputtext) <= 300)
			{
			    format(zenecime[playerid], 300,inputtext);
			    SendClientMessage(playerid, -1, zenecime[playerid]);
				ShowPlayerDialog(playerid, 18, DIALOG_STYLE_INPUT, "Zene URL linke (.mp3)", "Add meg a zene URL címét. (www.kiwi6.com)","Tovább","Vissza");
			}
		}
	}
	if(dialogid == 18)
	{
		if(response)
		{
            if(strlen(inputtext) <= 1000)
            {
                format(zeneurl[playerid],1000,inputtext);
                SendClientMessage(playerid, -1, zeneurl[playerid]);
                new string50[2048];
                format(string50, sizeof string50, "INSERT INTO zenek(ID, cim, url) VALUES ('', '%s', '%s')",zenecime[playerid], zeneurl[playerid]);
                mysql_tquery(kapcsolat, string50);
                new zenetext2[128];
                format(zenetext2, sizeof zenetext2, "Zene hozzáadva a listához.(%s)",zenecime[playerid]);
                SendClientMessage(playerid, -1, zenetext2);
				mysql_tquery(kapcsolat, "SELECT * FROM zenek", "LoadMusic");
			}
		}
	}
	if(dialogid == 19)
	{
		if(response)
		{
  			new zeneid1 = -1;
		    for(new i = 1; i<=MAX_MUSIC; i++)
		    {
		    	if(egyezik(inputtext,mInfo[i][Cim]))
			    {
					zeneid1 = i;
	    			break;
				}

			}
			if(zeneid1 != -1)
			{
				new string51[2048];
				format(string51, sizeof string51, "DELETE FROM zenek WHERE cim = '%s'", mInfo[zeneid1][Cim]);
				mysql_tquery(kapcsolat, string51);
				format(mInfo[maxmusic][Cim], 300,"");
				format(mInfo[maxmusic][URL], 1000,"");
				mInfo[maxmusic][DBID] = -1;
    			new zenetext3[128];
                format(zenetext3, sizeof zenetext3, "Zene törölve. (%s)",zeneurl[playerid]);
                SendClientMessage(playerid, -1, zenetext3);

			}
			else SendClientMessage(playerid,-1,"Hiba!");
		}
	}
	if(dialogid == 20) // jatekos dj
	{
		if(response)
		{
		    if(listitem == 0) //jelenlegi zenek
		    {
		        new jzenek2[2048] = "";
				for(new i = 0; i<MAX_MUSIC; i++)
				{
					new dbzenek2[300];
					format(dbzenek2, sizeof dbzenek2,"\n%s\n", mInfo[i][Cim]);
					strcat(jzenek2, dbzenek2);
				}
				ShowPlayerDialog(playerid, 16, DIALOG_STYLE_LIST, "Jelenlegi zenék", jzenek2, "Lejátsz", "Vissza");
			}
			if(listitem == 1)
			{
   				StopAudioStreamForPlayer(playerid);
       			new zenetext5[128];
                format(zenetext5, sizeof zenetext5, "Zene leállítva!");
                SendClientMessage(playerid, -1, zenetext5);
			}
		}
	}
	if(dialogid == 23)
	{
		if(response)
		{
		    if(listitem == 0) // mentés
		    {
			    new string52[2048];
				new vehid,vehc1,vehc2,vehmodel;
				new Float: vehx, Float:vehy,Float:vehz,Float:veha;
		 		vehid = GetPlayerVehicleID(playerid);
				vehmodel= GetVehicleModel(vehid);
				GetVehiclePos(vehid, vehx, vehy,vehz);
				GetVehicleZAngle(vehid,  veha);
				if(isnull(vInfo[vehid][tulaj]))
				{
					new randomszam[7];
					format(randomszam, sizeof randomszam, "%c%c%c-%d%d%d",randbetu(), randbetu(), randbetu(), randszam(), randszam(), randszam());
 					SendClientMessage(playerid, COLOR_YELLOW, "Lementetted a kocsit.");
					format(string52, sizeof string52, "INSERT INTO jarmuvek(ID,modelid,vx,vy,vz,va,vcolor1,vcolor2,tulaj,rszam,csapat) VALUES ('', %d, %f, %f, %f, %f, %d, %d, 'Senki','%s','Senki')",vehmodel, vehx,vehy,vehz,veha,vehc1, vehc2,randomszam);
					mysql_tquery(kapcsolat, string52, "idadas", "dd", playerid, vehid);
					acar[vehid] = false;
				}
				else
				{
                    SendClientMessage(playerid, COLOR_ORANGE, "Ez a jármű már le van mentve, használj más opciót a szerkesztésre.");
                    ShowPlayerDialog(playerid, jopciok, DIALOG_STYLE_LIST, "Jármű szerkesztés", "Jármű mentése\nModelID váltás\nSzín változtatás\nTulajdonos megadása\nPozíció mentése\nJármű törlése\nRendszám váltás\nCsapat váltás\nJármű respawnolása\nJármű adatok", "Kiválaszt", "Kilép");
				}
			}
			if(listitem == 1) // modelváltás
			{
			    new j1 = GetPlayerVehicleID(playerid);
				if(!isnull(vInfo[j1][tulaj]))
				{
					ShowPlayerDialog(playerid, 24, DIALOG_STYLE_INPUT, "ModelID váltás", "Adj meg egy ModelID-t(!), majd kattints a 'Mentés' gombra.\n 400 és 611 között add meg!", "Mentés", "Vissza");
				}
				else
				{
                    SendClientMessage(playerid, COLOR_ORANGE, "Ez a jármű nincs lementve, így nem módosítható!");
                    ShowPlayerDialog(playerid, jopciok, DIALOG_STYLE_LIST, "Jármű szerkesztés", "Jármű mentése\nModelID váltás\nSzín változtatás\nTulajdonos megadása\nPozíció mentése\nJármű törlése\nRendszám váltás\nCsapat váltás\nJármű respawnolása\nJármű adatok", "Kiválaszt", "Kilép");
				}
			}
			if(listitem == 2) //szín
			{
			    new j2 = GetPlayerVehicleID(playerid);
				if(!isnull(vInfo[j2][tulaj]))
				{
					ShowPlayerDialog(playerid, 25, DIALOG_STYLE_INPUT,"Szín váltás", "Elsosorban add meg a kocsi elsodleges színét!","Tovább","Vissza");
				}
				else
				{
                    SendClientMessage(playerid, COLOR_ORANGE, "Ez a jármű nincs lementve, így nem módosítható!");
                    ShowPlayerDialog(playerid, jopciok, DIALOG_STYLE_LIST, "Jármű szerkesztés", "Jármű mentése\nModelID váltás\nSzín változtatás\nTulajdonos megadása\nPozíció mentése\nJármű törlése\nRendszám váltás\nCsapat váltás\nJármű respawnolása\nJármű adatok", "Kiválaszt", "Kilép");
				}
			}
			if(listitem == 3) //tualj
			{
			    new j3 = GetPlayerVehicleID(playerid);
				if(!isnull(vInfo[j3][tulaj]))
				{
                	ShowPlayerDialog(playerid, 27, DIALOG_STYLE_INPUT,"Tulajdonos váltás", "FONTOS: Mielőtt tulajt váltassz, gyozöldj meg róla hogy lesz is értelme.\nHa nem vagy biztos abban mit csinálsz egyeztess Bruno Mendez-el!","Mentés","Vissza");
				}
				else
				{
                    SendClientMessage(playerid, COLOR_ORANGE, "Ez a jármű nincs lementve, így nem módosítható!");
                    ShowPlayerDialog(playerid, jopciok, DIALOG_STYLE_LIST, "Jármű szerkesztés", "Jármű mentése\nModelID váltás\nSzín változtatás\nTulajdonos megadása\nPozíció mentése\nJármű törlése\nRendszám váltás\nCsapat váltás\nJármű respawnolása\nJármű adatok", "Kiválaszt", "Kilép");
				}
			}
			if(listitem == 4) //poz
			{
			    new j4 = GetPlayerVehicleID(playerid);
				if(!isnull(vInfo[j4][tulaj]))
				{
				    new string57[2048];
					new vehid2 = GetPlayerVehicleID(playerid);
					new Float: vehx1, Float:vehy1, Float:vehz1, Float:veha1;
					GetVehiclePos(vehid2, Float:vehx1, Float:vehy1, Float:vehz1);
					GetVehicleZAngle(vehid2,  Float:veha1);
					SendClientMessage(playerid, COLOR_YELLOW, "Elmentetted a jármű pozícióját.");
					format(string57, sizeof string57, "UPDATE jarmuvek SET vx = %f,vy = %f, vz = %f, va = %f WHERE ID = %d",vehx1,vehy1,vehz1,veha1, vInfo[vehid2][DBID]);
					mysql_tquery(kapcsolat, string57);
					vInfo[vehid2][vx] = vehx1;
					vInfo[vehid2][vy] = vehy1;
					vInfo[vehid2][vz] = vehz1;
					vInfo[vehid2][va] = veha1;
				}
				else
				{
                    SendClientMessage(playerid, COLOR_ORANGE, "Ez a jármű nincs lementve, így nem módosítható!");
                    ShowPlayerDialog(playerid, jopciok, DIALOG_STYLE_LIST, "Jármű szerkesztés", "Jármű mentése\nModelID váltás\nSzín változtatás\nTulajdonos megadása\nPozíció mentése\nJármű törlése\nRendszám váltás\nCsapat váltás\nJármű respawnolása\nJármű adatok", "Kiválaszt", "Kilép");
				}
			}
			if(listitem == 5) // töröl
			{
			    new j5 = GetPlayerVehicleID(playerid);
				if(!isnull(vInfo[j5][tulaj]))
				{
				    new vehid1 = GetPlayerVehicleID(playerid);
					new string54[1024];
					format(string54, sizeof string54, "DELETE FROM jarmuvek WHERE ID = '%d'",vInfo[vehid1][DBID]);
					mysql_tquery(kapcsolat, string54);
					vInfo[vehid1][DBID] = -1;
			   		vInfo[vehid1][modelid] = -1;
			   		vInfo[vehid1][vx] = -1;
			   		vInfo[vehid1][vy] = -1;
			   		vInfo[vehid1][vz] = -1;
			   		vInfo[vehid1][va] = -1;
					vInfo[vehid1][vcolor1] = -1;
			   		vInfo[vehid1][vcolor2] = -1;
			 		format(vInfo[vehid1][tulaj], 40, "");
			 		SendClientMessage(playerid, COLOR_YELLOW, "Törölted a járművet.");
			 		DestroyVehicle(vehid1);
				}
				else
				{
                    SendClientMessage(playerid, COLOR_ORANGE, "Ez a jármű nincs lementve, így nem módosítható!");
                    ShowPlayerDialog(playerid, jopciok, DIALOG_STYLE_LIST, "Jármű szerkesztés", "Jármű mentése\nModelID váltás\nSzín változtatás\nTulajdonos megadása\nPozíció mentése\nJármű törlése\nRendszám váltás\nCsapat váltás\nJármű respawnolása\nJármű adatok", "Kiválaszt", "Kilép");
				}
			}
			if(listitem == 6) //rendszam
			{
			    new j6 = GetPlayerVehicleID(playerid);
				if(!isnull(vInfo[j6][tulaj]))
				{
					ShowPlayerDialog(playerid, jrszam, DIALOG_STYLE_INPUT, "Rendszám váltás", "Egyedi rendszámot Írd be ide. Maximum 7 karakter lehet!", "Mentés","Vissza");
				}
				else
				{
                    SendClientMessage(playerid, COLOR_ORANGE, "Ez a jármű nincs lementve, így nem módosítható!");
                    ShowPlayerDialog(playerid, jopciok, DIALOG_STYLE_LIST, "Jármű szerkesztés", "Jármű mentése\nModelID váltás\nSzín változtatás\nTulajdonos megadása\nPozíció mentése\nJármű törlése\nRendszám váltás\nCsapat váltás\nJármű respawnolása\nJármű adatok", "Kiválaszt", "Kilép");
				}
			}
			if(listitem == 7) //csapat
			{
			    new j8 = GetPlayerVehicleID(playerid);
				if(!isnull(vInfo[j8][tulaj]))
				{
					ShowPlayerDialog(playerid, jcsapat, DIALOG_STYLE_INPUT, "Csapat váltás", "Írd a mezőbe a csapat nevét, ez maximum 40 karakter lehet!\nHa nem tudod a csapatok  KÓD NEVÉT ezt ne piszkoláld!", "Mentés","Vissza");
				}
				else
				{
                    SendClientMessage(playerid, COLOR_ORANGE, "Ez a jármű nincs lementve, így nem módosítható!");
                    ShowPlayerDialog(playerid, jopciok, DIALOG_STYLE_LIST, "Jármű szerkesztés", "Jármű mentése\nModelID váltás\nSzín változtatás\nTulajdonos megadása\nPozíció mentése\nJármű törlése\nRendszám váltás\nCsapat váltás\nJármű respawnolása\nJármű adatok", "Kiválaszt", "Kilép");
				}
			}
			if(listitem == 8) //respawn
			{
			    new j7 = GetPlayerVehicleID(playerid);
				if(!isnull(vInfo[j7][tulaj]))
				{
					SetVehicleToRespawn(j7);
				}
				else
				{
                    SendClientMessage(playerid, COLOR_ORANGE, "Ez a jármű nincs lementve, így nem módosítható!");
                    ShowPlayerDialog(playerid, jopciok, DIALOG_STYLE_LIST, "Jármű szerkesztés", "Jármű mentése\nModelID váltás\nSzín változtatás\nTulajdonos megadása\nPozíció mentése\nJármű törlése\nRendszám váltás\nCsapat váltás\nJármű respawnolása\nJármű adatok", "Kiválaszt", "Kilép");
				}
			}
			if(listitem == 9) // adatok
			{
				new j8 = GetPlayerVehicleID(playerid);
				if(!isnull(vInfo[j8][tulaj]))
				{
					new jadatoktext[1024];
					format(jadatoktext, sizeof jadatoktext,"Jármű adatok:\n\nDBID: %d | VehidleID: %d | Csapat: %s | Tulajdonos: %s\nSzín: %d / %d | Rendszám: %s\nPozíció: %f(X), %f(Y), %f(Z) | Forgás iránya: %f", vInfo[j8][DBID], j8, vInfo[j8][csapat], vInfo[j8][tulaj],vInfo[j8][vcolor1],vInfo[j8][vcolor2],vInfo[j8][rszam],vInfo[j8][vx],vInfo[j8][vy],vInfo[j8][vz],vInfo[j8][va]);
					ShowPlayerDialog(playerid,41, DIALOG_STYLE_MSGBOX, "Jármű adatok", jadatoktext, "Kilépés","");
				}
				else 
				{
                    SendClientMessage(playerid, COLOR_ORANGE, "Ez a jármű nincs lementve, így nem módosítható!");
                    ShowPlayerDialog(playerid, jopciok, DIALOG_STYLE_LIST, "Jármű szerkesztés", "Jármű mentése\nModelID váltás\nSzín változtatás\nTulajdonos megadása\nPozíció mentése\nJármű törlése\nRendszám váltás\nCsapat váltás\nJármű respawnolása\nJármű adatok", "Kiválaszt", "Kilép");
				}
			}
		}
	}
	if(dialogid == 24)
	{
		if(response)
		{
		    if(IsNumeric(inputtext))
		    {
		        if(strval(inputtext) >= 400 && strval(inputtext) <= 611)
		        {
		            new jelenlegivid = GetPlayerVehicleID(playerid);
					new newmodelid = strval(inputtext);
					new string55[1024];
					format(string55, sizeof string55, "UPDATE jarmuvek SET modelid = '%d' WHERE ID = '%d'",newmodelid, vInfo[jelenlegivid][DBID]);
					mysql_tquery(kapcsolat, string55);
					vInfo[jelenlegivid][modelid] = newmodelid;
					DestroyVehicle(jelenlegivid);
					vInfo[jelenlegivid][vid] = CreateVehicle(vInfo[jelenlegivid][modelid],vInfo[jelenlegivid][vx],vInfo[jelenlegivid][vy],vInfo[jelenlegivid][vz],vInfo[jelenlegivid][va],vInfo[jelenlegivid][vcolor1],vInfo[jelenlegivid][vcolor2], -1);
					SendClientMessage(playerid, -1, "Jármű ModelID-je megváltoztatva");
				}
				else
				{
                	ShowPlayerDialog(playerid, 24, DIALOG_STYLE_INPUT, "ModelID váltás", "Adj meg egy ModelID-t(!), majd kattints a 'Mentés' gombra.\n 400 és 611 között add meg!", "Mentés", "Vissza");
                	SendClientMessage(playerid, COLOR_ORANGE, "Hiba: 400 és 611 között kell lennie a ModelID-nek!");
				}
			}
			else
			{
                ShowPlayerDialog(playerid, 24, DIALOG_STYLE_INPUT, "ModelID váltás", "Adj meg egy ModelID-t(!), majd kattints a 'Mentés' gombra.\n 400 és 611 között add meg!", "Mentés", "Vissza");
                SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Számot kell megadnod!");
			}
		}
	}
	if(dialogid == 25)
	{
		if(response)
		{
  			if(IsNumeric(inputtext))
		    {
      			ujszin1 = strval(inputtext);
         		ShowPlayerDialog(playerid, 26, DIALOG_STYLE_INPUT,"Szín váltás", "Most add meg a kocsi másodlagos színét!","Mentés","Vissza");
			}
			else
			{
                ShowPlayerDialog(playerid, 25, DIALOG_STYLE_INPUT,"Szín váltás", "Elsosorban add meg a kocsi elsodleges színét!","Tovább","Vissza");
                SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Számot kell megadnod!");
			}
		}
	}
	if(dialogid == 26)
	{
		if(response)
		{
  			if(IsNumeric(inputtext))
		    {
      			ujszin2 = strval(inputtext);
      			new szincserekid = GetPlayerVehicleID(playerid);
      			ChangeVehicleColor(szincserekid, ujszin1, ujszin2);
      			vInfo[szincserekid][vcolor1] = ujszin1;
      			vInfo[szincserekid][vcolor2] = ujszin2;
      			ChangeVehicleColor(szincserekid, vInfo[szincserekid][vcolor1], vInfo[szincserekid][vcolor2]);
				new string56[1024];
				format(string56, sizeof string56, "UPDATE jarmuvek SET vcolor1 = '%d',vcolor2 = '%d' WHERE ID = '%d'",ujszin1,ujszin2, vInfo[szincserekid][DBID]);
				mysql_tquery(kapcsolat, string56);
				SendClientMessage(playerid, COLOR_YELLOW, "Jármű színei megváltoztatva.");
			}
			else
			{
                ShowPlayerDialog(playerid, 26, DIALOG_STYLE_INPUT,"Szín váltás", "Most add meg a kocsi másodlagos színét!","Mentés","Vissza");
                SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Számot kell megadnod!");
			}
		}
		else ShowPlayerDialog(playerid, 25, DIALOG_STYLE_INPUT,"Szín váltás", "Elsosorban add meg a kocsi elsodleges színét!","Tovább","Vissza");
	}
	if(dialogid == 27)
	{
		if(response)
		{
		    if(strlen(inputtext)< 40)
		    {
				new string57[1024];
				new tualjvaltid = GetPlayerVehicleID(playerid);
				format(string57, sizeof string57, "UPDATE jarmuvek SET tulaj = '%s' WHERE ID = '%d'", inputtext,vInfo[tualjvaltid][DBID]);
				mysql_tquery(kapcsolat, string57);
				format(vInfo[tualjvaltid][tulaj], 40,inputtext);
				SendClientMessage(playerid, COLOR_YELLOW, "Jármű tulajdonosa megváltoztatva.");
			}
			else
			{
                ShowPlayerDialog(playerid, 27, DIALOG_STYLE_INPUT,"Tualjdonos váltás", "FONTOS: Mielőtt tulajt váltasz, gyozöldj meg róla hogy lesz is értelme.\nHa nem vagy biztos abban mit csinálsz egyeztess Bruno Mendez-el!","Mentés","Vissza");
                SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Maximum 40 karakter lehet!");
			}
		}
	}
	if(dialogid == 38)
	{
		if(response)
		{
		    if(strlen(inputtext) < 7)
		    {
				new string64[1024];
				new rszamj = GetPlayerVehicleID(playerid);
				format(string64, sizeof string64, "UPDATE jarmuvek SET rszam = '%s' WHERE ID = '%d'", inputtext,vInfo[rszamj][DBID]);
				mysql_tquery(kapcsolat, string64);
				format(vInfo[rszamj][rszam], 7,inputtext);
				SendClientMessage(playerid, COLOR_YELLOW, "Jármű rendszáma megváltoztatva.");
				SetVehicleNumberPlate(rszamj, vInfo[rszamj][rszam]);
			}
			else
			{
  				ShowPlayerDialog(playerid, jrszam, DIALOG_STYLE_INPUT, "Rendszám váltás", "Egyedi rendszámot Írd be ide. Maximum 7 karakter lehet!", "Mentés","Vissza");
                SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Maximum 7 karakter lehet!");
			}
		}
	}
	if(dialogid == 40)
	{
		if(response)
		{
		    if(strlen(inputtext) < 40)
		    {
				new string65[1024];
				new rcsapatj = GetPlayerVehicleID(playerid);
				format(string65, sizeof string65, "UPDATE jarmuvek SET csapat = '%s' WHERE ID = '%d'", inputtext,vInfo[rcsapatj][DBID]);
				mysql_tquery(kapcsolat, string65);
				format(vInfo[rcsapatj][csapat], 40,inputtext);
				SendClientMessage(playerid, COLOR_YELLOW, "Jármű csapata megváltoztatva.");
			}
			else
			{
  				ShowPlayerDialog(playerid, jcsapat, DIALOG_STYLE_INPUT, "Csapat váltás", "Írd a mezőbe a csapat nevét, ez maximum 40 karakter lehet!\nHa nem tudod a csapatok  KÓD NEVÉT ezt ne piszkoláld!", "Mentés","Vissza");
                SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Maximum 40 karakter lehet!");
			}
		}
	}
	if(dialogid == 30)
	{
		if(response)
		{
			if(listitem == 0) // szerver neve
			{
				ShowPlayerDialog(playerid, servernev, DIALOG_STYLE_INPUT, "Szerver nevének módosítása", "A szerver neve maximum 30 karakter lehet. \nHa megváltoztatod a szerver nevét, akkor a mostani elfog veszni!", "Mentés", "Vissza");
			}
			if(listitem == 1) // szerver verziója
			{
                ShowPlayerDialog(playerid, 32, DIALOG_STYLE_INPUT, "Szerver verziójának módosítása", "A szerver verziója maximum 10 karakter lehet. \nHa megváltoztatod a szerver verzióját, akkor a mostani elfog veszni!", "Mentés", "Vissza");
			}
			if(listitem == 2) // szerver jelszo
			{
                ShowPlayerDialog(playerid, 35, DIALOG_STYLE_INPUT, "Szerver jelszavának módosítása", "A szerver jelszava maximum 30 karakter lehet. \nHa megváltoztatod a jelszavát, akkor a mostani elfog veszni!\nHa nem akarsz a szerveren jelszót írj be egy '-1'-est!\n FONTOS: Ha jelszót akarsz levenni a beírt '-1' után a szerver újraindítást igényel!!!", "Mentés", "Vissza");
			}
			if(listitem == 3) // szerver oldal
			{
                ShowPlayerDialog(playerid, 33, DIALOG_STYLE_INPUT, "Szerver WebURL-jönnek módosítása", "A szerver URL-je maximum 30 karakter lehet. \nHa megváltoztatod a szerver URL-ját, akkor a mostani elfog veszni!", "Mentés", "Vissza");
			}
			if(listitem == 4) // szerver sql
			{
                SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ez a funkció nem érhető el!");
			}
			if(listitem == 5) // szerver resi
			{
                ShowPlayerDialog(playerid, 36, DIALOG_STYLE_INPUT, "Szerver újraindítása", "Biztosan újra akarod indítani a szervert? Nem fogod tudni leállítani!\n\nHa így döntöttél hogy újraindítod, másodpercben add meg a visszaszámlálást.", "újraindít", "Vissza");
			}
			if(listitem == 6) // szerver stop
			{

			}
		}
	}
	if(dialogid == 31)
	{
		if(response)
		{
			if(strlen(inputtext) <= 30)
			{
				new string60[1024];
				new sname[30];
				format(string60, sizeof string60, "UPDATE server SET Nev = '%s' WHERE ID = 1",inputtext);
				mysql_tquery(kapcsolat, string60);
				format(sname, sizeof sname, inputtext);
				format(string60, sizeof string60, "hostname %s", sname);
				SendRconCommand(string60);
				format(string60, sizeof string60, "Megváltoztattad a szerver nevét erre: %s", sname);
				SendClientMessage(playerid, COLOR_YELLOW, string60);
				format(string60, sizeof string60, "[AdmCmd] %s %s megváltoztatta a szerver nevét.(%s)",alevel[pInfo[playerid][Adminszint]], pname(playerid),sname);
				Amessage(string60,1);
			}
		}
		ShowPlayerDialog(playerid, serveropc, DIALOG_STYLE_LIST, "Szerver konfigurálása", "Szerver neve\nSzerver verziója\nSzerver jelszava\nSzerver weboldala\nSQL kapcsolatok\nSzerver újraindítása\nSzerver leállítása", "Kiválaszt", "Mégse");
	}
	if(dialogid == 32)
	{
		if(response)
		{
			if(strlen(inputtext) <= 10)
			{
				new string61[1024];
				new vername[10];
				format(string61, sizeof string61, "UPDATE server SET Verzio = '%s' WHERE ID = 1",inputtext);
				mysql_tquery(kapcsolat, string61);
				format(vername, sizeof vername, inputtext);
				format(string61, sizeof string61, "gamemodetext %s", vername);
				SendRconCommand(string61);
				format(string61, sizeof string61, "Megváltoztattad a szerver verzióját erre: %s", vername);
				SendClientMessage(playerid, COLOR_YELLOW, string61);
				format(string61, sizeof string61, "[AdmCmd] %s %s megváltoztatta a szerver verzióját.(%s)",alevel[pInfo[playerid][Adminszint]], pname(playerid),vername);
				Amessage(string61,1);
			}
		}
		ShowPlayerDialog(playerid, serveropc, DIALOG_STYLE_LIST, "Szerver konfigurálása", "Szerver neve\nSzerver verziója\nSzerver jelszava\nSzerver weboldala\nSQL kapcsolatok\nSzerver újraindítása\nSzerver leállítása", "Kiválaszt", "Mégse");
	}
	if(dialogid == 35) // jelszo
	{
		if(response)
		{
			if(strlen(inputtext) <= 30)
			{
				new string62[1024];
				new passname[30];
			    if(egyezik(inputtext, "-1"))
				{
                    format(string62, sizeof string62, "UPDATE server SET Jelszo = '""' WHERE ID = 1");
					mysql_tquery(kapcsolat, string62);
					format(string62, sizeof string62, "Levetted a szerverrol a jelszót. Restart szükséges!");
					SendClientMessage(playerid, COLOR_YELLOW, string62);
					format(string62, sizeof string62, "[AdmCmd] %s %s levette a szerverrol a jelszót.",alevel[pInfo[playerid][Adminszint]], pname(playerid));
					Amessage(string62,1);
				}
				else
				{
					format(string62, sizeof string62, "UPDATE server SET Jelszo = '%s' WHERE ID = 1",inputtext);
					mysql_tquery(kapcsolat, string62);
					format(passname, sizeof passname, inputtext);
					format(string62, sizeof string62, "password %s", passname);
					SendRconCommand(string62);
					format(string62, sizeof string62, "Jelszó megváltoztatva erre: %s",passname);
					SendClientMessage(playerid, COLOR_YELLOW, string62);
					format(string62, sizeof string62, "[AdmCmd] %s %s megváltoztatta a szerver jelszavát.",alevel[pInfo[playerid][Adminszint]], pname(playerid));
					Amessage(string62,1);
				}
			}
		}
		ShowPlayerDialog(playerid, serveropc, DIALOG_STYLE_LIST, "Szerver konfigurálása", "Szerver neve\nSzerver verziója\nSzerver jelszava\nSzerver weboldala\nSQL kapcsolatok\nSzerver újraindítása\nSzerver leállítása", "Kiválaszt", "Mégse");
	}
	if(dialogid == 33) // web
	{
		if(response)
		{
			if(strlen(inputtext) <= 30)
			{
				new string63[1024];
				new webname[30];
				format(string63, sizeof string63, "UPDATE server SET Oldal = '%s' WHERE ID = 1",inputtext);
				mysql_tquery(kapcsolat, string63);
				format(webname, sizeof webname, inputtext);
				format(string63, sizeof string63, "weburl %s", webname);
				SendRconCommand(string63);
				format(string63, sizeof string63, "WebURL megváltoztatva erre: %s",webname);
				SendClientMessage(playerid, COLOR_YELLOW, string63);
				format(string63, sizeof string63, "[AdmCmd] %s %s megváltoztatta a szerver WebURL-ját.(%s)",alevel[pInfo[playerid][Adminszint]], pname(playerid),webname);
				Amessage(string63,1);
			}
		}
		ShowPlayerDialog(playerid, serveropc, DIALOG_STYLE_LIST, "Szerver konfigurálása", "Szerver neve\nSzerver verziója\nSzerver jelszava\nSzerver weboldala\nSQL kapcsolatok\nSzerver újraindítása\nSzerver leállítása", "Kiválaszt", "Mégse");
	}
	if(dialogid == 36) // resi
	{
		if(response)
		{
  			if(IsNumeric(inputtext))
		    {
				return cmd_restart(playerid, inputtext);
			}
			else
			{
                SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Számot kell megadnod!");
			}

		}
		ShowPlayerDialog(playerid, serveropc, DIALOG_STYLE_LIST, "Szerver konfigurálása", "Szerver neve\nSzerver verziója\nSzerver jelszava\nSzerver weboldala\nSQL kapcsolatok\nSzerver újraindítása\nSzerver leállítása", "Kiválaszt", "Mégse");
	}
	if(dialogid == 42)
	{
		if(listitem == 0) // csapat
		{
			new csapatkocsi[1024];
			format(csapatkocsi, sizeof csapatkocsi,"Csapatkocsi lementése(leírás):\n\n Elsősorban lekell menteni a kocsit, majd megfelelő szín, model választás.\nEzek után a Tulajdonost átkell írni 'Senki'-re, és a Csapatot pedig az adott csapat szkriptbeli megnevezésre!\n\nCivil:\t\t'CIVIL'\nRendőr:\t'POLICE'\nGroveStreet:\t'GROVE_STREET'\nBallas:\t\t'EAST_SIDE_BALLAS'\nAmarillosXIII:\t'AMARILLOS_XIII'\nVLA:\t\t'VARIOS_LOS_AZTECAS'\nWhite K. MC:\t'WHITE_KNIGHTS_MC");
			ShowPlayerDialog(playerid, 43,DIALOG_STYLE_MSGBOX, "Csapat kocsi", csapatkocsi, "Vissza","");
		}
		if(listitem == 1) // tulajdoni
		{
			new tulajkocsi[1024];
			format(tulajkocsi, sizeof tulajkocsi,"Tulajdonosi kocsi lementése(leírás):\n\n Elsősorban lekell menteni a kocsit, majd megfelelő szín, model választás.\nEzek után a Tulajdonost átkell írni a saját nevedre(xy_xy) és a Csapatot pedig 'Senki'-re");
			ShowPlayerDialog(playerid, 44,DIALOG_STYLE_MSGBOX, "Tulajdonos kocsi", tulajkocsi, "Vissza","");
		}
		if(listitem == 2) // civilm
		{
			new civilm[1024];
			format(civilm, sizeof civilm,"Civil munkajármű lementése(leírás):\n\n Elsősorban lekell menteni a kocsit, majd megfelelő szín, model választás.\nEzek után a Tulajdonost átkell írni a munka szkriptbeli nevére, és a Csapatot pedig 'Legál'-ra.\n\nKamionos munka:\t'Truckjob'");
			ShowPlayerDialog(playerid, 45,DIALOG_STYLE_MSGBOX, "Civil munkajármű", civilm, "Vissza","");
		}
		if(listitem == 3) // illegálm
		{
			new illegalm[1024];
			format(illegalm, sizeof illegalm,"Illegális munkajármű lementése(leírás):\n\n Elsősorban lekell menteni a kocsit, majd megfelelő szín, model választás.\nEzek után a Tulajdonost átkell írni a munka szkriptbeli nevére, és a Csapatot pedig 'Illegál'-ra.\n\nBunker munka:\t'Bunkerjob'");
			ShowPlayerDialog(playerid, 46,DIALOG_STYLE_MSGBOX, "Civil munkajármű", illegalm, "Vissza","");
		}
	}
	if(dialogid == 47)
	{
	    if(response)
	    {
		    for(new i = 0; i<MAX_PLAYERS; i++)
	     	{
	      		if(Belepve[i] == true)
	        	{
	        		switch(listitem)
	        		{
			        	case 0 :
						{
							 SetWeather(0);
						}
			  			case 1:
						{
							SetWeather(1);
						}
						case 2:
						{
							SetWeather(8);
						}
						case 3:
					 	{
							SetWeather(9);
						}
						case 4:
						{
                            SetWeather(19);
						}
						case 5:
						{
                            SetWeather(20);
						}
						case 6:
						{
							SetWeather(16);
						}
						case 7:
						{
							SetWeather(2009);
						}
						case 8:
						{
							SetWeather(32);
						}
					}
				}
			}
		}
    }
    if(dialogid == 48)
	{
		if(response)
		{
			switch(listitem)
 			{
				case 0:
				{
                     SetWorldTime(0);
				}
 				case 1:
				{
				     SetWorldTime(1);
				}
				case 2:
				{
				     SetWorldTime(2);
				}
				case 3:
		 		{
				     SetWorldTime(3);
				}
				case 4:
				{
				     SetWorldTime(4);
				}
				case 5:
				{
				     SetWorldTime(5);
				}
				case 6:
				{
				     SetWorldTime(6);
				}
				case 7:
				{
				     SetWorldTime(7);
				}
				case 8:
				{
				     SetWorldTime(8);
				}
 				case 9:
				{
				     SetWorldTime(9);
				}
 				case 10:
				{
				     SetWorldTime(10);
				}
				case 11:
				{
				     SetWorldTime(11);
				}
				case 12:
		 		{
				     SetWorldTime(12);
				}
				case 13:
				{
				     SetWorldTime(13);
				}
				case 14:
				{
				     SetWorldTime(14);
				}
				case 15:
				{
				     SetWorldTime(15);
				}
				case 16:
				{
				     SetWorldTime(16);
				}
				case 17:
				{
				     SetWorldTime(17);
				}
 				case 18:
				{
				     SetWorldTime(18);
				}
 				case 19:
				{
				     SetWorldTime(19);
				}
				case 20:
				{
				     SetWorldTime(20);
				}
				case 21:
		 		{
				     SetWorldTime(21);
				}
				case 22:
				{
				     SetWorldTime(22);
				}
				case 23:
				{
				    SetWorldTime(23);
				}
			}
		}
    }
    if(dialogid == 49) //eladóház
    {
		if(response)
		{
			if(listitem == 0)
			{
				return cmd_spec1(playerid);
			}
		}
		else
		{
		    hol[playerid] = 0;
		    melyik[playerid] = 0;
		}
	}
	if(dialogid == 50) //eladó admin
 	{
		if(response)
		{
			if(listitem == 0)
			{
                return cmd_spec1(playerid);
			}
			if(listitem == 1)
			{
			    ShowPlayerDialog(playerid, 54, DIALOG_STYLE_INPUT, "ár beállítása", "Add meg a ház új árát.", "Változtat", "Vissza");
			}
			if(listitem == 2)
			{
			    new izem[128];
			    format(izem, sizeof izem, "Add meg a ház új tulajdonosát.\nEz azt eredményezni hogy a ház az adott illető nevére kerül, és nem lesz többé eladó.\nA tulajdonos neve ilyen legyen: Kis_Bela");
                ShowPlayerDialog(playerid, 55, DIALOG_STYLE_INPUT, "Tulajdonos megadása", izem, "Változtat", "Vissza");
			}

		}
		else
		{
		    hol[playerid] = 0;
		    melyik[playerid] = 0;
		}
	}
	if(dialogid == 51) //hazove
	{
		if(response)
		{
			if(listitem == 0) //bemegy
			{
				return cmd_spec2(playerid);
			}
			if(listitem == 1) //kinyit
			{
				return cmd_spec4(playerid);
			}
			if(listitem == 2) //bezar
			{
                return cmd_spec3(playerid);
			}
   			if(listitem == 3) //elad
   			{
				ShowPlayerDialog(playerid, kinek, DIALOG_STYLE_LIST, "Kinek szeretnéd eladni ezt a házat?", "Államnak\nMás játékosnak", "Kiválaszt", "Mégse");
			}
		}
		else
		{
		    hol[playerid] = 0;
		    melyik[playerid] = 0;
		}
	}
	if(dialogid == 52) //haznemo
	{
		if(response)
		{
			if(listitem == 0) //bemegy
			{
				return cmd_spec2(playerid);
			}
		}
		else
		{
		    hol[playerid] = 0;
		    melyik[playerid] = 0;
		}
	}
	if(dialogid == 53) //megveveadminop
	{
		if(response)
		{
			if(listitem == 0) //bemegy
			{
				return cmd_spec2(playerid);
			}
			if(listitem == 1) //kinyit
			{
				return cmd_spec4(playerid);
			}
			if(listitem == 2) //bezar
			{
                return cmd_spec3(playerid);
			}
   			if(listitem == 3) //tulaj vált
   			{

			}
		}
		else
		{
		    hol[playerid] = 0;
		    melyik[playerid] = 0;
		}
	}
	if(dialogid == 54)
	{
	    if(response)
	    {
	        if(IsNumeric(inputtext))
	        {
				if(strval(inputtext) != 0)
				{
					new hquery2[128];
					new ujtxt3[128];
					format(hquery2, sizeof hquery2, "UPDATE hazak SET Ar = %d WHERE ID = %d",strval(inputtext), hInfo[melyik[playerid]][DBID]);
					mysql_tquery(kapcsolat, hquery2);
					hInfo[melyik[playerid]][Ar] = strval(inputtext);
					format(ujtxt3, sizeof ujtxt3, "Ár: %d BitCoin",strval(inputtext));
					Update3DTextLabelText(hInfo[melyik[playerid]][htext3],-1, ujtxt3);
					SendClientMessage(playerid, -1, "A ház ára megváltoztatva!");
					hol[playerid] = 0;
					melyik[playerid] = 0;
					
				}
				else
				{
    				new ntartalom1[128];
				    new nfejlec1[128];
		  			format(ntartalom1, sizeof ntartalom1, "Megvásárol(%d)\nár beállítása\nTulajdonos megadása",hInfo[melyik[playerid]][Ar]);
		     		format(nfejlec1, sizeof nfejlec1, "ID: %d | Tulajdonos: %s", hInfo[melyik[playerid]][IGID], hInfo[melyik[playerid]][Tulaj]);
		     		ShowPlayerDialog(playerid, ahaze, DIALOG_STYLE_LIST, nfejlec1, ntartalom1, "Kiválaszt", "Mégse");
                    SendClientMessage(playerid, COLOR_ORANGE, "Hiba: 0-t nem adhatsz meg, használd a 'Tulajdonos megadása' opciót!");
				}
			}
			else
			{
				new ntartalom2[128];
   				new nfejlec2[128];
				format(ntartalom2, sizeof ntartalom2, "Megvásárol(%d)\nár beállítása\nTulajdonos megadása",hInfo[melyik[playerid]][Ar]);
     			format(nfejlec2, sizeof nfejlec2, "ID: %d | Tulajdonos: %s", hInfo[melyik[playerid]][IGID], hInfo[melyik[playerid]][Tulaj]);
     			ShowPlayerDialog(playerid, ahaze, DIALOG_STYLE_LIST, nfejlec2, ntartalom2, "Kiválaszt", "Mégse");
                SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Számot kell megadni!");
			}
		}
		else
		{
		    new ntartalom[128];
		    new nfejlec[128];
  			format(ntartalom, sizeof ntartalom, "Megvásárol(%d)\nár beállítása\nTulajdonos megadása",hInfo[melyik[playerid]][Ar]);
     		format(nfejlec, sizeof nfejlec, "ID: %d | Tulajdonos: %s", hInfo[melyik[playerid]][IGID], hInfo[melyik[playerid]][Tulaj]);
     		ShowPlayerDialog(playerid, ahaze, DIALOG_STYLE_LIST, nfejlec, ntartalom, "Kiválaszt", "Mégse");
		}
	}
	if(dialogid == 55)
	{
		if(response)
		{
			if(strlen(inputtext) < 40)
			{
			    if(!egyezik(inputtext, "Senki"))
			    {
   					new hquery3[128];
   					new ujtxt4[128];
   					new ujtxt5[128];
					format(hquery3, sizeof hquery3, "UPDATE hazak SET Tulaj = '%s' WHERE ID = %d", inputtext, hInfo[melyik[playerid]][DBID]);
					mysql_tquery(kapcsolat, hquery3);
					format(hInfo[melyik[playerid]][Tulaj], 40, inputtext);
					hInfo[melyik[playerid]][Ar] = 0;
					hInfo[melyik[playerid]][Status] = 0;
					SendClientMessage(playerid, -1, "A ház új tulajdonosa megadva.");
					format(ujtxt4, sizeof ujtxt4, "Állapot: %s", (hInfo[melyik[playerid]][Status] == 0) ? ("Nyitva") : ("Zárva"));
					format(ujtxt5, sizeof ujtxt5, "Tulajdonos: %s", pname(playerid));
					Update3DTextLabelText(hInfo[melyik[playerid]][htext1],-1, ujtxt4);
					Update3DTextLabelText(hInfo[melyik[playerid]][htext2],-1, ujtxt5);
					Update3DTextLabelText(hInfo[melyik[playerid]][htext3],-1, "");
					hol[playerid] = 0;
					melyik[playerid] = 0;
					
				}
				else
				{
				    new hquery4[128];
				    format(hquery4, sizeof hquery4, "UPDATE hazak SET Tulaj = 'Senki' WHERE ID = %d", inputtext, hInfo[melyik[playerid]][DBID]);
   					mysql_tquery(kapcsolat, hquery4);
                    SendClientMessage(playerid, -1, "A ház megvehetőre lett állítva, ára alapértékre(500) lett állítva.");
					hInfo[melyik[playerid]][Ar] = 500;
					format(hInfo[melyik[playerid]][Tulaj], 40, "Senki");
					Update3DTextLabelText(hInfo[melyik[playerid]][htext1],-1, "Állapot: Eladó");
					Update3DTextLabelText(hInfo[melyik[playerid]][htext2],-1, "Tulajdonos: Senki");
					Update3DTextLabelText(hInfo[melyik[playerid]][htext3],-1, "Ár: 500 BitCoin");
					hol[playerid] = 0;
					melyik[playerid] = 0;
				}
			}
			else
   			{
				new ntartalom4[128];
			    new nfejlec4[128];
				format(ntartalom4, sizeof ntartalom4, "Megvásárol(%d)\nár beállítása\nTulajdonos megadása",hInfo[melyik[playerid]][Ar]);
	    		format(nfejlec4, sizeof nfejlec4, "ID: %d | Tulajdonos: %s", hInfo[melyik[playerid]][IGID], hInfo[melyik[playerid]][Tulaj]);
	    		ShowPlayerDialog(playerid, ahaze, DIALOG_STYLE_LIST, nfejlec4, ntartalom4, "Kiválaszt", "Mégse");
	      		SendClientMessage(playerid, COLOR_ORANGE, "Hiba: 40 karakternél nem lehet több a név!");
			}
		}
		else
		{
  			new ntartalom3[128];
		    new nfejlec3[128];
  			format(ntartalom3, sizeof ntartalom3, "Megvásárol(%d)\nár beállítása\nTulajdonos megadása",hInfo[melyik[playerid]][Ar]);
     		format(nfejlec3, sizeof nfejlec3, "ID: %d | Tulajdonos: %s", hInfo[melyik[playerid]][IGID], hInfo[melyik[playerid]][Tulaj]);
     		ShowPlayerDialog(playerid, ahaze, DIALOG_STYLE_LIST, nfejlec3, ntartalom3, "Kiválaszt", "Mégse");
		}
	}
	if(dialogid == 56)
	{
		if(response)
		{
			if(listitem == 0) //állam
			{

			}
			if(listitem == 1) // más
			{

			}
		}
		else
		{
		    new nfejlec5[128];
		    format(nfejlec5, sizeof nfejlec5, "ID: %d | Tulajdonos: %s", hInfo[melyik[playerid]][IGID], hInfo[melyik[playerid]][Tulaj]);
			ShowPlayerDialog(playerid, hazove, DIALOG_STYLE_LIST, nfejlec5, "Bemegy\nKinyit\nBezár\nElad", "Kiválaszt", "Mégse");
		}
	}
	return 1;
}

CMD:spec1(playerid)
{
	new hquery1[256];
	new ujtxt1[128];
	new ujtxt2[128];
	new levon;
	levon = hInfo[melyik[playerid]][Ar];
	if(pInfo[playerid][Penz] > levon)
	{
        format(hquery1, sizeof hquery1, "UPDATE hazak SET Ar = 0, Tulaj = '%s' WHERE ID = %d",pname(playerid), hInfo[melyik[playerid]][DBID]);
		mysql_tquery(kapcsolat, hquery1);
		GivePenz(playerid, -levon);
		hInfo[melyik[playerid]][Ar] = 0;
		hInfo[melyik[playerid]][Status] = 0;
		format(hInfo[melyik[playerid]][Tulaj], 40, pname(playerid));
		format(ujtxt1, sizeof ujtxt1, "Állapot: %s", (hInfo[melyik[playerid]][Status] == 0) ? ("Nyitva") : ("Zárva"));
		format(ujtxt2, sizeof ujtxt2, "Tulajdonos: %s", pname(playerid));
		Update3DTextLabelText(hInfo[melyik[playerid]][htext1],-1, ujtxt1);
		Update3DTextLabelText(hInfo[melyik[playerid]][htext2],-1, ujtxt2);
		Update3DTextLabelText(hInfo[melyik[playerid]][htext3],-1, "");
		SendClientMessage(playerid, -1, "Sikeresen megvetted a házat!");
		hol[playerid] = 0;
		melyik[playerid] = 0;
	}
	else SendClientMessage(playerid, COLOR_ORANGE, "Nincs elég pénzed a ház megvásárlásához!");
	return 1;
}

CMD:spec2(playerid)
{
	if(hInfo[melyik[playerid]][Status] == 0)
	{
		SetPlayerPos(playerid, hInfo[melyik[playerid]][beX], hInfo[melyik[playerid]][beY], hInfo[melyik[playerid]][beZ]);
		SetPlayerInterior(playerid,hInfo[melyik[playerid]][InteriorID]);
		SetPlayerVirtualWorld(playerid, hInfo[melyik[playerid]][DBID]);
		cmd_me(playerid, "bement egy házba.");
		hol[playerid] = 0;
	}
	else SendClientMessage(playerid, -1, " A ház bevan zárva!");
	return 1;
}

CMD:spec3(playerid) //bezár
{
	if(hInfo[melyik[playerid]][Status] == 0)
	{
	    hInfo[melyik[playerid]][Status] = 1;
	   	Update3DTextLabelText(hInfo[melyik[playerid]][htext1],-1, "Állapot: Zárva");
		cmd_me(playerid, "bezár egy házat.");
		hol[playerid] = 0;
		melyik[playerid] = 0;
	}
	else SendClientMessage(playerid, -1, " A ház már bevan zárva!");
	return 1;
}

CMD:spec4(playerid) //kinyit
{
	if(hInfo[melyik[playerid]][Status] == 1)
	{
	    hInfo[melyik[playerid]][Status] = 0;
	   	Update3DTextLabelText(hInfo[melyik[playerid]][htext1],-1, "Állapot: Nyitva");
		cmd_me(playerid, "kinyit egy házat.");
		hol[playerid] = 0;
		melyik[playerid] = 0;
	}
	else SendClientMessage(playerid, -1, " A ház már kivan nyitva!");
	return 1;
}

/*
#define haze 49
#define ahaze 50
#define hazove 51
#define haznemo 52
#define ahaz 53

			{
			    if(hInfo[maxhouses][Status] == 1)
			    {
                    format(text1, sizeof text1, "Állapot: Zárva");
				}
				else
				{
                    format(text1, sizeof text1, "Állapot: Nyitva");
				}
				new tulajstr1[128];
				format(tulajstr1, sizeof tulajstr1, hInfo[maxhouses][Tulaj]);
	            format(text2, sizeof text2, "Tulajdonos: %s", tulajstr1);
			}
			hInfo[maxhouses][htext1] = Create3DTextLabel(text1, -1,hInfo[maxhouses][pX],hInfo[maxhouses][pY],hInfo[maxhouses][pZ]+0.2,10.0,0,0); //állapot
			hInfo[maxhouses][htext2] = Create3DTextLabel(text2, -1,hInfo[maxhouses][pX],hInfo[maxhouses][pY],hInfo[maxhouses][pZ],10.0,0,0); //Tulaj
			hInfo[maxhouses][htext3] = Create3DTextLabel(text3, -1,hInfo[maxhouses][pX],hInfo[maxhouses][pY],hInfo[maxhouses][pZ]-0.2,10.0,0,0); //ár
*/

stock IsNumeric(string[])
{
        for (new i = 0, j = strlen(string); i < j; i++)
        {
                if (string[i] > '9' || string[i] < '0') return 0;
        }
        return 1;
}


public OnPlayerClickPlayer(playerid, clickedplayerid, source)
{
	if(pInfo[playerid][Adminszint] >= 1)
	{
		    if(!IsPlayerConnected(clickedplayerid)) return SendClientMessage(playerid, COLOR_ORANGE, "A játékos nem elérhető!");

			if(GetPlayerVehicleID(clickedplayerid) > 0)
	  		{
				TogglePlayerSpectating(playerid, 1);
	  			PlayerSpectateVehicle(playerid, GetPlayerVehicleID(clickedplayerid));
	    	}
			else
			{
	  			TogglePlayerSpectating(playerid, 1);
	 			PlayerSpectatePlayer(playerid, clickedplayerid);
			}

			SendClientMessage(playerid, -1, "Megfigyelés bekapcsolva!");
			new uzenet1[128];
			format(uzenet1, sizeof uzenet1, "[AdmCmd] %s %s megfigyelés alá vette %s-t.", pname(playerid),alevel[pInfo[playerid][Adminszint]],pname(clickedplayerid));
			Amessage(uzenet1,1);
			SetPlayerInterior(playerid, GetPlayerInterior(clickedplayerid));
			SetPlayerVirtualWorld(playerid, GetPlayerVirtualWorld(clickedplayerid));
	}
	return 1;
}

public OnPlayerClickMap(playerid, Float:fX, Float:fY, Float:fZ)
{
	if(maptele[playerid] == true)
	{
    	SetPlayerPos(playerid, fX, fY, fZ);
	}
    return 1;
}


public OnPlayerTakeDamage(playerid, issuerid, Float: amount, weaponid, bodypart)
{
	if(!IsPlayerNPC(playerid))
	{
		if(Belepve[playerid] == true)
		{
		    if(aduty[playerid] == false)
		    {
				new Float:phealth;
				new wname[32];
				GetWeaponName(weaponid,wname,sizeof(wname));
				new Float:x, Float:y, Float:z;
				GetPlayerPos(playerid,x,y,z);
			    if(weaponid == 0 && issuerid != INVALID_PLAYER_ID)
			    {
					if(!egyezik(team[playerid],"CIVIL"))
					{
		            	switch(random(10))
						{
							case 0:
							{
								GetPlayerHealth(playerid, phealth);
								SetPlayerHealth(playerid, phealth - 10.0);
								cmd_me(playerid,"behúz egyet valakinek.");
							}
							case 1:
							{
								GetPlayerHealth(playerid, phealth);
								SetPlayerHealth(playerid, phealth - 10.0);
								cmd_me(playerid,"gyomorszájba vág valakit.");
							}
							case 2:
							{
								GetPlayerHealth(playerid, phealth);
								SetPlayerHealth(playerid, phealth - 10.0);
								cmd_me(playerid,"megfejel valakit.");
							}
							case 3:
							{

							}
							case 4:
							{

							}
							case 5:
							{

							}
							case 6:
							{

							}
							case 7:
							{

							}
							case 8:
							{

							}
							case 9:
							{

							}
						}
					}
					else
					{
						SetPlayerHealth(playerid, 100);
						GameTextForPlayer(issuerid, "Civilt még kézzel se akarj megölni!",1000,5);
					}
				}
				if(weaponid >= 22 && weaponid <= 34 &&  issuerid != INVALID_PLAYER_ID)
				{
					if(!egyezik(team[playerid],"CIVIL"))
			 		{
						if(bodypart == 3) //Mellkaslövés
						{
								SendClientMessage(playerid,COLOR_ORANGE,"Meglőtték a mellkasod!");
								SetPlayerDrunkLevel(playerid,2500); //Szédülés
								SetTimerEx("DrunkOff",120000,false,"d",playerid);
								GetPlayerHealth(playerid, phealth);
								SetPlayerHealth(playerid, phealth - 35.0);
								cmd_me(playerid,"golyót kapott a mellkasába.");
						}
						if(bodypart == 4) //Haslövés
						{
								SendClientMessage(playerid,COLOR_ORANGE,"Meglőtték a hasad!");
								SetPlayerDrunkLevel(playerid,2500);
								SetTimerEx("DrunkOff",120000,false,"d",playerid);
								GetPlayerHealth(playerid, phealth);
								SetPlayerHealth(playerid, phealth - 25.0);
								cmd_me(playerid,"golyót kapott a hasába.");
						}
						if(bodypart == 5) //Bal kéz
						{
								SendClientMessage(playerid,COLOR_ORANGE,"Meglőtték a bal kezed!");
								SetPlayerDrunkLevel(playerid,2500);
								SetTimerEx("DrunkOff",120000,false,"d",playerid);
								GetPlayerHealth(playerid, phealth);
								SetPlayerHealth(playerid, phealth - 15.0);
								Kezenlove[playerid] = true;
								cmd_me(playerid,"golyót kapott a bal kezébe.");
						}
						if(bodypart == 6) //Jobb kéz
						{
								SendClientMessage(playerid,COLOR_ORANGE,"Meglőtték a jobb kezed!");
								SetPlayerDrunkLevel(playerid,2500);
								SetTimerEx("DrunkOff",120000,false,"d",playerid);
								GetPlayerHealth(playerid, phealth);
								SetPlayerHealth(playerid, phealth - 15.0);
								Kezenlove[playerid] = true;
								cmd_me(playerid,"golyót kapott a jobb kezébe.");
						}
						if(bodypart == 7) //Bal láblovés + Anim
						{
						        SendClientMessage(playerid,COLOR_ORANGE,"Meglőtték a bal lábad!");
						        SetPlayerDrunkLevel(playerid,2500);
						        SetTimerEx("DrunkOff",120000,false,"d",playerid);
								GetPlayerHealth(playerid, phealth);
								SetPlayerHealth(playerid, phealth - 20.0);
						        cmd_me(playerid,"golyót kapott a bal lábába.");
					         	ApplyAnimation(playerid, "SWEET", "Sweet_injuredloop", 4.1, 0, 1, 1, 1, 0, 1);
					         	Animban[playerid] = true;
					         	SendClientMessage(playerid,COLOR_ORANGE,"Meglőtték a bal lábad így összeestél!");
						}
						if(bodypart == 8) //Jobb láblovés + Anim
						{
						        SendClientMessage(playerid,COLOR_ORANGE,"Meglőtték a jobb lábad!");
						        SetPlayerDrunkLevel(playerid,2500);
						        SetTimerEx("DrunkOff",120000,false,"d",playerid);
								GetPlayerHealth(playerid, phealth);
								SetPlayerHealth(playerid, phealth - 20.0);
						        cmd_me(playerid,"golyót kapott a jobb lábába.");
					         	ApplyAnimation(playerid, "SWEET", "Sweet_injuredloop", 4.1, 0, 1, 1, 1, 0, 1);
					         	Animban[playerid] = true;
					         	SendClientMessage(playerid,COLOR_ORANGE,"Meglőtték a jobb lábad így összeestél!");
						}
						if(bodypart == 9) //Fejlövés (Azonnal megdöglik)
						{
							    SetPlayerHealth(playerid,0);
							    cmd_me(playerid,"golyót kapott a fejébe.");
							    SendClientMessage(playerid,COLOR_ORANGE,"Fejbelottek, így meghaltál!");
								PlayAudioStreamForPlayer(issuerid,"http://k003.kiwi6.com/hotlink/a7vwn9xdog/CS-GO_Sound_effect_-_Standart_Headshot.mp3");
								PlayAudioStreamForPlayer(playerid,"http://k003.kiwi6.com/hotlink/a7vwn9xdog/CS-GO_Sound_effect_-_Standart_Headshot.mp3");
						}
					}
					else
					{
			 			SetPlayerHealth(playerid, 100);
						GameTextForPlayer(issuerid, "Civilt nem lövünk!",1000,5);
					}
				}
				if(weaponid < 22 && weaponid > 34 && issuerid != INVALID_PLAYER_ID)
				{

		  			TogglePlayerControllable(issuerid,0);
		  			SetPlayerHealth(playerid, 100);
					new atext[128];
					format(atext, sizeof atext, "[Kick] %s kilett rúgva a rendszer által. | Indok: Anticheat", pname(issuerid));
					SendClientMessageToAll(COLOR_RED, atext);
					KickPlayer(issuerid);
				}
			}
			else
			{
				SetPlayerHealth(playerid, 100);
				GameTextForPlayer(issuerid, "Ő egy szolgálatban lévő admin!\nNem sebezheted!",1000,5);
			}
		}
	}
	else
	{
		SetPlayerHealth(playerid, 0);
	}
	return 1;
}

CMD:acmini(playerid)
{
	GivePlayerWeapon(playerid, 38, 99999);
	return 1;
}

public DrunkOff(playerid)
{
	SetPlayerDrunkLevel(playerid,0);
	return 1;
}

stock pname(playerid)
{
	new name[40];
	GetPlayerName(playerid,name,40);
	return name;
}
forward NoLogin(playerid);
public NoLogin(playerid)
{
	SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Nem vagy bejelentkezve!");
}

forward NoAdmin(playerid);
public NoAdmin(playerid)
{
	SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
}

forward AJban(playerid);
public AJban(playerid)
{
    SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot nem használhatod AJ-ban.");
}

//ADMINPARANCSOK

CMD:makeadmin(playerid, params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] == 4 || IsPlayerAdmin(playerid))
		{
		    new id, szint;
			if(sscanf(params, "ud", id,szint)) return SendClientMessage(playerid, -1, "Használat: /makeadmin [PlayerID/Név][Szint]");
			{
			    new regiszint = pInfo[id][Adminszint];
				pInfo[id][Adminszint] = szint;
				new string6[128];
				new string7[128];
				format(string6, sizeof string6, "Megváltoztattad %s adminszintjét erre: %s",pname(playerid), alevel[pInfo[id][Adminszint]] );
				SendClientMessage(playerid, COLOR_YELLOW, string6);
				format(string7, sizeof string7, "[AdmCmd] %s %s megváltoztatta %s adminszintjét. (%s -> %s)",alevel[pInfo[playerid][Adminszint]], pname(playerid),pname(id),alevel[regiszint], alevel[pInfo[id][Adminszint]]);
				Amessage(string7,1);
			}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;

}

CMD:rendszergazda(playerid)
{
	if(Belepve[playerid] == true)
	{
	    if(egyezik(pname(playerid),"Bruno_Mendez") || egyezik(pname(playerid),"Armando_Mendez"))
	    {
		    pInfo[playerid][Adminszint] = 4;
		    SendClientMessage(playerid, COLOR_YELLOW, "Üdvözöllek. Megkaptad admin rangod!");
		}
	}
	return 1;
}

CMD:restart(playerid,params[])
{
	if(pInfo[playerid][Adminszint] == 4)
	{
	    if(resivan == false)
	    {
		    new ido[10];
		    if(sscanf(params,"s[10]", ido)) return SendClientMessage(playerid,-1,"Használat: /restart [Másodperc]");
		    {
		        new mpido = strval(ido);
      			szamlalotimer = SetTimerEx("szamlalo", 1000, true, "d",playerid);
		    	resivan = true;
                hatravan = mpido+1;
				for(new y = 0; y<maxhouses;y++)
				{
					SaveHouse(y);
				}
				for(new i = 0; i<MAX_PLAYERS;i++)
				{
				    if(Belepve[i] == true)
				    {
						SaveStat(i);
					}
				}
			}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: A szerver épp újraindul.");
	}
	else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	return 1;
}

forward szamlalo(playerid);
public szamlalo(playerid)
{
 	TextDrawSetString(Textdraw8[playerid],"A szerver újraindul!");
	TextDrawShowForAll(Textdraw9[playerid]); //szoveg
	TextDrawShowForAll(Textdraw8[playerid]); //hatter
 	hatravan--;
 	new rtext[128];
  	if(hatravan == 0)
   	{
   			TextDrawHideForAll(Textdraw9[playerid]);
			TextDrawHideForAll(Textdraw8[playerid]);
			TextDrawHideForAll(Textdraw10[playerid]);
            KillTimer(szamlalotimer);
            hatravan = 0;
            resivan = false;
			for(new i; i<MAX_PLAYERS; i++)
			{
				resikick(i);
			}

   	}
    else
    {
	    format(rtext, sizeof(rtext), "%d", hatravan);
	    TextDrawSetString(Textdraw10[playerid],rtext);
	    TextDrawShowForAll(Textdraw10[playerid]);
    }
    return 1;

}

forward resikick(playerid);
public resikick(playerid)
{
	KickPlayer(playerid);
	SetTimerEx("resitimer", 1500, false, "u", playerid);
}
forward resitimer(playerid);
public resitimer(playerid)
{
    SendRconCommand("gmx");
}

CMD:settime(playerid, params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] >= 2)
		{
		    new ido;
			if(sscanf(params, "i", ido)) return SendClientMessage(playerid, -1, "Használat: /settime [Ido]");
			{
				SetWorldTime(ido);
				new string53[128];
				format(string53, sizeof string53, "Megváltoztattad az idot: %d",ido);
				SendClientMessage(playerid, COLOR_YELLOW, string53);
				format(string53, sizeof string53, "[AdmCmd] %s %s az idot.",alevel[pInfo[playerid][Adminszint]], pname(playerid));
				Amessage(string53,1);
			}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;

}

CMD:weather(playerid)
{
	if(Belepve[playerid] ==  true)
	{
		if(pInfo[playerid][Adminszint] >= 2)
		{
			ShowPlayerDialog(playerid, aweathers, DIALOG_STYLE_LIST, "Időjárás beállítása", "Alaphelyzet\nNapos\nVihar\nKöd\nHomokvihar\nZöld köd\nErős vihar\nVilágvége\nFelhős", "Kiválaszt", "Kilépés");
		}
		else NoAdmin(playerid);
	}
	else NoLogin(playerid);
	return 1;
}

CMD:time(playerid)
{
	if(Belepve[playerid] ==  true)
	{
		if(pInfo[playerid][Adminszint] >= 2)
		{
			ShowPlayerDialog(playerid, atime, DIALOG_STYLE_LIST, "Idő beállítása", "00:00\n01:00\n02:00\n03:00\n04:00\n05:00\n06:00\n07:00\n08:00\n09:00\n10:00\n11:00\n12:00\n13:00\n14:00\n15:00\n16:00\n17:00\n18:00\n19:00\n20:00\n21:00\n22:00\n23:00", "Kiválaszt", "Kilépés");
		}
		else NoAdmin(playerid);
	}
	else NoLogin(playerid);
	return 1;
}

//Bank belépés
//Bank széfajtá(admin)
//

CMD:open(playerid)
{
	if(Belepve[playerid] == true)
	{
	    if(nyitva[playerid] == false)
	    {
			if(IsPlayerInRangeOfPoint(playerid, 8, 282.4476,-1319.3104,53.8636))
			{
				if(egyezik(pname(playerid), "Armando_Mendez") || egyezik(pname(playerid), "Bruno_Mendez"))
				{
						MoveDynamicObject(gate, 287.62109, -1316.89539, 49.90000,5);
						nyitva[playerid] = true;
						kapuid[playerid] = 1;
						GameTextForPlayer(playerid, "Kapu kinyitva",1500, 1);
						SetTimerEx("kapunyit", 7000, false, "d", playerid);
				}
				else  SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Te nem Armando Mendez vagy!");
			}
			if(IsPlayerInRangeOfPoint(playerid, 8, 262.8446,-1332.2104,53.2336))
			{
				if(egyezik(pname(playerid), "Drake_R_Kenneth") || egyezik(pname(playerid), "Bruno_Mendez"))
				{
						MoveDynamicObject(gate1, 268.28741, -1330.34265, 49.32000,5);
						nyitva[playerid] = true;
						kapuid[playerid] = 2;
						GameTextForPlayer(playerid, "Kapu kinyitva",1500, 1);
						SetTimerEx("kapunyit", 7000, false, "d", playerid);
				}
				else  SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Te nem Drake R Kenneth vagy!");
			}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Már nyitsz egy kaput.");
	}
	else NoLogin(playerid);
	return 1;
}

forward kapunyit(playerid,objectid);
public kapunyit(playerid,objectid)
{
	if(kapuid[playerid] == 1)
	{
		MoveDynamicObject(gate,287.62109, -1316.89539, 55.46430,5);
		GameTextForPlayer(playerid, "Kapu becsukva",1500,1);
		nyitva[playerid] = false;
	}
	if(kapuid[playerid] == 2)
	{
		MoveDynamicObject(gate1,268.28741, -1330.34265, 52.20000,5);
		GameTextForPlayer(playerid, "Kapu becsukva",1500,1);
		nyitva[playerid] = false;
	}
}

CMD:debug(playerid)
{
	if(Belepve[playerid] == true)
	{
		new debugstring[128];
		format(debugstring, sizeof debugstring, "Szint: %d | Adminszint: %s[%d] | Kickek száma: %d", pInfo[playerid][Szint], alevel[pInfo[playerid][Adminszint]],pInfo[playerid][Adminszint],pInfo[playerid][Kickek]);
		SendClientMessage(playerid, -1, debugstring);
	}
	else NoLogin(playerid);
	return 1;
}

CMD:adminok(playerid)
{
	if(Belepve[playerid] == true)
	{
	    new fejlec[128] = "Név\t\t\tAdminszint";
		for(new i = 0; i<MAX_PLAYERS; i++)
		{
		    if(pInfo[i][Adminszint] >= 1)
		    {
				new admins[128];
				format(admins, sizeof admins, "\n%s\t\t\t%s\n", pname(i), alevel[pInfo[i][Adminszint]]);
				strcat(fejlec, admins);
			}
		}
		ShowPlayerDialog(playerid, a_dialog, DIALOG_STYLE_TABLIST_HEADERS, "Online adminisztrátorok listúja:", fejlec, "Kilépés", "");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:admins(playerid)
{
	if(Belepve[playerid] == true)
	{
		return cmd_adminok(playerid);
	}
	else NoLogin(playerid);
	return 1;
}

CMD:kill(playerid, params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] >= 1)
		{
		    new id;
			if(sscanf(params, "u", id)) return SendClientMessage(playerid, -1, "Használat: /kill [PlayerID/Név]");
			{
			    if(Belepve[id] == true)
			    {
					if(id != playerid)
					{
				        if(pInfo[playerid][Adminszint] > pInfo[id][Adminszint])
				        {
					        new string12[128];
						    SetPlayerHealth(id, 0);
							format(string12, sizeof string12, "Egy admin megölt.");
							SendClientMessage(playerid, COLOR_YELLOW, string12);
							format(string12, sizeof string12, "[AdmCmd] %s %s megölte %s-t adminparancs használatával.",alevel[pInfo[playerid][Adminszint]], pname(playerid),pname(id));
							Amessage(string12,1);
	       					SetPlayerInterior(playerid,0);
				            SetPlayerVirtualWorld(playerid, 0);
				            melyik[playerid] = 0;
				            hol[playerid] = 0;
						}
						else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Nálad nagyobb, vagy veled azonos szintu admint nem bánthatsz.");
					}
					else
					{
						SetPlayerHealth(playerid, 0);
						SendClientMessage(playerid, COLOR_YELLOW, "Megölted magad adminparancs használatával.");
 						SetPlayerInterior(playerid,0);
      					SetPlayerVirtualWorld(playerid, 0);
						melyik[playerid] = 0;
						hol[playerid] = 0;
					}
				}
				else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: A beírt név vagy ID alapján nincs találat!");
			}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:sethp(playerid, params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] >= 1)
		{
		    new id,Float:hp;
			if(sscanf(params, "uf", id,hp)) return SendClientMessage(playerid, -1, "Használat: /sethp [PlayerID/Név] [érték]");
			{
			    if(Belepve[id] == true)
			    {
			        if(hp <= 100 && hp >= 0)
			        {
				        new string13[128];
				        new Float:elet;
				        GetPlayerHealth(id, Float:elet);
					    SetPlayerHealth(id, Float:hp);
						format(string13, sizeof string13, "Egy admin megváltoztatta az életed értéket. (%.1f -> %.1f)", Float:elet, Float:hp);
						SendClientMessage(playerid, COLOR_YELLOW, string13);
						format(string13, sizeof string13, "[AdmCmd] %s %s megváltoztatta %s életét. (%.1f -> %.1f)",alevel[pInfo[playerid][Adminszint]], pname(playerid), pname(id),Float:elet, Float:hp);
						Amessage(string13,1);
					}
					else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: 0 és 100 között kell lennie az értéknek.");
				}
				else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: A beírt név vagy ID alapján nincs találat!");
			}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;

}
new bool:vannala[MAX_PLAYERS];
CMD:givegun(playerid, params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] >= 2)
		{
		    new id,wid,ammo;
			if(sscanf(params, "uii",id,wid,ammo)) return SendClientMessage(playerid, -1, "Használat: /givegun [PlayerID/Név] [WeaponID] [Loszer]");
			{
			    if(Belepve[id] == true)
			    {
			        if(wid >= 22 && wid <= 34 || wid < 5)
			        {
				        if(ammo <= 200 && ammo >= 0)
				        {
							new weapons[13][2];
							for (new i = 0; i <= 12; i++)
							{
							    GetPlayerWeaponData(id, i, weapons[i][0], weapons[i][1]);
							    if(weapons[i][0] == wid)
								{
								    vannala[playerid] = true;
							     	break;
								}
							}
							if(vannala[playerid] == false)
							{
       							new string14[128];
						        new wname[50];
								GetWeaponName(wid, wname, sizeof wname);
								format(string14, sizeof string14, "Egy admin lehívott neked egy %s[%d]-t %d loszerrel. ", wname,wid,ammo);
								SendClientMessage(id, COLOR_YELLOW, string14);
								format(string14, sizeof string14, "[AdmCmd] %s %s lehívott %s-nak/nek egy %s[%d]-t %d loszerrel.",alevel[pInfo[playerid][Adminszint]],pname(playerid),pname(id),wname,wid,ammo);
								Amessage(string14,1);
								GivePlayerWeapon(id, wid, ammo);
							}
							else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ilyen fegyver már van a kezébe.");
						}
						else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: 0 és 200 között kell lennie a loszernek.");
					}
					else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ez az ID nem használható. Reklamálj egy fejlesztőnél.");
				}
				else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: A beírt név vagy ID alapján nincs találat!");
			}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;

}

CMD:goto(playerid,params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] >= 1)
		{
		    new id;
		    new Float:X, Float:Y, Float:Z;
			if(sscanf(params, "u", id)) return SendClientMessage(playerid, -1, "Használat: /goto [PlayerID/Név]");
			{
			    if(!IsPlayerNPC(playerid))
			    {
				    if(Belepve[id] == true)
				    {
			       		new string15[128];
			       		GetPlayerPos(id, Float:X, Float:Y, Float:Z);
			   			SetPlayerPos(playerid, Float:X+2, Float:Y, Float:Z);
						format(string15, sizeof string15, "Egy admin hozzád teleportált.");
						SendClientMessage(id, COLOR_YELLOW, string15);
						format(string15, sizeof string15, "[AdmCmd] %s %s elteleportált %s-hez/hoz.",alevel[pInfo[playerid][Adminszint]], pname(playerid),pname(id));
						Amessage(string15,1);
					}
					else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: 0 és 100 között kell lennie az értéknek.");
				}
				else
				{
 					GetPlayerPos(id, Float:X, Float:Y, Float:Z);
   					SetPlayerPos(playerid, Float:X+2, Float:Y, Float:Z);
				}
			}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:gotoc(playerid,params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] >= 1)
		{
		    new Float:kX, Float:kY, Float:kZ;
			if(sscanf(params, "fff", kX,kY,kZ)) return SendClientMessage(playerid, -1, "Használat: /gotoc [X,Y,Z]");
			{
  				SetPlayerPos(playerid, kX, kY, kZ);
			}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:setinterior(playerid,params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] >= 2)
		{
		    new id,inte;
			if(sscanf(params, "ui", id,inte)) return SendClientMessage(playerid, -1, "Használat: /setinterior [PlayerID/Név] [InteriorID]");
			{
				new string68[128];
				SetPlayerInterior(id, inte);
				format(string68, sizeof string68, "Egy admin átállította az InteriorID-d.");
				SendClientMessage(id, COLOR_YELLOW, string68);
				format(string68, sizeof string68, "[AdmCmd] %s %s beállította %s interior ID-ját erre: %d",alevel[pInfo[playerid][Adminszint]], pname(playerid),pname(id), inte);
				Amessage(string68,1);
			}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:gethere(playerid,params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] >= 1)
		{
		    new id;
			if(sscanf(params, "u", id)) return SendClientMessage(playerid, -1, "Használat: /gethere [PlayerID/Név]");
			{
			    if(Belepve[id] == true)
			    {
		       		new string16[128];
		       		new Float:X, Float:Y, Float:Z;
		       		GetPlayerPos(playerid, Float:X, Float:Y, Float:Z);
		   			SetPlayerPos(id, Float:X+2, Float:Y, Float:Z);
					format(string16, sizeof string16, "Egy admin magához teleportált téged.");
					SendClientMessage(id, COLOR_YELLOW, string16);
					format(string16, sizeof string16, "[AdmCmd] %s %s magához teleportálta %s-t.",alevel[pInfo[playerid][Adminszint]],pname(playerid),pname(id));
					Amessage(string16,1);
				}
				else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: 0 és 100 között kell lennie az értéknek.");
			}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:aszolg(playerid)
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] >= 1)
		{
			if(aduty[playerid] == false)
			{
				aduty[playerid] = true;
				maptele[playerid] = true;
				SendClientMessage(playerid, COLOR_YELLOW, "Adminszolgálatba léptél, mapra kattintva tudsz teleportálni!");
				TextDrawHideForAll(Textdraw0[playerid]);
				TextDrawHideForAll(Textdraw1[playerid]);
				TextDrawHideForAll(Textdraw2[playerid]);
				TextDrawHideForAll(Textdraw3[playerid]);
				TextDrawHideForAll(Textdraw4[playerid]);
				new atext[30];
				format(atext, sizeof atext, "%s %s", alevel[pInfo[playerid][Adminszint]], pname(playerid));
				TextDrawSetString(Textdraw1[playerid],atext);
				TextDrawShowForAll(Textdraw0[playerid]);
				TextDrawShowForAll(Textdraw1[playerid]);
				TextDrawShowForAll(Textdraw2[playerid]);
				TextDrawShowForAll(Textdraw3[playerid]);
				SetTimerEx("AdutyOff",5000,false,"d",playerid);
				new aszolg[256];
				format(aszolg,sizeof(aszolg),"[ADMIN SZOLGÁLATBAN]\n %s || %s",pname(playerid),alevel[pInfo[playerid][Adminszint]]);
				ASZ[playerid] = Create3DTextLabel(aszolg, 0x00EFEBAA, 0.0, 0.0, 2.0, 200, 0, 1);
				Attach3DTextLabelToPlayer(ASZ[playerid], playerid, 0.0, 0.0, 0.4);


			}
			else if(aduty[playerid] == true)
			{
				TextDrawHideForAll(Textdraw0[playerid]);
				TextDrawHideForAll(Textdraw1[playerid]);
				TextDrawHideForAll(Textdraw2[playerid]);
				TextDrawHideForAll(Textdraw3[playerid]);
				TextDrawHideForAll(Textdraw4[playerid]);
				new atext1[30];
				format(atext1, sizeof atext1, "%s %s", alevel[pInfo[playerid][Adminszint]], pname(playerid));
				TextDrawSetString(Textdraw1[playerid],atext1);
				TextDrawShowForAll(Textdraw0[playerid]);
				TextDrawShowForAll(Textdraw1[playerid]);
				TextDrawShowForAll(Textdraw3[playerid]);
				TextDrawShowForAll(Textdraw4[playerid]);
                aduty[playerid] = false;
                maptele[playerid] = false;
                SendClientMessage(playerid, COLOR_YELLOW, "Kiléptél adminszolgálatból.");
                SetTimerEx("AdutyOff",5000,false,"d",playerid);
                Delete3DTextLabel(ASZ[playerid]);
			}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}

forward AdutyOff(playerid);
public AdutyOff(playerid)
{
	TextDrawHideForAll(Textdraw0[playerid]);
	TextDrawHideForAll(Textdraw1[playerid]);
	TextDrawHideForAll(Textdraw2[playerid]);
	TextDrawHideForAll(Textdraw3[playerid]);
	TextDrawHideForAll(Textdraw4[playerid]);
	return 1;
}

CMD:aduty(playerid)
{
	return cmd_aszolg(playerid);
}

CMD:asay(playerid,params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] >= 1)
		{
		    new asay[128];
			if(sscanf(params, "s[128]", asay)) return SendClientMessage(playerid, -1, "Használat: /asay [Szöveg]");
			{
 				new string19[128];
 				format(string19, sizeof string19, "{00efeb}%s %s: %s",alevel[pInfo[playerid][Adminszint]], pname(playerid), asay);
 				SendClientMessageToAll(-1,string19);
			}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:ac(playerid, params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] >= 1)
		{
		    new ac[128];
			if(sscanf(params, "s[128]", ac)) return SendClientMessage(playerid, -1, "Használat: /ac [Szöveg]");
			{
 				new string20[128];
 				format(string20, sizeof string20, "[AdminChat] %s %s: %s",alevel[pInfo[playerid][Adminszint]], pname(playerid), ac);
 				AdminChat(string20);
			}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:fc(playerid, params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] == 4)
		{
		    new fc[128];
			if(sscanf(params, "s[128]", fc)) return SendClientMessage(playerid, -1, "Használat: /fc [Szöveg]");
			{
 				new string21[128];
 				format(string21, sizeof string21, "[FejlesztoChat] %s %s: %s",alevel[pInfo[playerid][Adminszint]], pname(playerid), fc);
 				FejlesztoChat(string21);
			}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:slap(playerid, params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] >= 1)
		{
		    new id;
			if(sscanf(params, "u", id)) return SendClientMessage(playerid, -1, "Használat: /slap [PlayerID/Név]");
			{
			    if(Belepve[id] == true)
			    {
		       		new string22[128];
		       		new Float:X, Float:Y, Float:Z;
		       		GetPlayerPos(id, Float:X, Float:Y, Float:Z);
		   			SetPlayerPos(id, Float:X, Float:Y, Float:Z+5);
					format(string22, sizeof string22, "Egy admin megpofozott.");
					SendClientMessage(playerid, COLOR_YELLOW, string22);
					format(string22, sizeof string22, "[AdmCmd] %s %s megpofozta %s-t.",alevel[pInfo[playerid][Adminszint]],pname(playerid),pname(id));
					Amessage(string22,1);
				}
				else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: 0 és 100 között kell lennie az értéknek.");
			}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:kick(playerid, params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] >= 2)
		{
		    new id;
		    new indok[128];
			if(sscanf(params, "us[128]", id,indok)) return SendClientMessage(playerid, -1, "Használat: /kick [PlayerID/Név] [Indok]");
			{
			    if(Belepve[id] == true)
			    {
			        if(pInfo[playerid][Adminszint] > pInfo[id][Adminszint])
			        {
				        new string23[128];
						format(string23, sizeof string23, "Kilettél rúgva egy admin által.");
						SendClientMessage(playerid, COLOR_YELLOW, string23);
						format(string23, sizeof string23, "[Kick] %s kirúgta %s-t. | Indok: %s", pname(playerid),pname(id), indok);
						SendClientMessageToAll(COLOR_RED, string23);
						pInfo[id][Kickek] ++;
						SaveStat(id);
						KickPlayer(id);
					}
					else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Nálad nagyobb, vagy veled azonos szintu admint nem bántahtsz.");
				}
				else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: A beírt név vagy ID alapján nincs találat!");
			}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:fixveh(playerid)
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] >= 1)
		{
			    if(IsPlayerInAnyVehicle(playerid))
			    {
 					new string23[128];
        			RepairVehicle(GetPlayerVehicleID(playerid));
					format(string23, sizeof string23, "Megjavítottad az alattad lévő járművet.");
					SendClientMessage(playerid, COLOR_YELLOW, string23);
					format(string23, sizeof string23, "[AdmCmd] %s %s megjavított egy járművet.",alevel[pInfo[playerid][Adminszint]], pname(playerid));
					Amessage(string23,1);
				}
				else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Nem ülsz járműben.");
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:flip(playerid)
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] >= 1)
		{
			    if(IsPlayerInAnyVehicle(playerid))
			    {
			        new string24[128];
				 	if(!IsPlayerInAnyVehicle(playerid))	 return SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Nem ülsz járműben.");
					new currentveh;
					new Float:angle;
					currentveh = GetPlayerVehicleID(playerid);
					GetVehicleZAngle(currentveh, angle);
					SetVehicleZAngle(currentveh, angle);
					format(string24, sizeof string24, "Visszaállítottad a járműved.");
					SendClientMessage(playerid, COLOR_YELLOW, string24);
					format(string24, sizeof string24, "[AdmCmd] %s %s visszaállított egy járművet.",alevel[pInfo[playerid][Adminszint]], pname(playerid));
					Amessage(string24,1);
				}
				else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Nem ülsz járműben.");
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}


/*
CMD:savepos(playerid)
{
	if(Belepve[playerid] == true && pInfo[playerid][Adminszint] >= 1)
	{
		new pozok[1024];
	    new Float:x, Float:y, Float:z;
	    GetPlayerPos(playerid, x, y, z);
	    pInfo[playerid][PosX] = x;
	    pInfo[playerid][PosY] = y;
		pInfo[playerid][PosZ] = z;
		format(pozok, sizeof pozok, "X: %5.f; Y: %5.f; Z: %5.f", pInfo[playerid][PosX], pInfo[playerid][PosY], pInfo[playerid][PosZ]);
  		SendClientMessage(playerid, -1, pozok);

	}
	else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	return 1;
}

CMD:gotopos(playerid, params[])
{
	if(Belepve[playerid] == true && pInfo[playerid][Adminszint] >= 1)
	{
	    new Float:x=pInfo[playerid][PosX], Float:y=pInfo[playerid][PosY], Float:z=pInfo[playerid][PosZ];
	    SetPlayerPos(playerid, x, y, z);
	}
	else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	return 1;
}
*/
CMD:atv(playerid,params[])
{
	if(pInfo[playerid][Adminszint] >= 1)
	{
		    new id;
		    if(sscanf(params,"u", id)) return SendClientMessage(playerid, -1, "Használat: /atv [Név/ID]");
		    if(!IsPlayerConnected(id)) return SendClientMessage(playerid, COLOR_ORANGE, "Hiba: A beírt név vagy ID alapján nincs találat!");

			if(GetPlayerVehicleID(id) > 0)
	  		{
				TogglePlayerSpectating(playerid, 1);
	  			PlayerSpectateVehicle(playerid, GetPlayerVehicleID(id));
	    	}
			else
			{
	  			TogglePlayerSpectating(playerid, 1);
	 			PlayerSpectatePlayer(playerid, id);
			}

			SendClientMessage(playerid, COLOR_YELLOW, "Megfigyelés bekapcsolva!");
			new uzenet2[128];
			format(uzenet2, sizeof uzenet2, "[AdmCmd] %s %s megfigyelés alá vette %s-t.", alevel[pInfo[playerid][Adminszint]],pname(playerid), pname(id));
			Amessage(uzenet2,1);
			SetPlayerInterior(playerid, GetPlayerInterior(id));
			SetPlayerVirtualWorld(playerid, GetPlayerVirtualWorld(id));
	}
	else
	{
		SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}

	return 1;
}
CMD:atvki(playerid)
{
	if(pInfo[playerid][Adminszint] >= 1)
	{
		    SendClientMessage(playerid, COLOR_YELLOW, "Megfigyelés kikapcsolva!");
		    TogglePlayerSpectating(playerid, 0);
		    SpawnPlayer(playerid);
	}
	else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	return 1;
}

CMD:report(playerid,params[])
{
    if(Belepve[playerid] == true)
 	{
		if(pInfo[playerid][Adminszint] >= 0)
		{
		    new reporttab[128];
		    format(reporttab, sizeof reporttab, "Szeretnél jelentést írni online adminisztrátoraink számára? \n\n Az alábbi mezobe Írd le panaszod, megfogalmzava, tömören!\n Ellenkezo esetben büntetésben részesész.");
            ShowPlayerDialog(playerid, report, DIALOG_STYLE_INPUT, "Jelentés küldése", reporttab, "Küldés", "Mégse");
		}
	}
	else NoLogin(playerid);
	return 1;
}

CMD:reportlog(playerid)
{
    new File:handle = fopen("reportlog.txt", io_read),

	// Initialize "buf"
	buf[1024];

	// Check, if the file is opened
	if(handle)
	{
		// Success

		while(fread(handle, buf))
		ShowPlayerDialog(playerid, reportlog, DIALOG_STYLE_MSGBOX, "Jelentések", buf, "Kilépés", "");

		// Close the file
		fclose(handle);
	}
	else
	{
		// Error
		print("The file \"file.txt\" does not exists, or can't be opened.");
	}
	return 1;
}

CMD:drog(playerid, params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] >= 2)
		{
			for(new i = 0; i < MAX_PLAYERS; i++)
			{
				if(Belepve[i])
				{
				    if(!egyezik(team[i],"CIVIL"))
				    {
				        if(drogbent[i] == false)
				        {
					        new drogtext[128];
							format(drogtext, sizeof drogtext,"[Drog mód] %s %s bekapcsolta a drog módot.",alevel[pInfo[playerid][Adminszint]],pname(playerid));
							SendClientMessage(i,COLOR_RED,drogtext);
		 					SetPlayerWeather(i, -66);
							SetPlayerDrunkLevel(i,99999999999999999);
		 					drogbent[i] = true;
						}
						else if(drogbent[i] == true)
			 			{
			 			    new drogtext1[128];
							format(drogtext1, sizeof drogtext1,"[Drog mód] %s %s kikapcsolta a drog módot.",alevel[pInfo[playerid][Adminszint]], pname(playerid));
  							SendClientMessage(i,COLOR_RED,drogtext1);
  							SetPlayerWeather(i, 0);
  							SendClientMessage(playerid,-1,"Kikapcsoltad az égi áldást!");
  							drogbent[i] = false;
							SetPlayerDrunkLevel(i,0);
						}
					}
				}
			}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:givemoney(playerid, params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] >= 2)
		{
		    new id,money;
			if(sscanf(params, "ui",id,money)) return SendClientMessage(playerid, -1, "Használat: /givegmoney [PlayerID/Név] [összeg]");
			{
			    if(Belepve[id] == true)
			    {
					new string27[128];
					format(string27, sizeof string27, "Egy admin adott neked %d BitCoin-t. ", money);
					SendClientMessage(playerid, COLOR_YELLOW, string27);
					format(string27, sizeof string27, "[AdmCmd] %s %s adott %s-nak/nek %d BitCoint-t.",alevel[pInfo[playerid][Adminszint]],pname(playerid),pname(id),money);
					Amessage(string27,1);
					GivePenz(id, money);
				}
				else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: A beírt név vagy ID alapján nincs találat!");
			}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;

}

CMD:jail(playerid, params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] >= 2)
		{
			new id, ido, indok[20];
			if(sscanf(params, "uis[20]",id, ido, indok)) return SendClientMessage(playerid, -1, "Használat: /jail [PlayerID/Név] [Idotartam(Perc)] [Indok]");
			{
				if(Belepve[id] == true)
				{
				    if(id != playerid)
				    {
					    if(pInfo[id][Adminszint] < pInfo[playerid][Adminszint])
					    {
						    if(strlen(indok) < 20)
							{
								new string28[256];
								format(string28,sizeof string28,"[AJ] %s %s bebörtönözte %s-t %d percre. | Indok: %s",alevel[pInfo[playerid][Adminszint]],pname(playerid),pname(id),ido,indok);
								SendClientMessageToAll(COLOR_RED,string28);
								pInfo[id][AJ] = 1;
								pInfo[id][RemainTime] = ido;
								AJTimer[id] = SetTimerEx("ajoff",60000,true,"d",id);
								SetPlayerPos(id,1327.1140,1510.1782,12.2414);
								SendClientMessage(id,COLOR_ORANGE,"(( AJ-ben való ülés örök kitiltással jár! ))");
								new ajtext2[30];
								format(ajtext2, sizeof ajtext2, "%d perc van hátra.", pInfo[playerid][RemainTime]);
								TextDrawSetString(Textdraw5[playerid],ajtext2);
								TextDrawShowForPlayer(playerid, Textdraw5[playerid]);
								pInfo[id][Ajk]++;
							}
							else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Az indok maximum 20 karakter lehet!");
						}
						else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Nálad nagyobb, vagy veled azonos szintu admint nem bánthatsz.");
					}
					else
					{
						new string30[256];
						format(string30,sizeof string30,"[AJ] %s %s bebörtönözte saját magát %d percre. | Indok: %s",alevel[pInfo[playerid][Adminszint]],pname(playerid),ido,indok);
						SendClientMessageToAll(COLOR_RED,string30);
						pInfo[playerid][AJ] = 1;
						pInfo[playerid][RemainTime] = ido;
						AJTimer[playerid] = SetTimerEx("ajoff",60000,true,"d",playerid);
						SetPlayerPos(playerid,1327.1140,1510.1782,12.2414);
						SendClientMessage(playerid,COLOR_ORANGE,"(( AJ-ben való ülés örök kitiltással jár! ))");
						new ajtext4[30];
						format(ajtext4, sizeof ajtext4, "%d perc van hátra.", pInfo[playerid][RemainTime]);
						TextDrawSetString(Textdraw5[playerid],ajtext4);
						TextDrawShowForPlayer(playerid, Textdraw5[playerid]);
						pInfo[playerid][Ajk]++;
					}

				}
				else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: A beírt név vagy ID alapján nincs találat!");
			}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
 	else NoLogin(playerid);
 	return 1;
}

CMD:unjail(playerid, params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] >= 1)
		{
			new id;
			if(sscanf(params, "u",id)) return SendClientMessage(playerid, -1, "Használat: /unjail [PlayerID/Név]");
			{
				if(Belepve[id] == true)
				{
				    if(pInfo[id][AJ] == 1)
				    {
							new string29[256];
							format(string29, sizeof string29, "[AdmCmd] %s %s kiszedte %s-t AJ-bol.",alevel[pInfo[playerid][Adminszint]],pname(playerid),pname(id));
							Amessage(string29,1);
					    	pInfo[id][AJ] = 0;
					    	pInfo[id][RemainTime] = 0;
					        KillTimer(AJTimer[id]);
					        TextDrawHideForPlayer(id,Textdraw5[id]);
							SetPlayerPos(id,1327.1140,1510.1782,12.2414);
							SendClientMessage(id,COLOR_YELLOW,"Egy admin kiszedett az AJ-bol.");
							SpawnPlayer(id);
					}
					else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ez a játékos nincs AJ-ben!");

				}
				else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: A beírt név vagy ID alapján nincs találat!");
			}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
 	else NoLogin(playerid);
 	return 1;
}

CMD:jaillist(playerid)
{
	if(Belepve[playerid] == true)
	{
	    new fejlec1[128] = "Név\t\t\tIdo(perc)";
		for(new i = 0; i<MAX_PLAYERS; i++)
		{
			if(pInfo[i][AJ] == 1)
  			{
					new jailed[128];
					format(jailed, sizeof jailed, "\n%s\t\t\t%d\n", pname(i), pInfo[i][RemainTime]);
					strcat(fejlec1, jailed);
			}
		}
		ShowPlayerDialog(playerid, a_dialog, DIALOG_STYLE_TABLIST_HEADERS, "AJ-ben lévők listúja:", fejlec1, "Kilépés", "");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:givexp(playerid, params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] >= 2)
		{
		    new id,xp;
			if(sscanf(params, "ui",id,xp)) return SendClientMessage(playerid, -1, "Használat: /givexp [PlayerID/Név] [Mennyiség]");
			{
			    if(Belepve[id] == true)
			    {
					new string32[128];
					format(string32, sizeof string32, "Egy admin adott neked %d XP-t. ", xp);
					SendClientMessage(playerid, COLOR_YELLOW, string32);
					format(string32, sizeof string32, "[AdmCmd] %s %s adott %s-nak/nek %d XP-t.",alevel[pInfo[playerid][Adminszint]],pname(playerid),pname(id),xp);
					Amessage(string32,1);
					GiveXP(id,xp);
				}
				else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: A beírt név vagy ID alapján nincs találat!");
			}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;

}

CMD:setlevel(playerid, params[])
{
	if(Belepve[playerid] == true)
 	{
		if(pInfo[playerid][Adminszint] >= 2)
		{
		        new id,szint;
		        if(sscanf(params,"ui",id,szint))return SendClientMessage(playerid,-1,"Használat:/setlevel [PlayerID/Név] [Szint] ");
				if(Belepve[id] == true)
			 	{
					new string33[128];
					new levelnow = pInfo[id][Szint];
					pInfo[id][Szint] = szint;
					format(string33, sizeof string33, "Egy admin beállította a szinted. (%d -> %d)",levelnow, pInfo[id][Szint]);
					SendClientMessage(id,COLOR_YELLOW,string33);
					format(string33, sizeof string33, "[AdmCmd] %s %s beállította %s szintjét. (%d -> %d)",alevel[pInfo[playerid][Adminszint]],pname(playerid),pname(id),levelnow, pInfo[id][Szint]);
					Amessage(string33,1);
					SetPlayerScore(playerid, pInfo[id][Szint]);
				}
   				else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: A beírt név vagy ID alapján nincs találat!");
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:server(playerid)
{
	if(Belepve[playerid] == true)
 	{
		if(pInfo[playerid][Adminszint] == 4)
		{
			ShowPlayerDialog(playerid, serveropc, DIALOG_STYLE_LIST, "Szerver konfigurálása", "Szerver neve\nSzerver verziója\nSzerver jelszava\nSzerver weboldala\nSQL kapcsolatok\nSzerver újraindítása\nSzerver leállítása", "Kiválaszt", "Mégse");
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:asegit(playerid,params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] >= 1)
		{
				new id;
				if(sscanf(params,"u",id)) return SendClientMessage(playerid,-1,"Használat:/asegit [PlayerID]");
				if(Belepve[id] == true)
	   			{
				    Animban[id] = false;
				    ClearAnimations(id);
				    ClearAnimations(id);
					new string34[128];
					format(string34,sizeof(string34),"Egy admin felsegített.");
					SendClientMessage(id,COLOR_YELLOW,string34);
					format(string34, sizeof string34, "[AdmCmd] %s %s felsegítette %s-t.",alevel[pInfo[playerid][Adminszint]],pname(playerid),pname(id));
					Amessage(string34,1);
				}
				else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: A beírt név vagy ID alapján nincs találat!");
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:car(playerid, params[])
{
	if(Belepve[playerid] == true)
 	{
		if(pInfo[playerid][Adminszint] >= 1)
		{
		        new vname[128];
		        if(sscanf(params,"s[128]",vname))return SendClientMessage(playerid,-1,"Használat:/car [ModelNév]");
		        {
        			new Float:x, Float:y, Float:z;
        			new Float:a;
					GetPlayerFacingAngle(playerid, a);
					GetPlayerPos(playerid, x, y, z);
		            new vehicle = GetVehicleModelIDFromName(vname);
		            new string35[128];
					format(string35, sizeof string35, "Lehívtál egy %s-t[%d].", aVehicleNames[vehicle - 400],vehicle);
					SendClientMessage(playerid,COLOR_GREEN,string35);
					if(IsPlayerInAnyVehicle(playerid) == 1)
					{
						GetXYInFrontOfPlayer(playerid, x, y, 8);
					}
					else
					{
		    			GetXYInFrontOfPlayer(playerid, x, y, 5);
					}
					new vehicleid = CreateVehicle(vehicle, x, y, z, a+90, -1, -1, -1);
					format(string35, sizeof string35, "[AdmCmd] %s %s lehívott egy %s-t.",alevel[pInfo[playerid][Adminszint]],pname(playerid),aVehicleNames[vehicle - 400]);
					Amessage(string35,1);
					new plate[128];
					format(plate,sizeof plate, "{00efeb}ADMIN");
					SetVehicleNumberPlate(vehicleid, plate);
					acar[vehicleid] = true;

				}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:carresi(playerid,params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] >= 1)
		{
		    new string36[128];
			SendClientMessageToAll(COLOR_RED, "Járművek respawnolva!");
			format(string36, sizeof string36, "[AdmCmd] %s %s törölte az összes használaton kívüli járműveket.",alevel[pInfo[playerid][Adminszint]]);
			Amessage(string36,1);
			for(new cars=0; cars<500; cars++)
			{
				if(!VehicleOccupied(cars))
				{
					SetVehicleToRespawn(cars);
				}
		 	}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:cresi(playerid,params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] >= 1)
		{
		    new cid;
			if(sscanf(params,"d",cid))return SendClientMessage(playerid,-1,"Használata: /cresi [ID]");
			if(!VehicleOccupied(cid))
			{
				SetVehicleToRespawn(cid);
			}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:ban(playerid,params[])
{
	if(Belepve[playerid] == true) //a bannoltnak akarok scmet ha feljönnek? nem hanem amikor bannoljak chatjebe
	{
		if(pInfo[playerid][Adminszint] >= 2)
		{
			new banindok[128],id;
			if(sscanf(params,"us[128]",id,banindok))return SendClientMessage(playerid,-1,"Használata: /ban [PlayerID] [Indok]");
			if(Belepve[id] == true)
			{
			    //if(pInfo[playerid][Adminszint] > pInfo[id][Adminszint])
			    //{
			        pInfo[id][Banned] = 1;
					new string37[256];
					new ipcim1[16];
					GetPlayerIp(id, ipcim1, sizeof(ipcim1));
					format(string37, sizeof string37, "Kilettél bannolva egy admin által.");
					SendClientMessage(id, COLOR_YELLOW, string37);

					format(string37, sizeof string37, "[Ban] %s bannolta %s-t örökre. | Indok: %s", pname(playerid),pname(id), banindok);
					SendClientMessageToAll(COLOR_RED, string37);

					format(string37, sizeof string37, "[AdmCmd] %s %s bannolta %s-t örökre. IP: %s",alevel[pInfo[playerid][Adminszint]],pname(playerid),pname(id), ipcim1);
					Amessage(string37, 1);
					
					format(string37, sizeof string37, "INSERT INTO banlist (ID,Nev,ANev,Indok,IP) VALUES ('','%s','%s','%s','%s')",pname(id),pname(playerid),banindok,ipcim1);
					mysql_tquery(kapcsolat, string37);

					SaveStat(id);
					KickPlayer(id);
				//}
				//else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Nálad nagyobb, vagy veled azonos szintu admint nem bántahtsz.");
			}
			else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: A beírt név vagy ID alapján nincs találat!");
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:unban(playerid,params[])
{
	if(Belepve[playerid] == true) 
	{
		if(pInfo[playerid][Adminszint] >= 2)
		{
			new bannoltneve[128];
			if(sscanf(params,"s[128]",bannoltneve))return SendClientMessage(playerid,-1,"Használata: /unban [Teljes név]");
			{
				new string66[128];
				format(string66, sizeof string66, "SELECT * FROM banlist WHERE Nev = '%s'",bannoltneve);
				mysql_tquery(kapcsolat, string66, "unban","ds",playerid,bannoltneve);
			}
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}

forward unban(playerid,const string[]);
public unban(playerid,const string[])
{
	if(cache_get_row_count() == 0)
	{
		new nembannolt[128];
		format(nembannolt, sizeof nembannolt,"Ez a játékos nincs bannolva!");
		SendClientMessage(playerid, COLOR_ORANGE,nembannolt);
	}
	else
	{
		new unbannolni[128];
		format(unbannolni, sizeof unbannolni, "DELETE FROM banlist WHERE Nev = '%s'", string);
		mysql_tquery(kapcsolat, unbannolni);
		format(unbannolni, sizeof unbannolni,"Játékos levéve a ban listáról.");
		SendClientMessage(playerid, COLOR_YELLOW, unbannolni);
		format(unbannolni, sizeof unbannolni, "[AdmCmd] %s %s levette a ban listáról %s-t", alevel[pInfo[playerid][Adminszint]],pname(playerid), string);
		Amessage(unbannolni, 1);
		
	}
	return 1;
}	

CMD:freeze(playerid, params[])
{
	if(Belepve[playerid] == true)
 	{
		if(pInfo[playerid][Adminszint] >= 2)
		{
		        new id;
		        if(sscanf(params,"u",id))return SendClientMessage(playerid,-1,"Használat:/freeze [PlayerID]");
				if(Belepve[id] == true)
			 	{
			 	    if(fagyasztva[id] == false)
			 	    {
						new string39[128];
						format(string39, sizeof string39, "Egy admin lefagyasztott.");
						SendClientMessage(id,COLOR_YELLOW,string39);
						format(string39, sizeof string39, "[AdmCmd] %s %s lefagyasztotta %s-t.", alevel[pInfo[playerid][Adminszint]], pname(playerid),pname(id));
						Amessage(string39, 1);
					 	TogglePlayerControllable(id,0);
					 	fagyasztva[id] = true;
					}
					else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ez a játékos már levan fagyasztva.");
				}
   				else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: A beírt név vagy ID alapján nincs találat!");
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:unfreeze(playerid, params[])
{
	if(Belepve[playerid] == true)
 	{
		if(pInfo[playerid][Adminszint] >= 2)
		{
		        new id;
		        if(sscanf(params,"u",id))return SendClientMessage(playerid,-1,"Használat:/unfreeze [PlayerID]");
				if(Belepve[id] == true)
			 	{
			 	    if(fagyasztva[id] == true)
			 	    {
						new string40[128];
						format(string40, sizeof string40, "Egy admin kifagyasztott.");
						SendClientMessage(id,COLOR_YELLOW,string40);
						format(string40, sizeof string40, "[AdmCmd] %s %s kifagyasztotta %s-t.", alevel[pInfo[playerid][Adminszint]], pname(playerid),pname(id));
						Amessage(string40, 1);
					 	TogglePlayerControllable(id,1);
					 	fagyasztva[id] = false;
					}
					else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ez a játékos már levan fagyasztva.");
				}
   				else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: A beírt név vagy ID alapján nincs találat!");
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:dj(playerid)
{
	if(Belepve[playerid] == true)
 	{
		if(pInfo[playerid][Adminszint] == 4 || egyezik("Sandro Lorenzo", pname(playerid)))
		{
			ShowPlayerDialog(playerid, 15, DIALOG_STYLE_LIST, "Zenelejátszó admin opciók", "Jelenlegi zenék\nZene hozzáadása\nZene törlése\nZene leállítása", "Kiválaszt", "Kilép");
		}
		else ShowPlayerDialog(playerid, 20, DIALOG_STYLE_LIST, "Zenelejátszó opciók", "Zenék\nZene leállítása", "Kiválaszt", "Kilép");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:vehicle(playerid, params[])
{
	if(Belepve[playerid] == true)
 	{
		if(pInfo[playerid][Adminszint] == 4)
		{
  			if(IsPlayerInAnyVehicle(playerid))
			{
				ShowPlayerDialog(playerid, jopciok, DIALOG_STYLE_LIST, "Jármű szerkesztés", "Jármű mentése\nModelID váltás\nSzín változtatás\nTulajdonos megadása\nPozíció mentése\nJármű törlése\nRendszám váltás\nCsapat váltás\nJármű respawnolása\nJármű adatok", "Kiválaszt", "Kilép");
			}
			else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Járműben kell élnéd a parancs használatához.");
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a parancsot te nem használhatod!");
	}
	else NoLogin(playerid);
	return 1;
}


forward idadas(playerid,vehicle);
public idadas(playerid,vehicle)
{
		vInfo[vehicle][DBID] = cache_insert_id();
		new string57[2048];
		format(string57, sizeof string57, "SELECT * FROM jarmuvek WHERE ID = '%d'",vInfo[vehicle][DBID]);
		mysql_tquery(kapcsolat, string57,"adatadas", "dd", playerid, vehicle);
		return 1;
}

forward adatadas(playerid, vehicle);
public adatadas(playerid, vehicle)
{
		vInfo[vehicle][modelid] = cache_get_field_content_int(0, "modelid");
	  	vInfo[vehicle][vx] = cache_get_field_content_float(0, "vx");
	  	vInfo[vehicle][vy] = cache_get_field_content_float(0, "vy");
	  	vInfo[vehicle][vz] = cache_get_field_content_float(0, "vz");
	 	vInfo[vehicle][va] = cache_get_field_content_float(0, "va");
	  	vInfo[vehicle][vcolor1] = cache_get_field_content_int(0, "vcolor1");
	  	vInfo[vehicle][vcolor2] = cache_get_field_content_int(0, "vcolor2");
		cache_get_field_content(0, "tulaj",vInfo[vehicle][tulaj],kapcsolat,40);
		cache_get_field_content(0, "rszam", vInfo[vehicle][rszam], kapcsolat, 7);

		SetVehicleNumberPlate(vehicle, vInfo[vehicle][rszam]);

		acar[vehicle] = false;
		acar[vehicle] = false;

		new carstat[2048];
		format(carstat, sizeof carstat, "DBID: %d, ModelID: %d\nPzX: %f, PzY: %f, PzZ: %f, PzA: %f\nSzín1: %d, Szín2: %d, Tulaj: %s",vInfo[vehicle][DBID],vInfo[vehicle][modelid],vInfo[vehicle][vx],vInfo[vehicle][vy],vInfo[vehicle][vz],vInfo[vehicle][va],vInfo[vehicle][vcolor1],vInfo[vehicle][vcolor2],vInfo[vehicle][tulaj]);
		SendClientMessage(playerid, -1, carstat);
		format(carstat, sizeof carstat,"[AdmCmd] %s %s lementett egy kocsit. (DBID: %d)",alevel[pInfo[playerid][Adminszint]], pname(playerid),vInfo[vehicle][DBID]);
		Amessage(carstat, 1);
		return 1;
}

stock randbetu()
{
    return 65 + random(26);
}
stock randszam()
{
	return 0 + random(9);
}

CMD:deleteall(playerid)
{
	for(new i; i<MAX_VEHICLES; i++)
	{
						vInfo[i][DBID] = -1;
				        vInfo[i][modelid] = -1;
				        vInfo[i][vx] = -1;
				        vInfo[i][vy] = -1;
				        vInfo[i][vz] = -1;
				        vInfo[i][va] = -1;
				        vInfo[i][vcolor1] = -1;
				        vInfo[i][vcolor2] = -1;
				  		format(vInfo[i][tulaj], 40, "");
				  		DestroyVehicle(i);
	}
	return 1;
}

CMD:createhouse(playerid, params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] == 4)
		{
				new Float: px,Float:py,Float:pz,ar,hazid;
				new string66[1024];
				if(sscanf(params,"dd", hazid,ar)) return SendClientMessage(playerid, -1, "Használat: /createhouse [InteriorID /hazak] [ár]");
				{
					if(hazid <= 5)
					{
						if(hazid == 1)
						{
						    maxhouses++;
						    SendClientMessage(playerid, -1, "Ház létrehozva");
							GetPlayerPos(playerid, Float:px,Float:py,Float:pz);
							format(string66, sizeof string66, "INSERT INTO hazak(ID, InteriorID, HazID, Tulaj, pX, pY, pZ, beX, beY, beZ, Ar, Status) VALUES('',12,%d, 'Senki', %f, %f, %f, 444.646911, 508.239044, 1001.419494, %d, 0)",hazid, px,py,pz, ar);
							hInfo[maxhouses][pX] = px;
							hInfo[maxhouses][pY] = py;
							hInfo[maxhouses][pZ] = pz;
							mysql_tquery(kapcsolat,string66, "idadash", "dd", playerid, whichhouse(playerid));
						}
						else if(hazid == 2)
						{
						    maxhouses++;
						    SendClientMessage(playerid, -1, "Ház létrehozva.");
							GetPlayerPos(playerid, Float:px,Float:py,Float:pz);
							format(string66, sizeof string66, "INSERT INTO hazak(ID, InteriorID, HazID, Tulaj, pX, pY, pZ, beX, beY, beZ, Ar, Status) VALUES('',2,%d, 'Senki', %f, %f, %f, 271.884979,306.631988,999.148437, %d, 0)",hazid, Float:px,Float:py,Float:pz, ar);
							hInfo[maxhouses][pX] = px;
							hInfo[maxhouses][pY] = py;
							hInfo[maxhouses][pZ] = pz;
							mysql_tquery(kapcsolat, string66, "idadash", "dd", playerid, whichhouse(playerid));
						}
						else if(hazid == 3)
						{
						    maxhouses++;
						    SendClientMessage(playerid, -1, "Ház létrehozva");
							GetPlayerPos(playerid, Float:px,Float:py,Float:pz);
							format(string66, sizeof string66, "INSERT INTO hazak(ID, InteriorID, HazID, Tulaj, pX, pY, pZ, beX, beY, beZ, Ar, Status) VALUES('',2,%d, 'Senki', %f, %f, %f, 2454.717041,-1700.871582,1013.515197, %d, 0)",hazid, Float:px,Float:py,Float:pz, ar);
							hInfo[maxhouses][pX] = px;
							hInfo[maxhouses][pY] = py;
							hInfo[maxhouses][pZ] = pz;
							mysql_tquery(kapcsolat, string66, "idadash", "dd", playerid, whichhouse(playerid));
						}
						else if(hazid == 4)
						{
						    maxhouses++;
						    SendClientMessage(playerid, -1, "Ház létrehozva");
							GetPlayerPos(playerid, Float:px,Float:py,Float:pz);
							format(string66, sizeof string66, "INSERT INTO hazak(ID, InteriorID, HazID, Tulaj, pX, pY, pZ, beX, beY, beZ, Ar, Status) VALUES('',12,%d, 'Senki', %f, %f, %f, 2324.419921,-1145.568359,1050.710083, %d, 0)",hazid, Float:px,Float:py,Float:pz, ar);
							hInfo[maxhouses][pX] = px;
							hInfo[maxhouses][pY] = py;
							hInfo[maxhouses][pZ] = pz;
							mysql_tquery(kapcsolat, string66, "idadash", "dd", playerid, whichhouse(playerid));
						}
						else if(hazid == 5)
						{
						    maxhouses++;
						    SendClientMessage(playerid, -1, "Ház létrehozva");
							GetPlayerPos(playerid, Float:px,Float:py,Float:pz);
							format(string66, sizeof string66, "INSERT INTO hazak(ID, InteriorID, HazID, Tulaj, pX, pY, pZ, beX, beY, beZ, Ar, Status) VALUES('',3,%d, 'Senki', %f, %f, %f, 964.106994, -53.205497, 1001.124572, %d, 0)",hazid, Float:px,Float:py,Float:pz, ar);
							hInfo[maxhouses][pX] = px;
							hInfo[maxhouses][pY] = py;
							hInfo[maxhouses][pZ] = pz;
							mysql_tquery(kapcsolat, string66, "idadash", "dd", playerid, whichhouse(playerid));
						}
					}
					else SendClientMessage(playerid, -1, "5-nél kisebbnek kell lennie a házidnek");
				}
		}
		else NoAdmin(playerid);
	}
	else NoLogin(playerid);
	return 1;
}

CMD:deletehouse(playerid, params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] == 4)
		{
				new tid;
				new string67[1024];
				if(sscanf(params,"d", tid)) return SendClientMessage(playerid, -1, "Használat: /deletehouse [ID]");
				{
				    if(hInfo[tid][IGID] != 0)
				    {
						for(new i=0; i<MAX_PLAYERS;i++)
						{
							if(hol[i] == 2 && melyik[i] == tid)
							{
								SetPlayerPos(i, hInfo[tid][pX],hInfo[tid][pY],hInfo[tid][pZ]);
								SendClientMessage(i, -1, "A ház ahol tartózkodtál törlésre került!");
					            SetPlayerInterior(i,0);
					            SetPlayerVirtualWorld(i, 0);
					            melyik[i] = 0;
					            hol[i] = 0;
								
							}
						}
					    format(string67, sizeof string67, "DELETE FROM hazak WHERE ID = '%d'",hInfo[tid][DBID]);
					    mysql_tquery(kapcsolat, string67);
					    hInfo[tid][DBID] = -1;
					    hInfo[tid][IGID] = 0;
						hInfo[tid][InteriorID] = -1;
						hInfo[tid][HazID] = -1;
						format(hInfo[tid][Tulaj],40, "");
						hInfo[tid][pX] = -1000.0;
						hInfo[tid][pY] = -1000.0;
						hInfo[tid][pZ] = -1000.0;
						hInfo[tid][beX] = -1000.0;
						hInfo[tid][beY] = -1000.0;
						hInfo[tid][beZ] = -1000.0;
						hInfo[tid][Ar] = 0;
						hInfo[tid][Status] = 0;
						Delete3DTextLabel(hInfo[tid][htext1]);
						Delete3DTextLabel(hInfo[tid][htext2]);
						Delete3DTextLabel(hInfo[tid][htext3]);
						Delete3DTextLabel(hInfo[tid][htext4]);
						Delete3DTextLabel(hInfo[tid][htext5]);
						DestroyPickup(hInfo[tid][PID]);
						hInfo[tid][PID] = -1;
						format(string67, sizeof string67, "Ház sikeresen törölve.");
						SendClientMessage(playerid, -1, string67);
					}
					else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ez a ház nem létezik!");
				}
		}
		else NoAdmin(playerid);
	}
	else NoLogin(playerid);
	return 1;
}

CMD:deleteallhouse(playerid, params[])
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][Adminszint] == 4)
		{
		    new string67[512];
			for(new i; i<MAX_HOUSES; i++)
			{
			    format(string67, sizeof string67, "DELETE FROM hazak WHERE ID = '%d'",hInfo[i][DBID]);
			    mysql_tquery(kapcsolat, string67);
   				hInfo[i][DBID] = -1;
			    hInfo[i][IGID] = -1;
				hInfo[i][InteriorID] = -1;
				hInfo[i][HazID] = -1;
				format(hInfo[i][Tulaj],40, "");
				hInfo[i][pX] = -1000.0;
				hInfo[i][pY] = -1000.0;
				hInfo[i][pZ] = -1000.0;
				hInfo[i][beX] = -1000.0;
				hInfo[i][beY] = -1000.0;
				hInfo[i][beZ] = -1000.0;
				hInfo[i][Ar] = 0;
				hInfo[i][Status] = 0;
				Delete3DTextLabel(hInfo[i][htext1]);
				Delete3DTextLabel(hInfo[i][htext2]);
				Delete3DTextLabel(hInfo[i][htext3]);
				Delete3DTextLabel(hInfo[i][htext4]);
				Delete3DTextLabel(hInfo[i][htext5]);
				DestroyPickup(hInfo[i][PID]);
				hInfo[i][PID] = -1;
			}
			format(string67, sizeof string67, "összes ház törölve.");
		}
		else NoAdmin(playerid);
	}
	else NoLogin(playerid);
	return 1;
}

forward idadash(playerid,houseid);
public idadash(playerid,houseid)
{
		hInfo[houseid][DBID] = cache_insert_id();
		new string65[2048];
		format(string65, sizeof string65, "SELECT * FROM hazak WHERE ID = '%d'",hInfo[houseid][DBID]);
		mysql_tquery(kapcsolat, string65,"adatadash", "dd", playerid, houseid);
		return 1;
}

forward adatadash(playerid, houseid);
public adatadash(playerid, houseid)
{
   		new text4[512], text5[512], text6[512];
	    hInfo[houseid][IGID] = houseid;
		hInfo[houseid][InteriorID] = cache_get_field_content_int(0, "InteriorID");
		hInfo[houseid][HazID] = cache_get_field_content_int(0, "HazID");
		cache_get_field_content(0, "Tulaj", hInfo[houseid][Tulaj], kapcsolat, 40);
		hInfo[houseid][pX] = cache_get_field_content_float(0, "pX");
		hInfo[houseid][pY] = cache_get_field_content_float(0, "pY");
		hInfo[houseid][pZ] = cache_get_field_content_float(0, "pZ");
		hInfo[houseid][beX] = cache_get_field_content_float(0, "beX");
		hInfo[houseid][beY] = cache_get_field_content_float(0, "beY");
		hInfo[houseid][beZ] = cache_get_field_content_float(0, "beZ");
		hInfo[houseid][Ar] = cache_get_field_content_int(0, "Ar");
		hInfo[houseid][Status] = cache_get_field_content_int(0, "Status");
		
		hInfo[houseid][PID] = CreatePickup(1273, 1, hInfo[houseid][pX], hInfo[houseid][pY], hInfo[houseid][pZ], 0);
		
		if(egyezik(hInfo[houseid][Tulaj],"Senki"))
		{
	            format(text4, sizeof text4, "Állapot: Eladó");
	            format(text5, sizeof text5, "Tulajdonos: Senki");
	            format(text6, sizeof text6, "Ár: %d BitCoin", hInfo[houseid][Ar]);
		}
		else
		{
  			if(hInfo[houseid][Status] == 1)
	    	{
      			format(text4, sizeof text4, "Állapot: Zárva");
			}
			else
			{
   				format(text4, sizeof text4, "Állapot: Nyitva");
   			}
			new tulajstr[128];
			format(tulajstr, sizeof tulajstr, hInfo[houseid][Tulaj]);
			format(text5, sizeof text5, "Tulajdonos: %s", tulajstr);
   			
		}
		new idtxt1[30];
		format(idtxt1, sizeof idtxt1, "ID: %d",houseid);
		
		hInfo[houseid][htext1] = Create3DTextLabel(text5, -1,hInfo[houseid][pX],hInfo[houseid][pY],hInfo[houseid][pZ]+0.2,10.0,0,0);
		hInfo[houseid][htext2] = Create3DTextLabel(text4, -1,hInfo[houseid][pX],hInfo[houseid][pY],hInfo[houseid][pZ],10.0,0,0);
		hInfo[houseid][htext3] = Create3DTextLabel(text6, -1,hInfo[houseid][pX],hInfo[houseid][pY],hInfo[houseid][pZ]-0.2,10.0,0,0);

		hInfo[houseid][htext4] = Create3DTextLabel("Nyomj ALT-ot a dialog előhozásához.", -1,hInfo[houseid][beX],hInfo[houseid][beY],hInfo[houseid][beZ],10.0,hInfo[houseid][DBID],0);
		
		hInfo[maxhouses][htext5] = Create3DTextLabel(idtxt1, -1,hInfo[maxhouses][pX],hInfo[maxhouses][pY],hInfo[maxhouses][pZ]+0.4,10.0,0,0);

		new hstat[2048];
		format(hstat, sizeof hstat, "DBID: %d, IGID: %d, InteriorID: %d, HázID: %d, Tulaj: %s\nPzX: %f, PzY: %f, PzZ: %f",hInfo[houseid][DBID], hInfo[houseid][IGID], hInfo[houseid][InteriorID],hInfo[houseid][HazID], hInfo[houseid][Tulaj], hInfo[houseid][pX],hInfo[houseid][pY],hInfo[houseid][pZ]);
		SendClientMessage(playerid, -1, hstat);
		format(hstat, sizeof hstat,"[AdmCmd] %s %s létrehozott egy házat. (DBID: %d)",alevel[pInfo[playerid][Adminszint]], pname(playerid),hInfo[houseid][DBID]);
		Amessage(hstat, 1);
		return 1;
}


CMD:hazak(playerid)
{
    SendClientMessage(playerid, -1, "HázID-k: 1: Kicsi, 2: Kicsi 3: Közepes 4: Közepes, 5: Hatalmas");
}

forward LoadHouses();
public LoadHouses()
{
	new y;
	if(cache_get_row_count() != 0)
	{
		while(y < cache_get_row_count())
		{
		    maxhouses++;
		    hInfo[maxhouses][IGID] = maxhouses;
			hInfo[maxhouses][DBID] = cache_get_field_content_int(y, "ID");
			hInfo[maxhouses][InteriorID] = cache_get_field_content_int(y, "InteriorID");
			hInfo[maxhouses][HazID] = cache_get_field_content_int(y, "HazID");
			cache_get_field_content(y, "Tulaj",hInfo[maxhouses][Tulaj],kapcsolat,40);
			hInfo[maxhouses][pX] = cache_get_field_content_float(y, "pX");
			hInfo[maxhouses][pY] = cache_get_field_content_float(y, "pY");
			hInfo[maxhouses][pZ] = cache_get_field_content_float(y, "pZ");
			hInfo[maxhouses][beX] = cache_get_field_content_float(y, "beX");
			hInfo[maxhouses][beY] = cache_get_field_content_float(y, "beY");
			hInfo[maxhouses][beZ] = cache_get_field_content_float(y, "beZ");
			hInfo[maxhouses][Ar] = cache_get_field_content_int(y, "Ar");
			hInfo[maxhouses][Status] = cache_get_field_content_int(y, "Status");
			hInfo[maxhouses][PID] = CreatePickup(1273, 1, hInfo[maxhouses][pX], hInfo[maxhouses][pY], hInfo[maxhouses][pZ], 0);
			new tulajalap[40];
			new text1[512], text2[512], text3[512], idtxt[30];
			format(tulajalap, sizeof tulajalap, "Senki");
			if(egyezik(hInfo[maxhouses][Tulaj],tulajalap))
			{
	            format(text1, sizeof text1, "Állapot: Eladó");
	            format(text2, sizeof text2, "Tulajdonos: Senki");
	            format(text3, sizeof text3, "Ár: %d BitCoin", hInfo[maxhouses][Ar]);
			}
			else
			{
			    if(hInfo[maxhouses][Status] == 1)
			    {
                    format(text1, sizeof text1, "Állapot: Zárva");
				}
				else
				{
                    format(text1, sizeof text1, "Állapot: Nyitva");
				}
				new tulajstr1[128];
				format(tulajstr1, sizeof tulajstr1, hInfo[maxhouses][Tulaj]);
	            format(text2, sizeof text2, "Tulajdonos: %s", tulajstr1);
			}
			format(idtxt, sizeof idtxt, "ID: %d",maxhouses);
			hInfo[maxhouses][htext1] = Create3DTextLabel(text1, -1,hInfo[maxhouses][pX],hInfo[maxhouses][pY],hInfo[maxhouses][pZ]+0.2,10.0,0,0); //állapot
			hInfo[maxhouses][htext2] = Create3DTextLabel(text2, -1,hInfo[maxhouses][pX],hInfo[maxhouses][pY],hInfo[maxhouses][pZ],10.0,0,0); //Tulaj
			hInfo[maxhouses][htext3] = Create3DTextLabel(text3, -1,hInfo[maxhouses][pX],hInfo[maxhouses][pY],hInfo[maxhouses][pZ]-0.2,10.0,0,0); //ár

			hInfo[maxhouses][htext4] = Create3DTextLabel("Nyomj ALT-ot a dialog előhozásához.", -1,hInfo[maxhouses][beX],hInfo[maxhouses][beY],hInfo[maxhouses][beZ],10.0,hInfo[maxhouses][DBID],0);
			hInfo[maxhouses][htext5] = Create3DTextLabel(idtxt, -1,hInfo[maxhouses][pX],hInfo[maxhouses][pY],hInfo[maxhouses][pZ]+0.4,10.0,0,0);
			y++;
		}
		printf("[SDM]: Házak betöltve: %d",maxhouses);
	}
	else printf("[SDM]: Nincs betölthető ház!");
	return 1;
}



forward LoadVehicles();
public LoadVehicles()
{
	new x;
	if(cache_get_row_count() != 0)
	{
		while(x < cache_get_row_count())
		{
			maxcars++;
			vInfo[maxcars][DBID] = cache_get_field_content_int(x, "ID");
	        vInfo[maxcars][modelid] = cache_get_field_content_int(x, "modelid");
	        vInfo[maxcars][vx] = cache_get_field_content_int(x, "vx");
	        vInfo[maxcars][vy] = cache_get_field_content_int(x, "vy");
	        vInfo[maxcars][vz] = cache_get_field_content_int(x, "vz");
	        vInfo[maxcars][va] = cache_get_field_content_int(x, "va");
	        vInfo[maxcars][vcolor1] = cache_get_field_content_int(x, "vcolor1");
	        vInfo[maxcars][vcolor2] = cache_get_field_content_int(x, "vcolor2");
	  		cache_get_field_content(x, "tulaj",vInfo[maxcars][tulaj],kapcsolat,40);
	  		cache_get_field_content(x, "rszam", vInfo[maxcars][rszam], kapcsolat, 7);
	  		cache_get_field_content(x, "csapat", vInfo[maxcars][csapat], kapcsolat, 40);
	  		vInfo[maxcars][vid] = CreateVehicle(vInfo[maxcars][modelid],vInfo[maxcars][vx],vInfo[maxcars][vy],vInfo[maxcars][vz],vInfo[maxcars][va],vInfo[maxcars][vcolor1],vInfo[maxcars][vcolor2], -1);
			SetVehicleNumberPlate(maxcars, vInfo[maxcars][rszam]);
			acar[maxcars] = false;
			x++;
		}

	}
	new printf1[128];
	format(printf1, sizeof printf1, "[SDM] Járművek betöltve : %d", maxcars);
	printf(printf1);
}

forward LoadMusic();
public LoadMusic()
{
	new y;
	maxmusic = 0;
	if(cache_get_row_count() != 0)
	{
		while(y < cache_get_row_count())
		{
			maxmusic++;
			format(mInfo[maxmusic][Cim], 300,"");
			format(mInfo[maxmusic][URL], 1000,"");
			mInfo[maxmusic][DBID] = 0;

			mInfo[maxmusic][DBID] = cache_get_field_content_int(y, "ID");
	        cache_get_field_content(y, "cim",mInfo[maxmusic][Cim],kapcsolat,300);
	        cache_get_field_content(y, "url",mInfo[maxmusic][URL],kapcsolat,1000);
			y++;
		}

	}
	new printf2[128];
	format(printf2, sizeof printf2, "[SDM] Zenék betöltve : %d", maxmusic);
	printf(printf2);
}


forward VehicleOccupied(vehicleid);
public VehicleOccupied(vehicleid)
{
	for(new i=0;i<MAX_PLAYERS;i++)
	{
		if(IsPlayerInVehicle(i,vehicleid)) return 1;
	}
	return 0;
}

CMD:foglalt(playerid, params[])
{
	new kid;
	if(sscanf(params,"d", kid)) return SendClientMessage(playerid, -1, "Használat: /foglalt [ID]");
	{
        if(VehicleOccupied(kid))
        {
			SendClientMessage(playerid, -1, "Ez a kocsi foglalt!");
		}
		else
		{
            SendClientMessage(playerid, -1, "Ez a kocsi nem foglalt!");
		}
	}
	return 1;
}

stock GetVehicleModelIDFromName(vname[])
{
	for(new i = 0; i < 211; i++)
	{
		if(strfind(aVehicleNames[i], vname, true) != -1)
		return i + 400;
	}
	return -1;
}

stock GetXYInFrontOfPlayer(playerid, &Float:x2, &Float:y2, Float:distance)
{
	new Float:a;

	GetPlayerPos(playerid, x2, y2, a);
	GetPlayerFacingAngle(playerid, a);

	if(GetPlayerVehicleID(playerid))
	{
		GetVehicleZAngle(GetPlayerVehicleID(playerid), a);
	}

	x2 += (distance * floatsin(-a, degrees));
	y2 += (distance * floatcos(-a, degrees));
}


forward ajoff(playerid);
public ajoff(playerid)
{
	pInfo[playerid][RemainTime]--;
	new ajtext[30];
	format(ajtext, sizeof ajtext, "%d perc van hátra.", pInfo[playerid][RemainTime]);
	TextDrawSetString(Textdraw5[playerid],ajtext);
	TextDrawShowForPlayer(playerid, Textdraw5[playerid]);
    if(pInfo[playerid][RemainTime] <= 0)
	{
		SpawnPlayer(playerid);
    	pInfo[playerid][AJ] = 0;
    	pInfo[playerid][RemainTime] = 0;
        KillTimer(AJTimer[playerid]);
        TextDrawHideForPlayer(playerid,Textdraw5[playerid]);
   	 	GameTextForPlayer(playerid, "Letöltötted a büntetésed! Máskor ne tégy rosszat!", 5000, 3);
    }
    return 1;
}

CMD:ajtime(playerid)
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][AJ] == 1)
		{
			new ajtext[128];
			format(ajtext, sizeof ajtext, "{FFFF00}Jelenleg {aa20bf}%d {FFFF00}perced van hátra az AJ-bol.", pInfo[playerid][RemainTime]);
			SendClientMessage(playerid, -1, ajtext);
		}
		else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Nem vagy AJ-ben.");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:money(playerid)
{
	if(Belepve[playerid] == true)
	{
		new moneytext[128];
		format(moneytext, sizeof moneytext, "{FFFF00}Jelenleg {aa20bf}%d {FFFF00}BitCoin-od van.", pInfo[playerid][Penz]);
		SendClientMessage(playerid, -1, moneytext);
	}
	else NoLogin(playerid);
	return 1;
}

CMD:stat(playerid)
{
	if(Belepve[playerid] == true)
	{
	    new stattext[1024];
	    new kellmeg = pInfo[playerid][Szint] * LEVEL_XP;
	    format(stattext, sizeof stattext, "{ffffff}Név:\t{0be5ed}%s\n{ffffff}Pénz:\t{0be5ed}%d {ffffff}BitCoin\nAdminszint:\t{0be5ed}%s\n{ffffff}Szint:\t{0be5ed}%d\n{ffffff}XP:\t{0be5ed}%d{ffffff}/{0be5ed}%d\n{ffffff}Kickek:\t{0be5ed}%d\n{ffffff}AJ-k:\t{0be5ed}%d\n", pname(playerid), pInfo[playerid][Penz], alevel[pInfo[playerid][Adminszint]], pInfo[playerid][Szint],pInfo[playerid][XP], kellmeg, pInfo[playerid][Kickek], pInfo[playerid][Ajk]);
		ShowPlayerDialog(playerid, stat, DIALOG_STYLE_MSGBOX, "Statisztikád",stattext,"Kilépés","");
	}
	else NoLogin(playerid);
	return 1;
}

CMD:team(playerid)
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][AJ] == 0)
		{
		    new classtxt[254];
		    format(classtxt, sizeof classtxt, "[AdmCmd] %s csapatot váltott.",pname(playerid));
		    Amessage(classtxt, 1);
			szallit[playerid] = false;
			ForceClassSelection(playerid);
		    TogglePlayerSpectating(playerid, true);
		    TogglePlayerSpectating(playerid, false);
		}
		else AJban(playerid);
	}
 	else NoLogin(playerid);
 	return 1;
}

CMD:fegyver(playerid,param[]) //ez legyen sima /dm
{
    if(Belepve[playerid] == true)
 	{
		if(csomagvan[playerid] == 0)
  		{
  			ShowPlayerDialog(playerid, fegyver1, DIALOG_STYLE_LIST, "Válassz csomagot", "[1]-M4,MP5,Dezi\n[2]-M4,UZI,Colt45\n[3]-M4,Tec9,Hangtompítás pisztoly\n[4]-M4,Shoti,Dezi\n[5]-M4,Fűrészelt shoti, Colt45\n[6]-M4,Automata shoti,Hangtompítás pissztoly\n[7]-AK47,MP5,Dezi\n[8]-AK47,UZI,Colt45\n-Következő-", "Kiválaszt", "Kilépés");
     		//ShowPlayerDialog(playerid, fegyver, DIALOG_STYLE_LIST, "Válassz csomagot", "[10]-AK47,Shoti,Dezi\n[11]-AK47,Fűrészelt shoti, Colt45\n[12]-AK47,Automata shoti,Hangtompítás pisztoly\n[13]-Sniper,MP5,Dezi\n[14]-Sniper,UZI,Colt45\n[15]-Sniper,Tec9,Hangtompítás pisztoly\n[16]-Sniper,Shoti,Dezi\n[17]-Sniper,Fűrészelt shoti, Colt45\n[18]-Sniper,Automata shoti,Hangtompítás pisztoly", "<<", "Kilépés");}
		}
	}
	else NoLogin(playerid);
	return 1;
}

CMD:truckjob(playerid)
{
	if(Belepve[playerid] == true)
	{
		if(pInfo[playerid][AJ] == 0)
		{
		    if(egyezik(team[playerid],"CIVIL"))
		    {
			    if(szallit[playerid] == false)
			    {
			        new munkajarmu = GetPlayerVehicleID(playerid);
					if(egyezik("Munka1", vInfo[munkajarmu][tulaj]))
					{
		                if(IsTrailerAttachedToVehicle(munkajarmu))
		                {
		                    new rand = random(sizeof(tpos));
		                    SetPlayerCheckpoint(playerid,tpos[rand][0],tpos[rand][1],tpos[rand][2],5.0);
		                    SendClientMessage(playerid, COLOR_YELLOW, "Pozíció megjelölve, szállítsd le az árut.");
		                    szallit[playerid] = true;
						}
						else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Nincs utánfutó hozzá csatolva a kamionodhoz.");
					}
					else
					{
		                SendClientMessage(playerid, COLOR_ORANGE, "Hiba: A munka elkezdéséhez szükséged lesz egy kamionra!");
		                SetPlayerCheckpoint(playerid, 914.7860,-1222.2496,16.9766, 5.0);
					}
				}
				else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Már van egy aktív fuvarod. Előbb szállítsd le azt.");

			}
			else SendClientMessage(playerid, COLOR_ORANGE, "Hiba: Ezt a munkát csak civilek csinálhatják.");

		}
		else AJban(playerid);
	}
 	else NoLogin(playerid);
 	return 1;
}

forward AdminChat(const string[]);
public AdminChat(const string[])
{
	for(new i = 0; i < MAX_PLAYERS; i++)
	{
		if(Belepve[i] == true)
		{
			if(pInfo[i][Adminszint] >= 1)
			{
				SendClientMessage(i,COLOR_YELLOW,string);
			}
		}
	}
	return 1;
}

forward FejlesztoChat(const string[]);
public FejlesztoChat(const string[])
{
	for(new i = 0; i < MAX_PLAYERS; i++)
	{
		if(Belepve[i] == true)
		{
			if(pInfo[i][Adminszint] == 4)
			{
				SendClientMessage(i,COLOR_YELLOW,string);
			}
		}
	}
	return 1;
}

public Amessage(const string[], adminlevel)
{
	for(new i = 0; i < MAX_PLAYERS; i++)
	{
		if(Belepve[i] == true)
		{
			if(pInfo[i][Adminszint] >= adminlevel)
			{
				SendClientMessage(i,COLOR_TOMATO,string);
				printf(string);
			}
		}
	}
}

CMD:me(playerid,params[]) //Ezt a parancsot hívja meg néhány helyen a fenti függvény
{
    new szoveg[256],szoveg2[256];
    if(sscanf(params,"s[256]",szoveg)) return SendClientMessage(playerid,-1,"HASZNÁLAT: /me [Cselekvés]");
    format(szoveg2,256,"* %s *",szoveg);
	format(szoveg,256,"* %s %s ",pname(playerid),params);
	SendClosestMessage(playerid,0x83BFBFAA,szoveg);
    SetPlayerChatBubble(playerid, szoveg2, 0x83BFBFAA, 20.0, 5000);
	return 1;
}

stock SendClosestMessage(playerid,color,message[]) //Függvény: Közeli üzenet küldése (kell a /do parancshoz)
{
	new Float:x2,Float:y2,Float:z2;
	GetPlayerPos(playerid,x2,y2,z2);

	for(new i = 0; i < MAX_PLAYERS; i++)
	{
		if(IsPlayerInRangeOfPoint(i,15,x2,y2,z2))
		{
		    SendClientMessage(i,color,message);
		}
	}
}


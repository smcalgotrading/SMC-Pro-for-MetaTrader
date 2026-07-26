//+------------------------------------------------------------------+
//|                                      SMC_Pro_Public_Demo.mq4     |
//|                     Clean-room public interface demonstration    |
//|                         Copyright 2026 Hamid Haddadian            |
//+------------------------------------------------------------------+
#property copyright "Copyright 2026 Hamid Haddadian"
#property link      "https://github.com/smcalgotrading/SMC-Pro-for-MetaTrader"
#property version   "1.00"
#property strict
#property description "Public UI demo only. Synthetic data. No analysis, trading, network, files, DLLs, models, or dataset export."

input bool StartInDarkTheme = true;
input int  RefreshSeconds   = 2;
input int  XOffset          = 10;
input int  YOffset          = 20;
input int  InterfaceScale   = 100;

#define UI_PREFIX "SMCPD_"

bool g_dark = true;
bool g_show_structure = true;
bool g_show_strength = true;
bool g_show_watchlist = true;
bool g_show_timing = true;
bool g_show_risk = true;
bool g_show_dataset = true;
bool g_show_system = true;
int  g_tick = 0;

color g_bg;
color g_panel;
color g_panel_alt;
color g_border;
color g_text;
color g_muted;
color g_green;
color g_red;
color g_yellow;
color g_blue;

int S(const int value)
  {
   int scale=InterfaceScale;
   if(scale<70) scale=70;
   if(scale>140) scale=140;
   return (value*scale)/100;
  }

void SetPalette()
  {
   if(g_dark)
     {
      g_bg        = C'12,18,30';
      g_panel     = C'21,30,47';
      g_panel_alt = C'27,39,59';
      g_border    = C'55,75,101';
      g_text      = C'232,239,248';
      g_muted     = C'151,166,187';
      g_green     = C'74,222,128';
      g_red       = C'248,113,113';
      g_yellow    = C'250,204,21';
      g_blue      = C'96,165,250';
     }
   else
     {
      g_bg        = C'235,241,247';
      g_panel     = C'255,255,255';
      g_panel_alt = C'242,246,250';
      g_border    = C'172,187,204';
      g_text      = C'25,38,55';
      g_muted     = C'88,105,124';
      g_green     = C'22,163,74';
      g_red       = C'220,38,38';
      g_yellow    = C'202,138,4';
      g_blue      = C'37,99,235';
     }
  }

string N(const string name)
  {
   return UI_PREFIX+name;
  }

void DeleteUI()
  {
   for(int i=ObjectsTotal(0,-1,-1)-1;i>=0;i--)
     {
      string name=ObjectName(0,i,-1,-1);
      if(StringFind(name,UI_PREFIX,0)==0)
         ObjectDelete(0,name);
     }
  }

bool Rectangle(const string name,const int x,const int y,const int w,const int h,const color fill,const color edge)
  {
   string id=N(name);
   if(!ObjectCreate(0,id,OBJ_RECTANGLE_LABEL,0,0,0)) return false;
   ObjectSetInteger(0,id,OBJPROP_CORNER,CORNER_LEFT_UPPER);
   ObjectSetInteger(0,id,OBJPROP_XDISTANCE,XOffset+S(x));
   ObjectSetInteger(0,id,OBJPROP_YDISTANCE,YOffset+S(y));
   ObjectSetInteger(0,id,OBJPROP_XSIZE,S(w));
   ObjectSetInteger(0,id,OBJPROP_YSIZE,S(h));
   ObjectSetInteger(0,id,OBJPROP_BGCOLOR,fill);
   ObjectSetInteger(0,id,OBJPROP_COLOR,edge);
   ObjectSetInteger(0,id,OBJPROP_BORDER_TYPE,BORDER_FLAT);
   ObjectSetInteger(0,id,OBJPROP_WIDTH,1);
   ObjectSetInteger(0,id,OBJPROP_BACK,false);
   ObjectSetInteger(0,id,OBJPROP_SELECTABLE,false);
   ObjectSetInteger(0,id,OBJPROP_HIDDEN,true);
   return true;
  }

bool Label(const string name,const string text,const int x,const int y,const int size,const color clr,const ENUM_ANCHOR_POINT anchor=ANCHOR_LEFT_UPPER)
  {
   string id=N(name);
   if(!ObjectCreate(0,id,OBJ_LABEL,0,0,0)) return false;
   ObjectSetInteger(0,id,OBJPROP_CORNER,CORNER_LEFT_UPPER);
   ObjectSetInteger(0,id,OBJPROP_ANCHOR,anchor);
   ObjectSetInteger(0,id,OBJPROP_XDISTANCE,XOffset+S(x));
   ObjectSetInteger(0,id,OBJPROP_YDISTANCE,YOffset+S(y));
   ObjectSetInteger(0,id,OBJPROP_COLOR,clr);
   ObjectSetInteger(0,id,OBJPROP_FONTSIZE,MathMax(7,S(size)));
   ObjectSetString(0,id,OBJPROP_FONT,"Tahoma");
   ObjectSetString(0,id,OBJPROP_TEXT,text);
   ObjectSetInteger(0,id,OBJPROP_SELECTABLE,false);
   ObjectSetInteger(0,id,OBJPROP_HIDDEN,true);
   return true;
  }

bool Button(const string name,const string text,const int x,const int y,const int w,const int h,const bool active=true)
  {
   string id=N(name);
   if(!ObjectCreate(0,id,OBJ_BUTTON,0,0,0)) return false;
   ObjectSetInteger(0,id,OBJPROP_CORNER,CORNER_LEFT_UPPER);
   ObjectSetInteger(0,id,OBJPROP_XDISTANCE,XOffset+S(x));
   ObjectSetInteger(0,id,OBJPROP_YDISTANCE,YOffset+S(y));
   ObjectSetInteger(0,id,OBJPROP_XSIZE,S(w));
   ObjectSetInteger(0,id,OBJPROP_YSIZE,S(h));
   ObjectSetInteger(0,id,OBJPROP_BGCOLOR,active?g_panel_alt:g_panel);
   ObjectSetInteger(0,id,OBJPROP_COLOR,active?g_text:g_muted);
   ObjectSetInteger(0,id,OBJPROP_BORDER_COLOR,active?g_blue:g_border);
   ObjectSetInteger(0,id,OBJPROP_FONTSIZE,MathMax(7,S(8)));
   ObjectSetString(0,id,OBJPROP_FONT,"Tahoma");
   ObjectSetString(0,id,OBJPROP_TEXT,text);
   ObjectSetInteger(0,id,OBJPROP_SELECTABLE,false);
   ObjectSetInteger(0,id,OBJPROP_HIDDEN,true);
   return true;
  }

void PanelFrame(const string key,const string title,const int x,const int y,const int w,const int h)
  {
   Rectangle(key+"_BOX",x,y,w,h,g_panel,g_border);
   Rectangle(key+"_HEAD",x,y,w,27,g_panel_alt,g_border);
   Label(key+"_TITLE",title,x+10,y+6,9,g_text);
  }

int SyntheticValue(const int index,const int span)
  {
   int safe_span=span;
   if(safe_span<1) safe_span=1;
   int seed=(int)(TimeLocal()%100000)+g_tick*7+index*31;
   return seed%safe_span;
  }

string Direction(const int index)
  {
   int v=SyntheticValue(index,3);
   if(v==0) return "UP";
   if(v==1) return "RANGE";
   return "DOWN";
  }

color DirectionColor(const string value)
  {
   if(value=="UP") return g_green;
   if(value=="DOWN") return g_red;
   return g_yellow;
  }

void DrawToolbar()
  {
   Rectangle("BACKGROUND",0,0,1120,545,g_bg,g_bg);
   Rectangle("TOOLBAR",0,0,1120,38,g_panel,g_border);
   Label("BRAND","SMC PRO  |  PUBLIC DEMO",12,8,11,g_text);
   Label("MODE","SYNTHETIC / OFFLINE / NO EXECUTION",230,10,8,g_yellow);

   Button("BTN_STRUCTURE","STRUCT",560,6,66,26,g_show_structure);
   Button("BTN_STRENGTH","RSOC",630,6,58,26,g_show_strength);
   Button("BTN_WATCH","WATCH",692,6,58,26,g_show_watchlist);
   Button("BTN_TIMING","TIME",754,6,54,26,g_show_timing);
   Button("BTN_RISK","MM",812,6,44,26,g_show_risk);
   Button("BTN_DATASET","DATA/ML",860,6,68,26,g_show_dataset);
   Button("BTN_SYSTEM","SYS",932,6,44,26,g_show_system);
   Button("BTN_THEME",g_dark?"LIGHT":"DARK",980,6,58,26,true);
   Button("BTN_RESET","RESET",1042,6,68,26,true);
  }

void DrawStructurePanel()
  {
   if(!g_show_structure) return;
   const int x=0,y=46,w=520,h=230;
   PanelFrame("STRUCTURE","MULTI-TIMEFRAME MARKET STRUCTURE",x,y,w,h);
   Label("STRUCT_H1","TF",x+12,y+38,8,g_muted);
   Label("STRUCT_H2","STRUCTURE",x+58,y+38,8,g_muted);
   Label("STRUCT_H3","CHOCH",x+155,y+38,8,g_muted);
   Label("STRUCT_H4","LIQUIDITY",x+230,y+38,8,g_muted);
   Label("STRUCT_H5","OB / FVG",x+330,y+38,8,g_muted);
   Label("STRUCT_H6","STATE",x+425,y+38,8,g_muted);

   string tf[7]={"M1","M5","M15","M30","H1","H4","D1"};
   for(int i=0;i<7;i++)
     {
      int row=y+59+i*22;
      string dir=Direction(i+1);
      color dc=DirectionColor(dir);
      string choch=(SyntheticValue(i+20,4)==0)?"SEEN":"--";
      string liq=(SyntheticValue(i+40,2)==0)?"BSL":"SSL";
      string zone=(SyntheticValue(i+60,3)==0)?"OB":((SyntheticValue(i+60,3)==1)?"FVG":"--");
      string state=(SyntheticValue(i+80,4)==0)?"WAIT":"DEMO";
      Rectangle("STRUCT_ROW_"+(string)i,x+8,row-3,w-16,19,(i%2==0)?g_panel_alt:g_panel,g_panel);
      Label("STRUCT_TF_"+(string)i,tf[i],x+15,row,8,g_text);
      Label("STRUCT_DIR_"+(string)i,dir,x+58,row,8,dc);
      Label("STRUCT_CHOCH_"+(string)i,choch,x+155,row,8,(choch=="SEEN")?g_blue:g_muted);
      Label("STRUCT_LIQ_"+(string)i,liq,x+230,row,8,(liq=="BSL")?g_green:g_red);
      Label("STRUCT_ZONE_"+(string)i,zone,x+330,row,8,g_yellow);
      Label("STRUCT_STATE_"+(string)i,state,x+425,row,8,g_muted);
     }
   Label("STRUCT_NOTE","Visual states only - no SMC formulas are included.",x+12,y+h-20,8,g_red);
  }

void DrawStrengthPanel()
  {
   if(!g_show_strength) return;
   const int x=528,y=46,w=286,h=230;
   PanelFrame("STRENGTH","CURRENCY STRENGTH (SYNTHETIC)",x,y,w,h);
   string ccy[8]={"AUD","CAD","CHF","EUR","GBP","JPY","NZD","USD"};
   for(int i=0;i<8;i++)
     {
      int row=y+39+i*22;
      int val=SyntheticValue(i+100,17)-8;
      color vc=(val>1)?g_green:((val<-1)?g_red:g_yellow);
      string sign=(val>0)?"+":"";
      Label("STRENGTH_CCY_"+(string)i,ccy[i],x+12,row,8,g_text);
      Rectangle("STRENGTH_TRACK_"+(string)i,x+55,row+2,150,10,g_panel_alt,g_border);
      int bar=(int)MathAbs(val)*8;
      if(bar<4) bar=4;
      int barx=(val>=0)?x+130:x+130-bar;
      Rectangle("STRENGTH_BAR_"+(string)i,barx,row+3,bar,8,vc,vc);
      Label("STRENGTH_VAL_"+(string)i,sign+(string)val,x+224,row,8,vc);
     }
   Label("STRENGTH_NOTE","Not calculated from 28 FX pairs.",x+12,y+h-20,8,g_red);
  }

void DrawWatchlistPanel()
  {
   if(!g_show_watchlist) return;
   const int x=822,y=46,w=298,h=230;
   PanelFrame("WATCH","WATCHLIST / RELATIVE PAIR VIEW",x,y,w,h);
   string sym[8]={"EURUSD","GBPUSD","USDJPY","XAUUSD","AUDUSD","USDCAD","NZDUSD","USDCHF"};
   for(int i=0;i<8;i++)
     {
      int row=y+39+i*22;
      string dir=Direction(i+200);
      int score=45+SyntheticValue(i+230,51);
      color dc=DirectionColor(dir);
      Rectangle("WATCH_ROW_"+(string)i,x+8,row-3,w-16,19,(i%2==0)?g_panel_alt:g_panel,g_panel);
      Label("WATCH_SYM_"+(string)i,sym[i],x+13,row,8,g_text);
      Label("WATCH_DIR_"+(string)i,dir,x+105,row,8,dc);
      Label("WATCH_SCORE_"+(string)i,"Score "+(string)score,x+182,row,8,g_muted);
     }
   Label("WATCH_NOTE","No Market Watch or price reads.",x+12,y+h-20,8,g_red);
  }

void DrawTimingPanel()
  {
   if(!g_show_timing) return;
   const int x=0,y=284,w=264,h=220;
   PanelFrame("TIMING","TIMING / SESSION CONTEXT",x,y,w,h);
   string item[6]={"Asia Session","London Session","New York Session","ICT Kill Zones","Daily Cycle","Weekly Cycle"};
   for(int i=0;i<6;i++)
     {
      int row=y+41+i*24;
      string status=(SyntheticValue(i+300,3)==0)?"ACTIVE":"REFERENCE";
      color sc=(status=="ACTIVE")?g_green:g_muted;
      Label("TIMING_NAME_"+(string)i,item[i],x+12,row,8,g_text);
      Label("TIMING_STATE_"+(string)i,status,x+157,row,8,sc);
     }
   Label("TIMING_NOTE","Display simulation only.",x+12,y+h-20,8,g_red);
  }

void DrawRiskPanel()
  {
   if(!g_show_risk) return;
   const int x=272,y=284,w=264,h=220;
   PanelFrame("RISK","MONEY / POSITION MANAGEMENT",x,y,w,h);
   string left[7]={"Sizing mode","Risk value","Calculated lot","R/R planner","Open positions","Daily P&L","Execution"};
   string right[7]={"SIMULATION","0.50%","LOCKED","1 : 3 demo","NOT READ","NOT READ","DISABLED"};
   for(int i=0;i<7;i++)
     {
      int row=y+41+i*23;
      Label("RISK_L_"+(string)i,left[i],x+12,row,8,g_muted);
      color rc=(right[i]=="DISABLED")?g_red:((i==0)?g_blue:g_text);
      Label("RISK_R_"+(string)i,right[i],x+140,row,8,rc);
     }
   Rectangle("RISK_DISABLED",x+10,y+h-35,w-20,23,g_panel_alt,g_red);
   Label("RISK_DISABLED_TEXT","BUY / SELL / CLOSE APIs REMOVED",x+22,y+h-30,8,g_red);
  }

void DrawDatasetPanel()
  {
   if(!g_show_dataset) return;
   const int x=544,y=284,w=286,h=220;
   PanelFrame("DATASET","DATASET / ML RESEARCH BRIDGE",x,y,w,h);
   string left[7]={"Feature groups","CSV export","Live situations","Prediction reader","Model loader","Training data","Output mode"};
   string right[7]={"CONCEPTUAL","OFF","OFF","OFF","NONE","SYNTHETIC","UI ONLY"};
   for(int i=0;i<7;i++)
     {
      int row=y+41+i*23;
      Label("DATA_L_"+(string)i,left[i],x+12,row,8,g_muted);
      color rc=(right[i]=="OFF" || right[i]=="NONE")?g_red:((right[i]=="SYNTHETIC")?g_yellow:g_text);
      Label("DATA_R_"+(string)i,right[i],x+158,row,8,rc);
     }
   Label("DATA_NOTE","No schemas, features, thresholds, or datasets.",x+12,y+h-20,8,g_red);
  }

void DrawSystemPanel()
  {
   if(!g_show_system) return;
   const int x=838,y=284,w=282,h=220;
   PanelFrame("SYSTEM","NEWS / SYSTEM SAFETY",x,y,w,h);
   string left[7]={"ForexFactory feed","Network calls","DLL imports","File access","Indicator bridge","Trading functions","Private includes"};
   string right[7]={"OFF","NONE","NONE","NONE","NONE","NONE","NONE"};
   for(int i=0;i<7;i++)
     {
      int row=y+41+i*23;
      Label("SYSTEM_L_"+(string)i,left[i],x+12,row,8,g_muted);
      Label("SYSTEM_R_"+(string)i,right[i],x+180,row,8,g_red);
     }
   Rectangle("SYSTEM_SAFE",x+10,y+h-35,w-20,23,g_panel_alt,g_green);
   Label("SYSTEM_SAFE_TEXT","SAFE PUBLIC INTERFACE SHELL",x+31,y+h-30,8,g_green);
  }

void DrawFooter()
  {
   Rectangle("FOOTER",0,512,1120,33,g_panel,g_border);
   Label("FOOTER_LEFT","Educational portfolio demo - not financial advice - not a trading system",12,521,8,g_muted);
   Label("FOOTER_RIGHT","github.com/smcalgotrading",884,521,8,g_blue);
  }

void BuildUI()
  {
   DeleteUI();
   SetPalette();
   DrawToolbar();
   DrawStructurePanel();
   DrawStrengthPanel();
   DrawWatchlistPanel();
   DrawTimingPanel();
   DrawRiskPanel();
   DrawDatasetPanel();
   DrawSystemPanel();
   DrawFooter();
   ChartRedraw(0);
  }

void ResetPanels()
  {
   g_show_structure=true;
   g_show_strength=true;
   g_show_watchlist=true;
   g_show_timing=true;
   g_show_risk=true;
   g_show_dataset=true;
   g_show_system=true;
  }

int OnInit()
  {
   g_dark=StartInDarkTheme;
   int seconds=RefreshSeconds;
   if(seconds<1) seconds=1;
   EventSetTimer(seconds);
   BuildUI();
   Print("SMC Pro Public Demo loaded: synthetic UI only; execution and data access are disabled.");
   return(INIT_SUCCEEDED);
  }

void OnDeinit(const int reason)
  {
   EventKillTimer();
   DeleteUI();
   ChartRedraw(0);
  }

void OnTick()
  {
   // Intentionally empty. This public demo does not inspect market ticks.
  }

void OnTimer()
  {
   g_tick++;
   BuildUI();
  }

void OnChartEvent(const int id,const long &lparam,const double &dparam,const string &sparam)
  {
   if(id!=CHARTEVENT_OBJECT_CLICK) return;

   if(sparam==N("BTN_STRUCTURE")) g_show_structure=!g_show_structure;
   else if(sparam==N("BTN_STRENGTH")) g_show_strength=!g_show_strength;
   else if(sparam==N("BTN_WATCH")) g_show_watchlist=!g_show_watchlist;
   else if(sparam==N("BTN_TIMING")) g_show_timing=!g_show_timing;
   else if(sparam==N("BTN_RISK")) g_show_risk=!g_show_risk;
   else if(sparam==N("BTN_DATASET")) g_show_dataset=!g_show_dataset;
   else if(sparam==N("BTN_SYSTEM")) g_show_system=!g_show_system;
   else if(sparam==N("BTN_THEME")) g_dark=!g_dark;
   else if(sparam==N("BTN_RESET")) ResetPanels();
   else return;

   BuildUI();
  }
//+------------------------------------------------------------------+

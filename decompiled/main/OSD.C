/* Spinball main-game OSD file ($DE774-$E1955), written function by function. */

extern char *strcpy(char *, const char *);
extern char glyphWidth[128];          /* $C1430 */
extern short osdWidth;
extern short NumberToAscii(long, char *);

typedef struct {
    char            pad00[4];
    long            score;              /* +$04 */
    char            pad08[0x3E];
    char            balls;              /* +$46 */
    char            emeralds;           /* +$47 */
    char            pad48[4];
} PlayerData;                           /* $4C bytes */

typedef struct {
    long            mode;               /* +$00 */
    long            colour;             /* +$04 */
    long            anim;               /* +$08 */
    short           unk0c;              /* +$0C */
    long            unk0e;              /* +$0E */
    char            text[40];           /* +$12 */
    long            unk3a;              /* +$3A */
    short           length;             /* +$3E */
    short           x;                  /* +$40 */
    short           unk42, unk44, unk46;
} OSDMessage;                           /* $48 bytes */

extern short currentPlayer;
extern PlayerData players[2];
extern long  lastScore;                 /* $FF5738 */
extern short osdTileBuf[120];           /* $FF009C */
extern short glyphTiles[];              /* $7E45A */
extern short glyphData[];               /* $7DE1A */
extern short numTilesToLoad;
extern char  osdUpdateTiles, osdInProgress;
extern short osdCurrentMsg;
extern OSDMessage osdMessages[3];
extern short paletteRAM[64];
extern short msgColour0[8], msgColour1[8], msgColour2[8], msgColour3[8];
extern short osdFirstLineMode;
extern long  gameState;
extern void  VDPPalette_Swap_Question(long);
extern void  QueueScoreMessage(void);
extern void  MakeScoreString(char *);
extern short levelLoadFlags;
extern short animTimer, colourTimer;    /* $FF9982, $FF5734 */
extern long  bonusScore;
extern short osdTileY, osdVram;
extern short osdClearBuf[60];           /* $FF018C */
extern short currentLevel;
extern short *fgTilesets[], *bgTilesets[];
extern short optionsTileset[];
extern char  osdTileset[];
extern void  Util_ZeroMemory(void *, long);
extern void  LoadSSCCompressedTiles(char *, short);
extern void  SetVRAMWriteAddr(short);
extern void  VDP_SetPaletteUploadRequestFlag(long);
#define VCTRLW (*(short *)0xC00004)
#define VDATAW (*(short *)0xC00000)

short TextWidth(char *s){
register short w;
register char c;
  w = 0;
  while(c = *s++)
    w += glyphWidth[c];
  return w;
}

void FormatNumber(register char *dst, register long n){
register short group, len;
register char *p;
char buf[20];
  if(n > 999999999) n = 999999999;
  len = NumberToAscii(n, buf);
  if(len <= 3)
    strcpy(dst, buf);
  else{
    p = buf;
    if(!(group = len % 3)) group = 3;
    while(len){
      len -= group;
      while(group--)
        *dst++ = *p++;
      if(len){
        *dst++ = ',';
        group = 3;
      }
    }
    *dst = 0;
  }
}

void NumberValueToString(char *dst, long n, short indent){
register short pad;
char buf[16];
  FormatNumber(buf, n);
  pad = osdWidth - indent * 2 - TextWidth(dst) - TextWidth(buf);
  while(*dst) dst++;
  while(--pad >= 0)
    *dst++ = ' ';
  strcpy(dst, buf);
}

void OSD_FormatPlayerStatus(register char *s){
register PlayerData *p;
  p = &players[currentPlayer];
  s[0] = 'P';
  s[1] = (char)currentPlayer + '1';
  s[2] = ' ';
  s[3] = '@';
  s[4] = p->balls + '0';
  s[5] = 0;
  NumberValueToString(s, p->score, 4);
  lastScore = p->score;
}

void OSD_UpdateTilesInRAM(unsigned char c){
register short i, t, t2, t1;
register short *row0, *row1, *row2, *g;
short *g1, *g2;
  i = 0;
  t = glyphTiles[c];
  row0 = &osdTileBuf[i];
  row1 = row0 + osdWidth;
  row2 = row1 + osdWidth;
  g = &glyphData[t];
  g1 = g + 4;
  g2 = g + 8;
  t = *g + numTilesToLoad;
  t1 = *g1 + numTilesToLoad;
  t2 = *g2 + numTilesToLoad;
  for(; i < osdWidth; i++){
    *row0++ = t;
    *row1++ = t1;
    *row2++ = t2;
  }
}

void OSD_ClearMessageQueue(void){
register short i;
  osdUpdateTiles = 0;
  osdInProgress = 0;
  osdCurrentMsg = 0;
  for(i = 0; i < 3; i++)
    osdMessages[i].mode = 0;
}

int OSD_QueueMessage(register long mode, long colour, long anim, short unk0c, register long unk0e, register char *text){
register short slot, tries, mayReplace, busy;
register OSDMessage *m;
  mayReplace = mode != 4 && mode != 3;
  slot = osdCurrentMsg;
  for(tries = 0; tries < 3; tries++){
    m = &osdMessages[slot];
    busy = m->mode != 4 && m->mode != 3 && m->mode;
    if(!m->mode || m->colour == 3 || (mayReplace && !busy)){
      m->mode = mode;
      m->colour = colour;
      m->anim = anim;
      m->unk0c = unk0c;
      m->unk0e = unk0e;
      strcpy(m->text, text);
      m->unk3a = 0;
      m->length = TextWidth(text);
      m->x = (osdWidth - m->length) >> 1;
      if(m->length > osdWidth){
        m->anim = 1;
        m->unk0c = 0;
        m->unk0e = 1;
      }
      switch(m->anim){
        case 0:
          break;
        case 2:
          m->unk44 = -m->length;
          break;
        case 1:
          m->unk44 = osdWidth;
          break;
        case 3:
          m->unk44 = -((m->length + 1) >> 1);
          break;
        case 5:
        case 6:
          m->unk44 = -1;
          m->unk42 = -1;
          break;
        case 4:
        default:
          m->unk44 = 0;
          m->unk46 = 0;
          m->unk42 = 0;
          break;
      }
      if(!osdInProgress || slot == osdCurrentMsg){
        if(m->colour != 1 && m->anim != 4){
          paletteRAM[44] = msgColour0[m->mode];
          paletteRAM[45] = msgColour1[m->mode];
          paletteRAM[46] = msgColour2[m->mode];
          paletteRAM[47] = msgColour3[m->mode];
        }
        osdCurrentMsg = slot;
        osdInProgress = 1;
        animTimer = 0;
        colourTimer = 0;
      }
      return 1;
    }
    if(!mayReplace) break;
    if(++slot >= 3) slot = 0;
  }
  return 0;
}

void OSD_QueuePlayerStatus(register long anim){
register short i;
register OSDMessage *m;
  for(i = 0; i < 3; i++){
    m = &osdMessages[i];
    if(!m->mode){
      m->mode = 4;
      m->colour = 3;
      m->anim = anim;
      m->unk0c = 0;
      m->unk44 = 0;
      m->unk46 = 0;
      m->unk42 = 0;
      m->unk0e = 0;
      OSD_FormatPlayerStatus(m->text);
      m->unk3a = 0;
      m->length = TextWidth(m->text);
      m->x = (osdWidth - m->length) >> 1;
      animTimer = 0;
      colourTimer = 0;
      osdInProgress = 1;
      osdCurrentMsg = i;
      lastScore = -1;
      break;
    }
  }
}

char RunOSDUpdate(void){
register short i;
register OSDMessage *m;
  if(!osdFirstLineMode) VDPPalette_Swap_Question(2);
  for(i = 0; i < 3; i++){
    if(++osdCurrentMsg >= 3) osdCurrentMsg = 0;
    m = &osdMessages[osdCurrentMsg];
    if(m->mode){
      if(m->colour != 1 && m->anim != 4){
        paletteRAM[44] = msgColour0[m->mode];
        paletteRAM[45] = msgColour1[m->mode];
        paletteRAM[46] = msgColour2[m->mode];
        paletteRAM[47] = msgColour3[m->mode];
      }
      animTimer = 0;
      colourTimer = 0;
      return 1;
    }
  }
  if(osdFirstLineMode){
    QueueScoreMessage();
    return 1;
  }
  if(gameState == 2 || gameState == 4){
    OSD_QueuePlayerStatus(4);
    return 1;
  }
  osdInProgress = 0;
  OSD_UpdateTilesInRAM(32);
  osdUpdateTiles = 1;
  return 0;
}

void OSD_ProcessAnimationForMsg(register OSDMessage *m, register short col){
register long base, width;
register short n, x, half;
register short *dst, *g;
register char *s;
register char c;
long start;
  base = numTilesToLoad;
  width = osdWidth;
  osdUpdateTiles = 1;
  OSD_UpdateTilesInRAM(32);
  n = 0;
  x = col;
  dst = &osdTileBuf[x];
  s = m->text;
  if((!m->unk3a && m->anim == 3) || (m->unk3a == 2 && m->unk0e == 3)){
    half = m->length >> 1;
    start = width - col - half;
    while(c = *s++){
      g = &glyphData[glyphTiles[c]];
      switch(glyphWidth[c]){
        case 2:
          if(n == half){
            x = start;
            dst = &osdTileBuf[x];
          }
          if(x >= 0){
            if(x >= width) return;
            dst[0] = g[0] + base;
            dst[width] = g[4] + base;
            dst[width * 2] = g[8] + base;
          }
          dst++;
          g++;
          n++;
          x++;
        case 1:
          if(n == half){
            x = start;
            dst = &osdTileBuf[x];
          }
          if(x >= 0){
            if(x >= width) return;
            dst[0] = g[0] + base;
            dst[width] = g[4] + base;
            dst[width * 2] = g[8] + base;
          }
          dst++;
          n++;
          x++;
          break;
        case 0:
          break;
      }
    }
  }
  else if(!m->unk3a && m->anim == 5){
    n = 0;
    while(c = *s++){
      register short k;
      g = &glyphData[glyphTiles[c]];
      half = glyphWidth[c];
      for(k = 0; k < half; k++){
        if(n >= m->unk42){
          if(m->unk42 >= 0 && x >= 0 && x < width){
            if(n == m->unk42){
              if(m->unk44 >= 1 || m->unk42 >= 1){
                dst[width] = g[4] + base;
                if(m->unk44 == 2) dst[0] = g[0] + base;
              }
              dst[width * 2] = g[8] + base;
              if(m->unk42 >= 1) m->unk44 = 2;
            }
            if(n == m->unk42 + 1){
              if(m->unk44 >= 1 || m->unk42 >= 1){
                dst[width * 2] = g[8] + base;
                if(m->unk44 >= 2) dst[width] = g[4] + base;
              }
            }
            if(n == m->unk42 + 2){
              if(m->unk44 >= 2 || m->unk42 >= 1)
                dst[width * 2] = g[8] + base;
            }
          }
        }
        else{
          dst[0] = g[0] + base;
          dst[width] = g[4] + base;
          dst[width * 2] = g[8] + base;
        }
        dst++;
        g++;
        x++;
      }
      n++;
    }
  }
  else if(!m->unk3a && m->anim == 6){
    animTimer = 4;
    while(c = *s++){
      g = &glyphData[glyphTiles[c]];
      switch(glyphWidth[c]){
        case 2:
          if(x >= 0){
            if(x >= width) return;
            dst[0] = g[0] + base;
            dst[width] = g[4] + base;
            dst[width * 2] = g[8] + base;
          }
          dst++;
          g++;
          if(!m->unk44) g = &glyphData[glyphTiles[124]];
          x++;
          if(m->unk44 <= 1){
            x++;
            dst++;
            break;
          }
        case 1:
          if(x >= 0){
            if(x >= width) return;
            dst[0] = g[0] + base;
            dst[width] = g[4] + base;
            dst[width * 2] = g[8] + base;
          }
          dst++;
          x++;
          break;
        case 0:
          break;
      }
    }
  }
  else{
    while(c = *s++){
      g = &glyphData[glyphTiles[c]];
      switch(glyphWidth[c]){
        case 2:
          if(x >= 0){
            if(x >= width) return;
            dst[0] = g[0] + base;
            dst[width] = g[4] + base;
            dst[width * 2] = g[8] + base;
          }
          dst++;
          g++;
          x++;
        case 1:
          if(x >= 0){
            if(x >= width) return;
            dst[0] = g[0] + base;
            dst[width] = g[4] + base;
            dst[width * 2] = g[8] + base;
          }
          dst++;
          x++;
          break;
        case 0:
          break;
      }
    }
  }
}

void OSD_RunAnimationUpdate(void){
register short pos, i;
register OSDMessage *m;
register char *p;
register short *pal, *c2, *c3;
short *c0, *c1;
  if(!osdInProgress) return;
  levelLoadFlags &= ~8;
  if(--animTimer <= 0){
    animTimer = 1;
    m = &osdMessages[osdCurrentMsg];
    switch(m->unk3a){
      case 0:
        switch(m->anim){
          case 0:
            pos = m->x;
            m->unk3a = 1;
            break;
          case 4:
            pos = m->x;
            break;
          case 2:
          case 3:
            if(!m->unk0c){
              pos = m->unk44++;
              if(pos == m->x) m->unk3a = !m->unk0c ? 2 : 1;
            }
            else{
              m->unk44 += 2;
              pos = m->unk44 & 0xFFFE;
              if(pos == (m->x & 0xFFFE)) m->unk3a = !m->unk0c ? 2 : 1;
            }
            break;
          case 1:
            if(!m->unk0c){
              pos = m->unk44--;
              if(pos == m->x) m->unk3a = !m->unk0c ? 2 : 1;
            }
            else{
              m->unk44 -= 2;
              pos = m->unk44 & 0xFFFE;
              if(pos == (m->x & 0xFFFE)) m->unk3a = !m->unk0c ? 2 : 1;
            }
            break;
          case 5:
            pos = m->x;
            m->unk44++;
            if(m->unk44 >= 3){
              m->unk42++;
              if(m->unk42 == m->length) m->unk3a = !m->unk0c ? 2 : 1;
              m->unk44 = 0;
            }
            break;
          case 6:
            pos = m->x;
            m->unk44++;
            if(m->unk44 >= 3){
              m->unk3a = !m->unk0c ? 2 : 1;
              m->unk44 = 2;
            }
            break;
        }
        OSD_ProcessAnimationForMsg(m, pos);
        break;
      case 1:
        if(m->colour == 3){
          if(osdFirstLineMode){
            if(lastScore == bonusScore) break;
            MakeScoreString(m->text);
            m->length = TextWidth(m->text);
            OSD_ProcessAnimationForMsg(m, m->x);
          }
          else{
            if(players[currentPlayer].score == lastScore) break;
            OSD_FormatPlayerStatus(m->text);
            m->length = TextWidth(m->text);
            OSD_ProcessAnimationForMsg(m, m->x);
          }
        }
        else{
          if(--m->unk0c > 0) break;
          m->unk3a = 2;
          m->unk44 = m->x;
          colourTimer = 0;
          m->unk46 = 0;
          OSD_ProcessAnimationForMsg(m, m->x);
          m->unk0c = 1;
        }
        break;
      case 2:
        switch(m->unk0e){
          case 0:
            pos = osdWidth;
            m->mode = 0;
            break;
          case 2:
            if(!m->unk0c) pos = m->unk44++;
            else{
              m->unk44 += 2;
              pos = m->unk44;
            }
            if(pos > osdWidth) m->mode = 0;
            break;
          case 1:
          case 3:
            if(!m->unk0c) pos = m->unk44--;
            else{
              m->unk44 -= 2;
              pos = m->unk44;
            }
            if(pos < -m->length) m->mode = 0;
            break;
          case 5:
            pos = m->x;
            if(m->unk46 > 4){
              i = 0;
              p = &m->text[i + 1];
              while(*p){
                m->text[i] = *p++;
                i++;
              }
              if(!i) m->mode = 0;
              else{
                m->text[i - 1] = 0;
                if(i == 1) m->text[1] = 0;
              }
              pos += (m->length - TextWidth(m->text)) >> 1;
            }
            break;
          case 4:
          case 6:
            pos = m->x;
            break;
        }
        if(!m->mode){
          if(RunOSDUpdate()) goto done;
        }
        else OSD_ProcessAnimationForMsg(m, pos);
        break;
    }
  }
  if(--colourTimer > 0) goto done;
  colourTimer = 1;
  m = &osdMessages[osdCurrentMsg];
  pal = &paletteRAM[32];
  c0 = &msgColour0[m->mode];
  c1 = &msgColour1[m->mode];
  c2 = &msgColour2[m->mode];
  c3 = &msgColour3[m->mode];
  if(!m->unk3a && m->anim == 4){
    switch(++m->unk46){
      default:
      case 5:
        m->unk3a = 1;
      case 4:
        pal[15] = *c3;
      case 3:
        pal[14] = *c2;
      case 2:
        pal[13] = *c1;
      case 1:
        pal[12] = *c0;
    }
    colourTimer = 3;
  }
  else if(m->unk3a == 2 && m->unk0e == 4){
    switch(++m->unk46){
      default:
      case 5:
        m->mode = 0;
      case 4:
        pal[12] = pal[2];
      case 3:
        pal[13] = pal[2];
      case 2:
        pal[14] = pal[2];
      case 1:
        pal[15] = pal[2];
    }
    colourTimer = 3;
  }
  else if(m->unk3a == 2 && m->unk0e == 5){
    switch(++m->unk46){
      case 2:
      default:
        pal[13] = pal[2];
      case 1:
        pal[12] = pal[2];
    }
    pal[15] = pal[2];
    colourTimer = 4;
  }
  else if(m->unk3a == 2 && m->unk0e == 6){
    switch(++m->unk46){
      default:
      case 7:
        m->mode = 0;
      case 1:
      case 3:
      case 5:
        pal[12] = pal[2];
        pal[13] = pal[2];
        pal[14] = pal[2];
        pal[15] = pal[2];
        break;
      case 2:
      case 4:
      case 6:
        pal[12] = *c0;
        pal[13] = *c1;
        pal[14] = *c2;
        pal[15] = *c3;
        break;
    }
    colourTimer = 4;
  }
  else{
    switch(m->colour){
      case 0:
      case 3:
      case 4:
        pal[12] = *c0;
        pal[13] = *c1;
        pal[14] = *c2;
        pal[15] = *c3;
        break;
      case 1:
        if(m->unk46++ & 4){
          pal[12] = pal[2];
          pal[13] = pal[2];
          pal[14] = pal[2];
          pal[15] = pal[2];
        }
        else{
          pal[12] = *c0;
          pal[13] = *c1;
          pal[14] = *c2;
          pal[15] = *c3;
        }
        break;
      case 2:
        i = pal[12];
        pal[12] = pal[13];
        pal[13] = pal[14];
        pal[14] = pal[15];
        pal[15] = i;
        colourTimer = 12;
        break;
    }
  }
  if(!m->mode) RunOSDUpdate();
done:
  levelLoadFlags |= 8;
}

void VDP_UploadOSDTileset(register short width, register short vram, register char mode){
  Util_ZeroMemory(osdClearBuf, 120);
  osdWidth = width;
  osdTileY = width * 3;
  osdVram = vram;
  OSD_ClearMessageQueue();
  if(mode)
    numTilesToLoad = *fgTilesets[currentLevel] + *bgTilesets[currentLevel];
  else if(mode == 2)
    numTilesToLoad = optionsTileset[0];
  else
    numTilesToLoad = 0x575;
  LoadSSCCompressedTiles(osdTileset, numTilesToLoad);
  OSD_UpdateTilesInRAM(32);
  osdUpdateTiles = 1;
}

void OSD_RenderCurrentMsg(register short width, register short vram){
  Util_ZeroMemory(osdClearBuf, 120);
  osdWidth = width;
  osdTileY = width * 3;
  osdVram = vram;
  OSD_ClearMessageQueue();
}

void VDP_UpdateOSDTileData(void){
register short i, j, addr;
register short *p;
register short *buf = osdTileBuf;
  if(levelLoadFlags & 8){
    if(osdFirstLineMode){
      levelLoadFlags &= ~8;
      VDP_SetPaletteUploadRequestFlag(2);
      if(osdUpdateTiles){
        osdUpdateTiles = 0;
        VCTRLW = 0x8F02;
        addr = osdVram;
        SetVRAMWriteAddr(addr);
        for(i = 0, j = 0, p = &buf[j]; i < 20; i++, j++)
          VDATAW = *p++ & 0x7FFF;
        j += 20;
        addr += 0x80;
        SetVRAMWriteAddr(addr);
      for(i = 0, p = &buf[j]; i < 20; i++, j++)
        VDATAW = *p++ & 0x7FFF;
        j += 20;
        addr += 0x80;
        SetVRAMWriteAddr(addr);
      for(i = 0, p = &buf[j]; i < 20; i++, j++)
        VDATAW = *p++ & 0x7FFF;
        addr = osdVram + 0x180;
        SetVRAMWriteAddr(addr);
        for(i = 0, j = 20, p = &buf[j]; i < 20; i++, j++)
          VDATAW = *p++ & 0x7FFF;
        j += 20;
        addr += 0x80;
        SetVRAMWriteAddr(addr);
      for(i = 0, p = &buf[j]; i < 20; i++, j++)
        VDATAW = *p++ & 0x7FFF;
        j += 20;
        addr += 0x80;
        SetVRAMWriteAddr(addr);
      for(i = 0, p = &buf[j]; i < 20; i++, j++)
        VDATAW = *p++ & 0x7FFF;
      }
    }
    else{
      levelLoadFlags &= ~8;
      VDP_SetPaletteUploadRequestFlag(2);
      if(osdUpdateTiles){
        osdUpdateTiles = 0;
        VCTRLW = 0x8F02;
        addr = osdVram;
        SetVRAMWriteAddr(addr);
        for(i = 0, j = 0, p = &buf[j]; i < osdWidth; i++, j++)
          VDATAW = *p++;
        addr += 0x80;
        SetVRAMWriteAddr(addr);
        for(i = 0, p = &buf[j]; i < osdWidth; i++, j++)
          VDATAW = *p++;
        addr += 0x80;
        SetVRAMWriteAddr(addr);
        for(i = 0, p = &buf[j]; i < osdWidth; i++, j++)
          VDATAW = *p++;
      }
    }
  }
}

/* Level_TriggerOSDMessage */
extern char a500000[];
extern char a500000_0[];
extern char a500000_1[];
extern char aAaaaaAaaAaAAA_[];
extern char aAirSurfingDude[];
extern char aAllCellsOpen[];
extern char aAllEmeraldsCol[];
extern char aAlreadyLitMan_[];
extern char aAnimalPrison[];
extern char aArghhH[];
extern char aBadMoveBro___[];
extern char aBalloonMania[];
extern char aBarrelBustin[];
extern char aBigMistake[];
extern char aBlockDestroyed[];
extern char aBogusMan___[];
extern char aBonus200000[];
extern char aBothTubesBuste[];
extern char aBridgeIsUp[];
extern char aBustBlocksFirs[];
extern char aBustSFirst___[];
extern char aBustTubesFirst[];
extern char aBusterBusted[];
extern char aBustingDoor___[];
extern char aCMonLetSDoIt[];
extern char aCellOpen[];
extern char aChimney3x[];
extern char aChimneyRamp[];
extern char aCleanupComplet[];
extern char aClosingDrainPl[];
extern char aCluckAlert[];
extern char aClucksAreComin[];
extern char aCoolLoop[];
extern char aCoolingDownBon[];
extern char aCork[];
extern char aCorkPoppingUp_[];
extern char aDMoreToGo[];
extern char aDX100kD[];
extern char aDashAway[];
extern char aDemolition[];
extern char aDestroyScorpiu[];
extern char aDestroyTheEvil[];
extern char aDestroyTheVeg_[];
extern char aDetour100000[];
extern char aDoTheFlipperCa[];
extern char aDoor[];
extern char aDoorOpen[];
extern char aDrainingSlime[];
extern char aDxMultiplier[];
extern char aDxMultiplier_0[];
extern char aEerrr___click[];
extern char aEmeraldPower[];
extern char aEmeraldRelease[];
extern char aEmeraldShaft[];
extern char aEnteringLiftSh[];
extern char aEntranceClear[];
extern char aEruptionBonus[];
extern char aEruptionTimerD[];
extern char aExcellent[];
extern char aFerronAlarm[];
extern char aFindHiddenEmer[];
extern char aFindOtherGems[];
extern char aFinishScorpius[];
extern char aFlipperUp[];
extern char aGetDMore[];
extern char aGetTheEmerald[];
extern char aGetTheOtherOne[];
extern char aGettingScared_Q[];
extern char aGoForTheCart[];
extern char aGoGetHim[];
extern char aGoSewers___[];
extern char aGoingAnywhere_Q[];
extern char aGoingDoooOOWN_[];
extern char aGoingDown_Q[];
extern char aGoingDown_Q_0[];
extern char aGoodbyeRobotni[];
extern char aGotHim[];
extern char aGotHim_0[];
extern char aGotcha[];
extern char aGreatEscape[];
extern char aHangOnSonic[];
extern char aHeyCutItOut[];
extern char aHitItAgain___[];
extern char aHitOtherTarget[];
extern char aHitTheTargets[];
extern char aHitTriggerAgai[];
extern char aHowAboutARide_Q[];
extern char aIGotYou[];
extern char aInfluxTubeDest[];
extern char aJumpInsideRobo[];
extern char aJumpToDropDown[];
extern char aJumpUp___[];
extern char aKeepGoing___[];
extern char aKeepItUp[];
extern char aLaunchingUp[];
extern char aLeft[];
extern char aLetSBoogie___[];
extern char aLightAllGate_0[];
extern char aLightAllGatesF[];
extern char aLoopDeForce[];
extern char aLoopOfDeceptio[];
extern char aLuckyAgain_Q[];
extern char aMoveIt[];
extern char aMovingUp___[];
extern char aNailedIt[];
extern char aNeverGiveUp[];
extern char aNotEnoughEmera[];
extern char aNotMuchTime[];
extern char aNowShootInside[];
extern char aOhNoooOO___[];
extern char aOoops___[];
extern char aOops___Oops___[];
extern char aOuch[];
extern char aOverheating[];
extern char aPartyTime[];
extern char aPistonLightsDx[];
extern char aPlatformStarte[];
extern char aPlatformStoppe[];
extern char aPlugBusted[];
extern char aPlugsAreClosed[];
extern char aPowerChamberDx[];
extern char aPressureBonus[];
extern char aPullSwitchFirs[];
extern char aQuickJumpInsid[];
extern char aRadicalDamage[];
extern char aRadicalShootin[];
extern char aRaisingRailBri[];
extern char aRampOpen[];
extern char aRapidTransport[];
extern char aReadyToFry_Q[];
extern char aRight[];
extern char aRightOnSonic[];
extern char aRightOnTarget[];
extern char aRoboheadDown[];
extern char aRobotnikBonusX[];
extern char aRobotnikIsGett[];
extern char aRobotnikSShip[];
extern char aRockIt[];
extern char aRockNRoll[];
extern char aRockNRoll_0[];
extern char aRoughRide_Q[];
extern char aRumblingLoop[];
extern char aRumblingLoop4x[];
extern char aSDrainPlugOn[];
extern char aSRockWillShoot[];
extern char aSWheelStopped[];
extern char aSafetyLidsOpen[];
extern char aSewerTime[];
extern char aSewerWarp___[];
extern char aShortCircuit[];
extern char aSmashing[];
extern char aSmellMySocks[];
extern char aSorryGoingNowh[];
extern char aSorryYouNeedDM[];
extern char aSpinningSWheel[];
extern char aSteamArena[];
extern char aStrike1[];
extern char aStrike2[];
extern char aStrike3YerOut[];
extern char aSurgeActivated[];
extern char aSwitchLoopBonu[];
extern char aTailDestroyed[];
extern char aTargetDown[];
extern char aTargetsReset[];
extern char aTeleporting___[];
extern char aTheBossRoomIsO[];
extern char aTheButtons[];
extern char aTotalAction[];
extern char aTotalMega_looo[];
extern char aTotalRobotnikB[];
extern char aTrigger[];
extern char aUltraCoolSlide[];
extern char aUnlocking___[];
extern char aWastingTime_Q[];
extern char aWatchOut[];
extern char aWayToGoSonic[];
extern char aWormBagged[];
extern char aWormLoop[];
extern char aWrongMove___[];
extern char aWrongWay_Q[];
extern char aYeaah[];
extern char aYeaahSonic[];
extern char aYeahYeahYeah[];
extern char asc_BEF2A[];
extern char asc_BEF38[];
extern char s_suffix_no_plural_2[];
extern char s_suffix_plural_2[];
extern char unk_BEEBC[];
extern short prevMessageId, bonusMult;
extern unsigned short robotnikHits, robotnikLeft, showA, showB;
extern char numEmeralds[4];
extern int  sprintf(char *, const char *, ...);
extern void GEMS_PlayJingle(long), GEMS_StopSong(long), AwardScore(long);
extern int  GEMS_StartSound(long);
#define StartSound GEMS_StartSound
#define QueueMessage OSD_QueueMessage
extern char tcMultiplier, lpMultiplier, chamberLeft, chamberRight;
extern short pistonLights;

void Level_TriggerOSDMessage(register short id){
  char buf[60];
  register long score;
  register char newMessage;
  register short n;
  register unsigned short *p;
  register unsigned short u;

  newMessage = id == prevMessageId ? 0 : 1;
  score = 0;
  if(id >= 100){
    switch(id){
    case 100:
      QueueMessage(5, 2, 5, 60, 3, aEmeraldPower);
      QueueMessage(7, 2, 4, 60, 6, a500000);
      score = 500000;
      GEMS_PlayJingle(14);
      break;
    case 101:
      QueueMessage(5, 2, 5, 60, 3, aAllEmeraldsCol);
      QueueMessage(7, 2, 4, 60, 6, aTheBossRoomIsO);
      score = 1000000;
      GEMS_PlayJingle(23);
      break;
    case 102:
      if(newMessage){
        n = numEmeralds[currentLevel] - players[currentPlayer].emeralds;
        sprintf(buf, aSorryYouNeedDM, n, n > 1 ? s_suffix_plural_2 : s_suffix_no_plural_2);
        QueueMessage(6, 0, 1, 0, 1, buf);
      }
      if(currentLevel)
        StartSound(69);
      break;
    }
  }else switch(currentLevel){
  case 0: /* Messages_TC */
    switch(id){
    case 1:
      OSD_ClearMessageQueue();
      QueueMessage(2, 0, 3, 30, 0, aCorkPoppingUp_);
      score = 25000;
      StartSound(117);
      break;
    case 2:
      if(newMessage){
        QueueMessage(7, 2, 5, 60, 0, aGoSewers___);
      }
      score = 75000;
      StartSound(92);
      break;
    case 3:
      if(newMessage){
        QueueMessage(2, 1, 0, 70, 0, aWastingTime_Q);
      }
      score = 50000;
      StartSound(92);
      break;
    case 4:
      OSD_ClearMessageQueue();
      QueueMessage(7, 2, 3, 90, 4, aDrainingSlime);
      QueueMessage(1, 1, 0, 60, 0, aGetTheEmerald);
      score = 500000;
      GEMS_PlayJingle(21);
      break;
    case 5:
    case 19:
      if(newMessage){
        QueueMessage(5, 2, 6, 50, 6, aSafetyLidsOpen);
      }
      score = 75000;
      GEMS_PlayJingle(18);
      break;
    case 6:
    case 20:
      if(newMessage){
        QueueMessage(7, 1, 0, 70, 0, aWayToGoSonic);
      }
      score = 75000;
      StartSound(92);
      break;
    case 8:
      QueueMessage(3, 0, 1, 0, 1, aLoopDeForce);
      score = 25000;
      StartSound(55);
      break;
    case 21:
      if(newMessage){
        QueueMessage(3, 0, 3, 70, 4, aSewerWarp___);
      }
      score = 75000;
      StartSound(48);
      break;
    case 11:
      if(newMessage){
        QueueMessage(4, 0, 5, 40, 3, aExcellent);
      }
      score = 50000;
      break;
    case 13:
    case 33:
      if(newMessage){
        QueueMessage(2, 1, 0, 60, 0, aWatchOut);
      }
      GEMS_PlayJingle(17);
      break;
    case 14:
      if(newMessage){
        QueueMessage(3, 0, 3, 40, 4, aOoops___);
      }
      score = 15000;
      break;
    case 15:
      if(newMessage){
        QueueMessage(3, 0, 0, 10, 6, aSewerTime);
      }
      score = 25000;
      StartSound(57);
      break;
    case 16:
      if(newMessage){
        QueueMessage(2, 1, 0, 60, 0, aHitTheTargets);
      }
      StartSound(62);
      break;
    case 17:
      if(newMessage){
        QueueMessage(1, 0, 2, 30, 2, aWormBagged);
      }
      score = 25000;
      StartSound(106);
      break;
    case 18:
    case 34:
      if(newMessage){
        QueueMessage(3, 0, 3, 30, 4, aTargetDown);
      }
      score = 25000;
      break;
    case 23:
      if(newMessage){
        QueueMessage(1, 1, 0, 70, 0, aBridgeIsUp);
      }
      score = 25000;
      break;
    case 24:
      QueueMessage(6, 2, 5, 40, 3, aSwitchLoopBonu);
      GEMS_PlayJingle(18);
      break;
    case 26:
      QueueMessage(5, 0, 0, 10, 6, aEntranceClear);
      score = 100000;
      break;
    case 27:
      if(newMessage){
        QueueMessage(6, 2, 5, 60, 4, aWormLoop);
      }
      score = 50000;
      break;
    case 28:
      if(newMessage){
        QueueMessage(7, 0, 3, 10, 6, aBarrelBustin);
      }
      score = 15000;
      StartSound(106);
      break;
    case 29:
      QueueMessage(5, 2, 6, 70, 5, aCleanupComplet);
      score = 100000;
      GEMS_PlayJingle(21);
      break;
    case 30:
      if(newMessage){
        QueueMessage(1, 0, 5, 70, 5, aHowAboutARide_Q);
      }
      /* (then-path ended the case) */
      break;
    case 31:
      if(newMessage){
        QueueMessage(3, 0, 3, 70, 4, aWrongMove___);
      }
      score = 15000;
      StartSound(48);
      break;
    case 32:
      if(newMessage){
        QueueMessage(2, 0, 0, 10, 6, aCluckAlert);
        GEMS_StopSong(119);
        StartSound(119);
      }
      /* (then-path ended the case) */
      break;
    case 35:
      if(newMessage){
        QueueMessage(6, 0, 0, 10, 6, aRockNRoll);
        StartSound(73);
      }
      /* (then-path ended the case) */
      break;
    case 37:
      if(newMessage){
        QueueMessage(6, 0, 2, 50, 1, aRadicalDamage);
      }
      score = 200000;
      StartSound(106);
      break;
    case 40:
      if(newMessage){
        QueueMessage(3, 0, 4, 30, 3, aGoingAnywhere_Q);
      }
      StartSound(64);
      break;
    case 41:
      if(newMessage){
        QueueMessage(6, 2, 1, 0, 1, aAaaaaAaaAaAAA_);
      }
      StartSound(51);
      break;
    case 42:
      if(newMessage){
        QueueMessage(4, 0, 6, 10, 4, aMoveIt);
      }
      score = 15000;
      GEMS_PlayJingle(13);
      break;
    case 43:
      if(newMessage){
        QueueMessage(2, 0, 3, 40, 6, aHangOnSonic);
      }
      /* (then-path ended the case) */
      break;
    case 44:
      QueueMessage(5, 0, 0, 10, 6, aDetour100000);
      score = 100000;
      break;
    case 45:
      if(newMessage){
        QueueMessage(4, 0, 0, 10, 6, aRoughRide_Q);
      }
      StartSound(53);
      break;
    case 46:
      if(newMessage){
        QueueMessage(6, 2, 3, 50, 5, aHeyCutItOut);
      }
      StartSound(115);
      break;
    case 48:
      if(newMessage){
        QueueMessage(2, 1, 0, 50, 0, aJumpUp___);
      }
      GEMS_PlayJingle(17);
      break;
    case 49:
      if(newMessage){
        QueueMessage(6, 0, 3, 10, 6, aTheButtons);
      }
      GEMS_PlayJingle(17);
      break;
    case 50:
      if(newMessage){
        QueueMessage(1, 0, 5, 40, 4, aGreatEscape);
      }
      score = 15000;
      GEMS_PlayJingle(23);
      break;
    case 51:
      if(newMessage){
        QueueMessage(7, 0, 4, 30, 3, aLaunchingUp);
      }
      /* (then-path ended the case) */
      break;
    case 52:
      if(newMessage){
        QueueMessage(4, 1, 0, 40, 0, aArghhH);
      }
      score = 15000;
      StartSound(56);
      break;
    case 53:
      if(newMessage){
        QueueMessage(3, 1, 0, 40, 0, aKeepItUp);
      }
      score = 15000;
      StartSound(43);
      break;
    case 54:
      score = 5000;
      break;
    case 62:
      QueueMessage(5, 2, 5, 40, 0, aBonus200000);
      score = 200000;
      GEMS_PlayJingle(18);
      break;
    case 63:
      QueueMessage(3, 0, 3, 40, 4, aMovingUp___);
      score = 75000;
      StartSound(48);
      break;
    case 64:
      QueueMessage(2, 0, 1, 0, 1, aOops___Oops___);
      StartSound(48);
      break;
    case 65:
      QueueMessage(6, 1, 0, 30, 0, aQuickJumpInsid);
      break;
    case 66:
      QueueMessage(5, 2, 1, 0, 1, aRaisingRailBri);
      QueueMessage(7, 0, 0, 30, 6, aGoForTheCart);
      score = 200000;
      GEMS_PlayJingle(18);
      break;
    case 67:
      QueueMessage(6, 0, 3, 40, 6, aPullSwitchFirs);
      break;
    case 68:
      QueueMessage(5, 2, 4, 60, 4, aTailDestroyed);
      QueueMessage(7, 1, 0, 60, 0, aFinishScorpius);
      score = 100000;
      StartSound(107);
      break;
    case 69:
      if(newMessage){
        QueueMessage(6, 0, 0, 1, 6, aDestroyScorpiu);
      }
      /* (then-path ended the case) */
      break;
    }
    break;
  case 1: /* Messages_LP */
    switch(id){
    case 1:
      if(newMessage){
        QueueMessage(3, 0, 4, 40, 6, aGotcha);
      }
      score = 50000;
      break;
    case 2:
      QueueMessage(7, 0, 3, 90, 4, aTeleporting___);
      score = 75000;
      break;
    case 3:
      QueueMessage(5, 2, 6, 60, 6, aClosingDrainPl);
      score = 100000;
      GEMS_PlayJingle(18);
      break;
    case 4:
      if(newMessage){
        QueueMessage(7, 1, 0, 90, 0, aPlugsAreClosed);
      }
      score = 75000;
      StartSound(92);
      break;
    case 5:
      if(newMessage){
        QueueMessage(2, 1, 0, 90, 0, aFerronAlarm);
      }
      score = 5000;
      StartSound(119);
      break;
    case 6:
    case 34:
      sprintf(buf, aDxMultiplier, (id == 6 ? tcMultiplier : lpMultiplier));
      QueueMessage(5, 2, 4, 60, 5, buf);
      score = 50000;
      GEMS_PlayJingle(18);
      break;
    case 7:
      if(newMessage){
        QueueMessage(3, 0, 2, 40, 6, aLuckyAgain_Q);
      }
      score = 15000;
      StartSound(57);
      break;
    case 8:
      if(newMessage){
        QueueMessage(4, 0, 5, 60, 1, aBogusMan___);
      }
      /* (then-path ended the case) */
      break;
    case 9:
      QueueMessage(5, 2, 0, 40, 3, aPressureBonus);
      break;
    case 10:
      QueueMessage(5, 2, 1, 0, 1, aCoolingDownBon);
      GEMS_PlayJingle(21);
      break;
    case 11:
      if(newMessage){
        QueueMessage(6, 2, 5, 60, 4, aSteamArena);
      }
      score = 25000;
      break;
    case 12:
      if(newMessage){
        QueueMessage(2, 1, 0, 140, 0, aClucksAreComin);
        StartSound(119);
      }
      /* (then-path ended the case) */
      break;
    case 13:
      QueueMessage(6, 0, 0, 1, 6, aBustingDoor___);
      score = 15000;
      break;
    case 14:
      if(newMessage){
        QueueMessage(3, 0, 4, 60, 2, aGoingDown_Q);
      }
      score = 5000;
      break;
    case 16:
      if(newMessage){
        QueueMessage(7, 2, 1, 0, 1, aDestroyTheEvil);
      }
      /* (then-path ended the case) */
      break;
    case 18:
      if(newMessage){
        QueueMessage(3, 0, 4, 60, 3, aGettingScared_Q);
      }
      score = 15000;
      StartSound(64);
      break;
    case 19:
      if(newMessage){
        QueueMessage(3, 0, 4, 120, 3, aGoingDown_Q_0);
      }
      score = 5000;
      StartSound(64);
      break;
    case 20:
      QueueMessage(4, 0, 4, 90, 5, aOhNoooOO___);
      StartSound(95);
      break;
    case 21:
      if(newMessage){
        QueueMessage(3, 0, 4, 40, 3, aGotHim);
      }
      /* (then-path ended the case) */
      break;
    case 22:
      if(newMessage){
        QueueMessage(4, 0, 0, 40, 6, aRightOnSonic);
      }
      score = 25000;
      break;
    case 23:
      if(newMessage){
        QueueMessage(3, 0, 0, 40, 6, aTotalAction);
      }
      score = 15000;
      break;
    case 24:
      if(newMessage){
        QueueMessage(1, 0, 1, 0, 1, aLightAllGatesF);
      }
      score = 50000;
      StartSound(55);
      break;
    case 25:
      if(newMessage){
        QueueMessage(3, 1, 0, 90, 0, aCoolLoop);
      }
      score = 25000;
      StartSound(78);
      break;
    case 26:
      if(newMessage){
        QueueMessage(1, 0, 0, 30, 3, aYeaah);
      }
      score = 50000;
      StartSound(78);
      break;
    case 27:
      if(newMessage){
        QueueMessage(4, 0, 6, 90, 5, aJumpToDropDown);
      }
      /* (then-path ended the case) */
      break;
    case 28:
      if(newMessage){
        QueueMessage(3, 0, 6, 50, 4, aJumpInsideRobo);
      }
      /* (then-path ended the case) */
      break;
    case 30:
      QueueMessage(1, 0, 0, 40, 6, aHitItAgain___);
      score = 5000;
      StartSound(117);
      break;
    case 31:
      QueueMessage(2, 0, 0, 10, 6, a500000_0);
      QueueMessage(1, 0, 3, 60, 5, aEmeraldShaft);
      score = 500000;
      GEMS_PlayJingle(18);
      break;
    case 32:
      if(newMessage){
        QueueMessage(4, 1, 0, 20, 0, aLetSBoogie___);
      }
      score = 15000;
      StartSound(62);
      break;
    case 33:
      if(newMessage){
        QueueMessage(6, 0, 5, 30, 2, aRoboheadDown);
      }
      score = 75000;
      StartSound(106);
      break;
    case 35:
    case 37:
      sprintf(buf, aBustSFirst___, (id == 35 ? aDoor : aCork));
      QueueMessage(3, 0, 4, 20, 6, buf);
      score = 50000;
      StartSound(120);
      break;
    case 36:
      QueueMessage(7, 0, 0, 10, 6, aDoorOpen);
      score = 50000;
      GEMS_PlayJingle(18);
      break;
    }
    break;
  case 2: /* Messages_TM */
    switch(id){
    case 1:
      QueueMessage(3, 0, 1, 50, 4, aEnteringLiftSh);
      score = 25000;
      StartSound(123);
      break;
    case 2:
      QueueMessage(3, 0, 2, 50, 4, aFindOtherGems);
      score = 25000;
      StartSound(123);
      break;
    case 3:
    case 51:
      sprintf(buf, aPowerChamberDx, (id == 51 ? chamberLeft : chamberRight));
      QueueMessage(5, 1, 0, 90, 0, buf);
      score = 75000;
      break;
    case 4:
    case 7:
      sprintf(buf, aSWheelStopped, (id == 4 ? aLeft : aRight));
      QueueMessage(7, 1, 3, 90, 0, buf);
      GEMS_PlayJingle(21);
      break;
    case 5:
    case 8:
      sprintf(buf, aSpinningSWheel, (id == 5 ? aLeft : aRight));
      QueueMessage(6, 1, 3, 90, 0, buf);
      break;
    case 6:
      QueueMessage(6, 1, 3, 90, 0, aShortCircuit);
      break;
    case 9:
    case 12:
      sprintf(buf, aSDrainPlugOn, (id == 9 ? aLeft : aRight));
      QueueMessage(5, 2, 6, 60, 5, buf);
      score = 100000;
      GEMS_PlayJingle(18);
      break;
    case 10:
      QueueMessage(7, 2, 4, 50, 6, aRadicalShootin);
      score = 50000;
      StartSound(92);
      break;
    case 11:
      QueueMessage(4, 0, 3, 30, 4, aRightOnTarget);
      score = 25000;
      StartSound(117);
      break;
    case 13:
      QueueMessage(2, 0, 0, 1, 6, aPlugBusted);
      StartSound(42);
      break;
    case 14:
      QueueMessage(3, 0, 3, 60, 4, aRapidTransport);
      score = 75000;
      StartSound(96);
      StartSound(48);
      break;
    case 15:
      QueueMessage(2, 0, 5, 60, 5, aSorryGoingNowh);
      score = 15000;
      StartSound(96);
      break;
    case 16:
      QueueMessage(3, 0, 3, 50, 4, aFindHiddenEmer);
      score = 75000;
      StartSound(96);
      StartSound(48);
      break;
    case 17:
      sprintf(buf, aDxMultiplier, tcMultiplier);
      QueueMessage(5, 2, 4, 60, 4, buf);
      GEMS_PlayJingle(21);
      break;
    case 18:
      QueueMessage(6, 2, 1, 0, 1, aTotalMega_looo);
      score = 200000;
      StartSound(78);
      break;
    case 19:
      QueueMessage(2, 0, 0, 1, 6, aBigMistake);
      GEMS_PlayJingle(17);
      break;
    case 20:
      if(newMessage){
        QueueMessage(1, 0, 5, 40, 2, aUltraCoolSlide);
        score = 100000;
        StartSound(65);
      }
      /* (then-path ended the case) */
      break;
    case 21:
      QueueMessage(4, 0, 6, 40, 1, aBusterBusted);
      score = 50000;
      StartSound(120);
      break;
    case 22:
      QueueMessage(3, 0, 4, 10, 6, aDoTheFlipperCa);
      score = 15000;
      StartSound(64);
      break;
    case 23:
      sprintf(buf, aPistonLightsDx, pistonLights);
      QueueMessage(5, 0, 4, 40, 6, buf);
      GEMS_PlayJingle(18);
      break;
    case 24:
      QueueMessage(2, 0, 1, 40, 1, aBadMoveBro___);
      score = 5000;
      StartSound(96);
      StartSound(48);
      break;
    case 25:
      QueueMessage(1, 0, 0, 1, 6, aFlipperUp);
      StartSound(96);
      break;
    case 26:
      score = 5000;
      StartSound(57);
      break;
    case 28:
      QueueMessage(5, 2, 5, 40, 2, aCellOpen);
      score = 100000;
      GEMS_PlayJingle(18);
      break;
    case 29:
      QueueMessage(5, 0, 0, 1, 6, aEmeraldRelease);
      score = 100000;
      GEMS_PlayJingle(18);
      break;
    case 30:
      QueueMessage(5, 2, 3, 40, 4, aAllCellsOpen);
      QueueMessage(7, 2, 0, 1, 6, a500000_1);
      score = 500000;
      GEMS_PlayJingle(21);
      break;
    case 31:
      if(newMessage){
        QueueMessage(3, 0, 0, 1, 6, aUnlocking___);
      }
      score = 15000;
      break;
    case 34:
      QueueMessage(5, 2, 1, 0, 1, aDestroyTheVeg_);
      score = 50000;
      GEMS_PlayJingle(21);
      break;
    case 35:
      QueueMessage(7, 2, 6, 50, 4, aSurgeActivated);
      score = 100000;
      GEMS_PlayJingle(18);
      break;
    case 36:
      QueueMessage(1, 0, 0, 1, 6, aCMonLetSDoIt);
      score = 25000;
      break;
    case 37:
      QueueMessage(4, 0, 6, 40, 0, aNeverGiveUp);
      break;
    case 38:
      QueueMessage(7, 0, 1, 40, 1, aPlatformStoppe);
      score = 50000;
      GEMS_PlayJingle(18);
      break;
    case 39:
      QueueMessage(6, 0, 1, 40, 1, aPlatformStarte);
      score = 50000;
      break;
    case 40:
      QueueMessage(2, 0, 5, 40, 4, aLoopOfDeceptio);
      StartSound(55);
      break;
    case 41:
      QueueMessage(2, 0, 3, 30, 4, aWrongWay_Q);
      StartSound(57);
      break;
    case 42:
      QueueMessage(6, 0, 5, 60, 5, aAnimalPrison);
      score = 15000;
      StartSound(119);
      break;
    case 43:
      QueueMessage(4, 0, 0, 1, 6, aYeaahSonic);
      GEMS_PlayJingle(18);
      break;
    case 44:
      QueueMessage(3, 0, 1, 0, 1, aGoingDoooOOWN_);
      score = 15000;
      StartSound(51);
      break;
    case 45:
      QueueMessage(2, 0, 3, 1, 6, aSmashing);
      score = 15000;
      StartSound(53);
      break;
    case 46:
      QueueMessage(7, 2, 1, 0, 1, aBothTubesBuste);
      QueueMessage(2, 1, 0, 60, 0, aNowShootInside);
      score = 500000;
      StartSound(106);
      GEMS_PlayJingle(21);
      break;
    case 47:
      QueueMessage(6, 2, 1, 0, 1, aInfluxTubeDest);
      QueueMessage(1, 1, 0, 60, 0, aGetTheOtherOne);
      score = 100000;
      StartSound(106);
      GEMS_PlayJingle(21);
      break;
    case 48:
      QueueMessage(2, 0, 3, 60, 4, aBustTubesFirst);
      score = 50000;
      StartSound(120);
      break;
    case 49:
      if(newMessage){
        QueueMessage(3, 0, 0, 1, 6, aYeahYeahYeah);
        StartSound(91);
      }
      StartSound(56);
      score = 15000;
      break;
    case 50:
      QueueMessage(6, 1, 0, 60, 0, aOverheating);
      score = 25000;
      StartSound(119);
      break;
    }
    break;
  case 3: /* Messages_Show */
    switch(id){
    case 7:
      QueueMessage(5, 2, 0, 60, 4, aChimney3x);
      GEMS_PlayJingle(18);
      score = bonusMult * 100000;
      FormatNumber(buf, score);
      QueueMessage(7, 2, 4, 50, 6, buf);
      break;
    case 8:
      QueueMessage(3, 1, 0, 50, 0, aChimneyRamp);
      score = bonusMult * 15000;
      StartSound(57);
      break;
    case 9:
      OSD_ClearMessageQueue();
      bonusMult++;
      sprintf(buf, aDxMultiplier_0, bonusMult);
      QueueMessage(5, 2, 4, 30, 5, buf);
      GEMS_PlayJingle(18);
      break;
    case 10:
      QueueMessage(7, 0, 1, 0, 1, aLightAllGate_0);
      StartSound(55);
      score = bonusMult * 50000;
      break;
    case 11:
      OSD_ClearMessageQueue();
      QueueMessage(4, 0, 3, 60, 0, aHitOtherTarget);
      break;
    case 13:
      score = bonusMult * 5000;
      StartSound(57);
      break;
    case 14:
      QueueMessage(6, 0, 0, 10, 0, aReadyToFry_Q);
      GEMS_PlayJingle(17);
      break;
    case 16:
      OSD_ClearMessageQueue();
      QueueMessage(5, 1, 0, 40, 0, aEruptionBonus);
      StartSound(107);
      score = bonusMult * 25000;
      if(showA >> 5 || showB >> 5)
        score *= (showA + showB) >> 5;
      FormatNumber(buf, score);
      QueueMessage(7, 2, 4, 50, 6, buf);
      break;
    case 19:
      QueueMessage(5, 2, 0, 60, 4, aRumblingLoop4x);
      GEMS_PlayJingle(18);
      score = bonusMult * 100000;
      FormatNumber(buf, score);
      QueueMessage(7, 2, 4, 50, 6, buf);
      break;
    case 20:
      QueueMessage(5, 0, 0, 40, 0, aRumblingLoop);
      score = bonusMult * 15000;
      StartSound(57);
      break;
    case 24:
      QueueMessage(7, 0, 3, 60, 4, aDashAway);
      score = bonusMult * 50000;
      StartSound(55);
      break;
    case 28:
      QueueMessage(7, 0, 3, 20, 0, aKeepGoing___);
      score = bonusMult * 15000;
      StartSound(125);
      break;
    case 85:
      QueueMessage(4, 1, 0, 60, 0, aAlreadyLitMan_);
      StartSound(53);
      break;
    case 86:
      QueueMessage(6, 6, 0, 30, 4, aAirSurfingDude);
      break;
    case 87:
      QueueMessage(3, 0, 0, 30, 6, aBalloonMania);
      score = 15000;
      StartSound(56);
      break;
    case 88:
    case 89:
    case 90:
      OSD_ClearMessageQueue();
      QueueMessage(6, 0, 0, 35, 0, (id == 88 ? aPartyTime : id == 89 ? aDemolition : aRockNRoll_0));
      score = bonusMult * 5000;
      StartSound(56);
      break;
    case 91:
    case 96:
      OSD_ClearMessageQueue();
      sprintf(buf, aEruptionTimerD, (id == 91 ? showA : showB) >> 5);
      QueueMessage(6, 0, 0, 15, 0, buf);
      break;
    case 93:
      QueueMessage(6, 0, 0, 20, 0, aRockIt);
      score = bonusMult * 50000;
      FormatNumber(buf, score);
      QueueMessage(7, 2, 4, 50, 6, buf);
      StartSound(106);
      break;
    case 94:
      QueueMessage(6, 0, 0, 15, 0, aNailedIt);
      score = 5000;
      StartSound(117);
      break;
    case 95:
    case 97:
      OSD_ClearMessageQueue();
      sprintf(buf, aSRockWillShoot, (id == 95 ? aLeft : aRight));
      QueueMessage(4, 0, 5, 30, 6, buf);
      score = 100000;
      GEMS_PlayJingle(18);
      break;
    case 98:
      QueueMessage(2, 0, 3, 60, 0, aTargetsReset);
      StartSound(53);
      break;
    case 99:
      QueueMessage(6, 0, 4, 50, 0, aNotEnoughEmera);
      sprintf(buf, aGetDMore, numEmeralds[currentLevel] - players[currentPlayer].emeralds);
      QueueMessage(6, 0, 4, 60, 6, buf);
      StartSound(64);
      break;
    case 0:
      QueueMessage(4, 1, 0, 20, 0, unk_BEEBC);
      break;
    case 1:
      OSD_ClearMessageQueue();
      QueueMessage(6, 0, 5, 10, 0, aBlockDestroyed);
      QueueMessage(7, 0, 0, 10, 6, aHitTriggerAgai);
      StartSound(106);
      break;
    case 2:
      QueueMessage(5, 2, 6, 80, 5, aRampOpen);
      GEMS_PlayJingle(18);
      score = 500000;
      break;
    case 3:
      strcpy(buf, "TRIGGER ");
      score = bonusMult * 50000;
      FormatNumber(buf + 8, score);
      QueueMessage(1, 1, 0, 60, 0, buf);
      StartSound(55);
      break;
    case 17:
      OSD_ClearMessageQueue();
      sprintf(buf, aRobotnikBonusX, ++robotnikHits);
      QueueMessage(6, 0, 3, 70, 0, buf);
      score = bonusMult * 50000;
      StartSound(88);
      break;
    case 22:
      OSD_ClearMessageQueue();
      QueueMessage(3, 0, 0, 30, 6, aGotHim_0);
      score = bonusMult * 50000;
      StartSound(120);
      break;
    case 44:
    case 45:
    case 46:
      OSD_ClearMessageQueue();
      QueueMessage(6, 0, 3, 40, 0, (id == 44 ? aEerrr___click : id == 45 ? asc_BEF2A : asc_BEF38));
      break;
    case 47:
      OSD_ClearMessageQueue();
      QueueMessage(6, 0, 3, 90, 0, aRobotnikSShip);
      break;
    case 48:
      OSD_ClearMessageQueue();
      QueueMessage(3, 0, 4, 40, 3, aBustBlocksFirs);
      score = bonusMult * 50000;
      StartSound(120);
      break;
    case 50:
      OSD_ClearMessageQueue();
      QueueMessage(4, 0, 3, 90, 0, aSmellMySocks);
      break;
    case 52:
      QueueMessage(4, 0, 3, 70, 0, aIGotYou);
      break;
    case 55:
      QueueMessage(6, 0, 3, 80, 0, aNotMuchTime);
      break;
    case 56:
      StartSound(120);
      OSD_ClearMessageQueue();
      QueueMessage(6, 0, 1, 0, 1, aRobotnikIsGett);
      QueueMessage(7, 0, 0, 20, 6, aGoGetHim);
      break;
    case 58:
      QueueMessage(4, 0, 0, 60, 4, aStrike3YerOut);
      break;
    case 59:
      QueueMessage(4, 0, 0, 60, 4, aStrike1);
      break;
    case 60:
      QueueMessage(4, 0, 0, 60, 4, aStrike2);
      break;
    case 66:
      if(newMessage){
        QueueMessage(6, 0, 0, 30, 0, aOuch);
      }
      /* (then-path ended the case) */
      break;
    case 67:
      OSD_ClearMessageQueue();
      score = (u = *(p = &robotnikHits)) * 50000 * 2;
      sprintf(buf, aDX100kD, u, score);
      if(*p)
        QueueMessage(6, 0, 3, 40, 0, buf);
      if(*(p = &robotnikLeft)){
        sprintf(buf, aDMoreToGo, *p);
        QueueMessage(6, 0, 3, 70, 0, buf);
      }else{
        OSD_ClearMessageQueue();
        QueueMessage(6, 0, 3, 90, 0, aTotalRobotnikB);
        FormatNumber(buf, score * 10);
        QueueMessage(6, 0, 3, 90, 0, buf);
        QueueMessage(6, 0, 3, 70, 0, aGoodbyeRobotni);
      }
      break;
    }
    break;
  }
  AwardScore(score);
  prevMessageId = id;
}

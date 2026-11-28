/* Spinball main-game OSD file ($DE774-$E1955), written function by function. */

#include "ENUMS.H"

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
    long            colourPreset;       /* +$00 OSD_MSG_COLOUR_PRESET; 0 = slot free */
    long            colourAnim;         /* +$04 OSD_MSG_COLOUR_ANIM */
    long            enterAnim;          /* +$08 OSD_ENTER_ANIM */
    short           displayTime;        /* +$0C */
    long            exitAnim;           /* +$0E OSD_EXIT_ANIM */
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
    osdMessages[i].colourPreset = 0;
}

int OSD_QueueMessage(register long colourPreset, long colourAnim, long enterAnim, short displayTime, register long exitAnim, register char *text){
register short slot, tries, mayReplace, busy;
register OSDMessage *m;
  mayReplace = colourPreset != OSD_MSG_COLOUR_FLAT_YELLOW && colourPreset != OSD_MSG_COLOUR_FLAT_CYAN;
  slot = osdCurrentMsg;
  for(tries = 0; tries < 3; tries++){
    m = &osdMessages[slot];
    busy = m->colourPreset != OSD_MSG_COLOUR_FLAT_YELLOW && m->colourPreset != OSD_MSG_COLOUR_FLAT_CYAN && m->colourPreset;
    if(!m->colourPreset || m->colourAnim == OSD_MSG_COLOUR_ANIM_STATIC_PERSISTENT || (mayReplace && !busy)){
      m->colourPreset = colourPreset;
      m->colourAnim = colourAnim;
      m->enterAnim = enterAnim;
      m->displayTime = displayTime;
      m->exitAnim = exitAnim;
      strcpy(m->text, text);
      m->unk3a = 0;
      m->length = TextWidth(text);
      m->x = (osdWidth - m->length) >> 1;
      if(m->length > osdWidth){
        m->enterAnim = OSD_ENTER_ANIM_SCROLL_FROM_RIGHT;
        m->displayTime = 0;
        m->exitAnim = OSD_EXIT_ANIM_SCROLL_TO_LEFT;
      }
      switch(m->enterAnim){
        case OSD_ENTER_ANIM_NONE:
          break;
        case OSD_ENTER_ANIM_SCROLL_FROM_LEFT:
          m->unk44 = -m->length;
          break;
        case OSD_ENTER_ANIM_SCROLL_FROM_RIGHT:
          m->unk44 = osdWidth;
          break;
        case OSD_ENTER_ANIM_SPLIT_TEXT:
          m->unk44 = -((m->length + 1) >> 1);
          break;
        case OSD_ENTER_ANIM_SWIPE_FROM_LEFT:
        case OSD_ENTER_ANIM_FOLDING_LETTERS:
          m->unk44 = -1;
          m->unk42 = -1;
          break;
        case OSD_ENTER_ANIM_NONE_PERSISTENT:
        default:
          m->unk44 = 0;
          m->unk46 = 0;
          m->unk42 = 0;
          break;
      }
      if(!osdInProgress || slot == osdCurrentMsg){
        if(m->colourAnim != OSD_MSG_COLOUR_ANIM_FLASHING && m->enterAnim != OSD_ENTER_ANIM_NONE_PERSISTENT){
          paletteRAM[44] = msgColour0[m->colourPreset];
          paletteRAM[45] = msgColour1[m->colourPreset];
          paletteRAM[46] = msgColour2[m->colourPreset];
          paletteRAM[47] = msgColour3[m->colourPreset];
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

void OSD_QueuePlayerStatus(register long enterAnim){
register short i;
register OSDMessage *m;
  for(i = 0; i < 3; i++){
    m = &osdMessages[i];
    if(!m->colourPreset){
      m->colourPreset = OSD_MSG_COLOUR_FLAT_YELLOW;
      m->colourAnim = OSD_MSG_COLOUR_ANIM_STATIC_PERSISTENT;
      m->enterAnim = enterAnim;
      m->displayTime = 0;
      m->unk44 = 0;
      m->unk46 = 0;
      m->unk42 = 0;
      m->exitAnim = OSD_EXIT_ANIM_NONE;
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
    if(m->colourPreset){
      if(m->colourAnim != OSD_MSG_COLOUR_ANIM_FLASHING && m->enterAnim != OSD_ENTER_ANIM_NONE_PERSISTENT){
        paletteRAM[44] = msgColour0[m->colourPreset];
        paletteRAM[45] = msgColour1[m->colourPreset];
        paletteRAM[46] = msgColour2[m->colourPreset];
        paletteRAM[47] = msgColour3[m->colourPreset];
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
  if(gameState == NORMAL_LEVEL_RUNNING || gameState == BOSS_ROOM_EXPLODING){
    OSD_QueuePlayerStatus(OSD_ENTER_ANIM_NONE_PERSISTENT);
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
  if((!m->unk3a && m->enterAnim == OSD_ENTER_ANIM_SPLIT_TEXT) || (m->unk3a == 2 && m->exitAnim == OSD_EXIT_ANIM_SPLIT_TEXT)){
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
  else if(!m->unk3a && m->enterAnim == OSD_ENTER_ANIM_SWIPE_FROM_LEFT){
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
  else if(!m->unk3a && m->enterAnim == OSD_ENTER_ANIM_FOLDING_LETTERS){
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
        switch(m->enterAnim){
          case OSD_ENTER_ANIM_NONE:
            pos = m->x;
            m->unk3a = 1;
            break;
          case OSD_ENTER_ANIM_NONE_PERSISTENT:
            pos = m->x;
            break;
          case OSD_ENTER_ANIM_SCROLL_FROM_LEFT:
          case OSD_ENTER_ANIM_SPLIT_TEXT:
            if(!m->displayTime){
              pos = m->unk44++;
              if(pos == m->x) m->unk3a = !m->displayTime ? 2 : 1;
            }
            else{
              m->unk44 += 2;
              pos = m->unk44 & 0xFFFE;
              if(pos == (m->x & 0xFFFE)) m->unk3a = !m->displayTime ? 2 : 1;
            }
            break;
          case OSD_ENTER_ANIM_SCROLL_FROM_RIGHT:
            if(!m->displayTime){
              pos = m->unk44--;
              if(pos == m->x) m->unk3a = !m->displayTime ? 2 : 1;
            }
            else{
              m->unk44 -= 2;
              pos = m->unk44 & 0xFFFE;
              if(pos == (m->x & 0xFFFE)) m->unk3a = !m->displayTime ? 2 : 1;
            }
            break;
          case OSD_ENTER_ANIM_SWIPE_FROM_LEFT:
            pos = m->x;
            m->unk44++;
            if(m->unk44 >= 3){
              m->unk42++;
              if(m->unk42 == m->length) m->unk3a = !m->displayTime ? 2 : 1;
              m->unk44 = 0;
            }
            break;
          case OSD_ENTER_ANIM_FOLDING_LETTERS:
            pos = m->x;
            m->unk44++;
            if(m->unk44 >= 3){
              m->unk3a = !m->displayTime ? 2 : 1;
              m->unk44 = 2;
            }
            break;
        }
        OSD_ProcessAnimationForMsg(m, pos);
        break;
      case 1:
        if(m->colourAnim == OSD_MSG_COLOUR_ANIM_STATIC_PERSISTENT){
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
          if(--m->displayTime > 0) break;
          m->unk3a = 2;
          m->unk44 = m->x;
          colourTimer = 0;
          m->unk46 = 0;
          OSD_ProcessAnimationForMsg(m, m->x);
          m->displayTime = 1;
        }
        break;
      case 2:
        switch(m->exitAnim){
          case OSD_EXIT_ANIM_NONE:
            pos = osdWidth;
            m->colourPreset = 0;
            break;
          case OSD_EXIT_ANIM_SCROLL_TO_RIGHT:
            if(!m->displayTime) pos = m->unk44++;
            else{
              m->unk44 += 2;
              pos = m->unk44;
            }
            if(pos > osdWidth) m->colourPreset = 0;
            break;
          case OSD_EXIT_ANIM_SCROLL_TO_LEFT:
          case OSD_EXIT_ANIM_SPLIT_TEXT:
            if(!m->displayTime) pos = m->unk44--;
            else{
              m->unk44 -= 2;
              pos = m->unk44;
            }
            if(pos < -m->length) m->colourPreset = 0;
            break;
          case OSD_EXIT_ANIM_CLIP_BOX_TO_MIDDLE:
            pos = m->x;
            if(m->unk46 > 4){
              i = 0;
              p = &m->text[i + 1];
              while(*p){
                m->text[i] = *p++;
                i++;
              }
              if(!i) m->colourPreset = 0;
              else{
                m->text[i - 1] = 0;
                if(i == 1) m->text[1] = 0;
              }
              pos += (m->length - TextWidth(m->text)) >> 1;
            }
            break;
          case OSD_EXIT_ANIM_SWIPE_UP:
          case OSD_EXIT_ANIM_FLASH_TEXT_OUT:
            pos = m->x;
            break;
        }
        if(!m->colourPreset){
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
  c0 = &msgColour0[m->colourPreset];
  c1 = &msgColour1[m->colourPreset];
  c2 = &msgColour2[m->colourPreset];
  c3 = &msgColour3[m->colourPreset];
  if(!m->unk3a && m->enterAnim == OSD_ENTER_ANIM_NONE_PERSISTENT){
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
  else if(m->unk3a == 2 && m->exitAnim == OSD_EXIT_ANIM_SWIPE_UP){
    switch(++m->unk46){
      default:
      case 5:
        m->colourPreset = 0;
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
  else if(m->unk3a == 2 && m->exitAnim == OSD_EXIT_ANIM_CLIP_BOX_TO_MIDDLE){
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
  else if(m->unk3a == 2 && m->exitAnim == OSD_EXIT_ANIM_FLASH_TEXT_OUT){
    switch(++m->unk46){
      default:
      case 7:
        m->colourPreset = 0;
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
    switch(m->colourAnim){
      case 0:
      case OSD_MSG_COLOUR_ANIM_STATIC_PERSISTENT:
      case OSD_MSG_COLOUR_ANIM_STATIC_TIMED:
        pal[12] = *c0;
        pal[13] = *c1;
        pal[14] = *c2;
        pal[15] = *c3;
        break;
      case OSD_MSG_COLOUR_ANIM_FLASHING:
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
      case OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING:
        i = pal[12];
        pal[12] = pal[13];
        pal[13] = pal[14];
        pal[14] = pal[15];
        pal[15] = i;
        colourTimer = 12;
        break;
    }
  }
  if(!m->colourPreset) RunOSDUpdate();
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
  if(id >= OSD_MSG_EMERALD_POWER){
    switch(id){
    case OSD_MSG_EMERALD_POWER:
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_SWIPE_FROM_LEFT, 60, OSD_EXIT_ANIM_SPLIT_TEXT, aEmeraldPower);
      QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_NONE_PERSISTENT, 60, OSD_EXIT_ANIM_FLASH_TEXT_OUT, a500000);
      score = 500000;
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_EMERALD_COLLECTED);
      break;
    case OSD_MSG_ALL_EMERALDS_COLLECTED:
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_SWIPE_FROM_LEFT, 60, OSD_EXIT_ANIM_SPLIT_TEXT, aAllEmeraldsCol);
      QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_NONE_PERSISTENT, 60, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aTheBossRoomIsO);
      score = 1000000;
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_EXTRA_BALL);
      break;
    case OSD_MSG_SORRY_YOU_NEED_MORE_EMERALDS:
      if(newMessage){
        n = numEmeralds[currentLevel] - players[currentPlayer].emeralds;
        sprintf(buf, aSorryYouNeedDM, n, n > 1 ? s_suffix_plural_2 : s_suffix_no_plural_2);
        QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_SCROLL_FROM_RIGHT, 0, OSD_EXIT_ANIM_SCROLL_TO_LEFT, buf);
      }
      if(currentLevel != LEVEL_TOXIC_CAVES)
        StartSound(GEMS_AUDIO_SFX_DEFEAT);
      break;
    }
  }else switch(currentLevel){
  case LEVEL_TOXIC_CAVES:
    switch(id){
    case OSD_MSG_CORK_POPPING_UP:
      OSD_ClearMessageQueue();
      QueueMessage(OSD_MSG_COLOUR_FLAT_RED, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 30, OSD_EXIT_ANIM_NONE, aCorkPoppingUp_);
      score = 25000;
      StartSound(GEMS_AUDIO_SFX_SWITCH_HIT);
      break;
    case OSD_MSG_GO_SEWERS:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_SWIPE_FROM_LEFT, 60, OSD_EXIT_ANIM_NONE, aGoSewers___);
      }
      score = 75000;
      StartSound(GEMS_AUDIO_SFX_WAY_TO_GO_SONIC);
      break;
    case OSD_MSG_WASTING_TIME_Q:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_RED, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 70, OSD_EXIT_ANIM_NONE, aWastingTime_Q);
      }
      score = 50000;
      StartSound(GEMS_AUDIO_SFX_WAY_TO_GO_SONIC);
      break;
    case OSD_MSG_GET_THE_EMERALD:
      OSD_ClearMessageQueue();
      QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_SPLIT_TEXT, 90, OSD_EXIT_ANIM_SWIPE_UP, aDrainingSlime);
      QueueMessage(OSD_MSG_COLOUR_FLAT_GREEN, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 60, OSD_EXIT_ANIM_NONE, aGetTheEmerald);
      score = 500000;
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_UNLOCKED_JINGLE);
      break;
    case OSD_MSG_SAFETY_LIDS_OPEN_FLOOR_1:
    case OSD_MSG_SAFETY_LIDS_OPEN_FLOOR_2:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_RAINBOW, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_FOLDING_LETTERS, 50, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aSafetyLidsOpen);
      }
      score = 75000;
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_SUCCESS_JINGLE);
      break;
    case OSD_MSG_SAFETY_LIDS_ALREADY_OPEN_FLOOR_1:
    case OSD_MSG_SAFETY_LIDS_ALREADY_OPEN_FLOOR_2:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 70, OSD_EXIT_ANIM_NONE, aWayToGoSonic);
      }
      score = 75000;
      StartSound(GEMS_AUDIO_SFX_WAY_TO_GO_SONIC);
      break;
    case OSD_MSG_LOOP_DE_FORCE:
      QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_SCROLL_FROM_RIGHT, 0, OSD_EXIT_ANIM_SCROLL_TO_LEFT, aLoopDeForce);
      score = 25000;
      StartSound(GEMS_AUDIO_SFX_SWITCH_OR_LOOP_DE_FORCE);
      break;
    case OSD_MSG_SEWER_WARP:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 70, OSD_EXIT_ANIM_SWIPE_UP, aSewerWarp___);
      }
      score = 75000;
      StartSound(GEMS_AUDIO_SFX_TELEPORT_THE_MACHINE);
      break;
    case OSD_MSG_CLUCK_DESTROYED:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_YELLOW, 0, OSD_ENTER_ANIM_SWIPE_FROM_LEFT, 40, OSD_EXIT_ANIM_SPLIT_TEXT, aExcellent);
      }
      score = 50000;
      break;
    case OSD_MSG_WATCH_OUT:
    case OSD_MSG_WATCH_OUT_2:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_RED, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 60, OSD_EXIT_ANIM_NONE, aWatchOut);
      }
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_DANGER);
      break;
    case OSD_MSG_OOPS___:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 40, OSD_EXIT_ANIM_SWIPE_UP, aOoops___);
      }
      score = 15000;
      break;
    case OSD_MSG_SEWER_TIME:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_NONE, 10, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aSewerTime);
      }
      score = 25000;
      StartSound(GEMS_AUDIO_SFX_THROUGH_CHUTE_UP);
      break;
    case OSD_MSG_HIT_THE_TARGETS:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_RED, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 60, OSD_EXIT_ANIM_NONE, aHitTheTargets);
      }
      StartSound(GEMS_AUDIO_SFX_WORMS_APPEAR);
      break;
    case OSD_MSG_WORM_BAGGED:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_GREEN, 0, OSD_ENTER_ANIM_SCROLL_FROM_LEFT, 30, OSD_EXIT_ANIM_SCROLL_TO_RIGHT, aWormBagged);
      }
      score = 25000;
      StartSound(GEMS_AUDIO_SFX_BIG_OBJECT_DESTROYED);
      break;
    case OSD_MSG_TARGET_DOWN:
    case OSD_MSG_TARGET_DOWN_2:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 30, OSD_EXIT_ANIM_SWIPE_UP, aTargetDown);
      }
      score = 25000;
      break;
    case OSD_MSG_BRIDGE_IS_UP:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_GREEN, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 70, OSD_EXIT_ANIM_NONE, aBridgeIsUp);
      }
      score = 25000;
      break;
    case OSD_MSG_SWITCH_LOOP_BONUS:
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_SWIPE_FROM_LEFT, 40, OSD_EXIT_ANIM_SPLIT_TEXT, aSwitchLoopBonu);
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_SUCCESS_JINGLE);
      break;
    case OSD_MSG_ENTRANCE_CLEAR:
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, 0, OSD_ENTER_ANIM_NONE, 10, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aEntranceClear);
      score = 100000;
      break;
    case OSD_MSG_WORM_LOOP:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FIERY_RED, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_SWIPE_FROM_LEFT, 60, OSD_EXIT_ANIM_SWIPE_UP, aWormLoop);
      }
      score = 50000;
      break;
    case OSD_MSG_BARREL_BUSTIN:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 10, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aBarrelBustin);
      }
      score = 15000;
      StartSound(GEMS_AUDIO_SFX_BIG_OBJECT_DESTROYED);
      break;
    case OSD_MSG_BARREL_BUSTIN_COMPLETED:
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_FOLDING_LETTERS, 70, OSD_EXIT_ANIM_CLIP_BOX_TO_MIDDLE, aCleanupComplet);
      score = 100000;
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_UNLOCKED_JINGLE);
      break;
    case OSD_MSG_HOW_ABOUT_A_RIDE_Q:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_GREEN, 0, OSD_ENTER_ANIM_SWIPE_FROM_LEFT, 70, OSD_EXIT_ANIM_CLIP_BOX_TO_MIDDLE, aHowAboutARide_Q);
      }
      /* (then-path ended the case) */
      break;
    case 31:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 70, OSD_EXIT_ANIM_SWIPE_UP, aWrongMove___);
      }
      score = 15000;
      StartSound(GEMS_AUDIO_SFX_TELEPORT_THE_MACHINE);
      break;
    case OSD_MSG_CLUCK_ALERT:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_RED, 0, OSD_ENTER_ANIM_NONE, 10, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aCluckAlert);
        GEMS_StopSong(GEMS_AUDIO_SFX_CLUCK_FERRON_ALERT);
        StartSound(GEMS_AUDIO_SFX_CLUCK_FERRON_ALERT);
      }
      /* (then-path ended the case) */
      break;
    case OSD_MSG_SCORPIUS_ROCK_ATTACK:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_NONE, 10, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aRockNRoll);
        StartSound(GEMS_AUDIO_SFX_PINBALL_FORTRESS_RUMBLE_LOOP);
      }
      /* (then-path ended the case) */
      break;
    case OSD_MSG_SCORPIUS_POST_ROCK_ATTACK:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_SCROLL_FROM_LEFT, 50, OSD_EXIT_ANIM_SCROLL_TO_LEFT, aRadicalDamage);
      }
      score = 200000;
      StartSound(GEMS_AUDIO_SFX_BIG_OBJECT_DESTROYED);
      break;
    case OSD_MSG_FALL_DOWN_FROM_SCORPIUS:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_NONE_PERSISTENT, 30, OSD_EXIT_ANIM_SPLIT_TEXT, aGoingAnywhere_Q);
      }
      StartSound(GEMS_AUDIO_SFX_PISTON_CHUTE_DESCEND);
      break;
    case OSD_MSG_SCORPIUS_FALLING_FROM_BOSS_ROOM:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FIERY_RED, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_SCROLL_FROM_RIGHT, 0, OSD_EXIT_ANIM_SCROLL_TO_LEFT, aAaaaaAaaAaAAA_);
      }
      StartSound(GEMS_AUDIO_SFX_FALLING_WHISTLE);
      break;
    case OSD_MSG_MINECART_MOVE_IT_PROMPT:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_YELLOW, 0, OSD_ENTER_ANIM_FOLDING_LETTERS, 10, OSD_EXIT_ANIM_SWIPE_UP, aMoveIt);
      }
      score = 15000;
      GEMS_PlayJingle(GEMS_AUDIO_EMPTY_OD);
      break;
    case OSD_MSG_MINECART_BEGIN_MOVING:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_RED, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 40, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aHangOnSonic);
      }
      /* (then-path ended the case) */
      break;
    case OSD_MSG_MINECART_LOOPING_BONUS:
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, 0, OSD_ENTER_ANIM_NONE, 10, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aDetour100000);
      score = 100000;
      break;
    case OSD_MSG_MINECART_FLIPPER_WHACKING_CART_1:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_YELLOW, 0, OSD_ENTER_ANIM_NONE, 10, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aRoughRide_Q);
      }
      StartSound(GEMS_AUDIO_SFX_HEAVY_METAL_COLLIDE);
      break;
    case OSD_MSG_MINECART_FLIPPER_WHACKING_CART_2:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FIERY_RED, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_SPLIT_TEXT, 50, OSD_EXIT_ANIM_CLIP_BOX_TO_MIDDLE, aHeyCutItOut);
      }
      StartSound(GEMS_AUDIO_SFX_SLOWDOWN_SKID);
      break;
    case OSD_MSG_REXXON_JUMP_UP:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_RED, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 50, OSD_EXIT_ANIM_NONE, aJumpUp___);
      }
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_DANGER);
      break;
    case OSD_MSG_REXXON_THE_BUTTONS_iii:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 10, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aTheButtons);
      }
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_DANGER);
      break;
    case OSD_MSG_REXXON_GREAT_ESCAPE:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_GREEN, 0, OSD_ENTER_ANIM_SWIPE_FROM_LEFT, 40, OSD_EXIT_ANIM_SWIPE_UP, aGreatEscape);
      }
      score = 15000;
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_EXTRA_BALL);
      break;
    case OSD_MSG_MUD_LAUNCHER_ACTIVATE:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, 0, OSD_ENTER_ANIM_NONE_PERSISTENT, 30, OSD_EXIT_ANIM_SPLIT_TEXT, aLaunchingUp);
      }
      /* (then-path ended the case) */
      break;
    case OSD_MSG_SCORPIUS_DAMAGING_BODY_AARGH:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_YELLOW, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 40, OSD_EXIT_ANIM_NONE, aArghhH);
      }
      score = 15000;
      StartSound(GEMS_AUDIO_SFX_SLINGSHOT_BUMPER_HIT);
      break;
    case OSD_MSG_SCORPIUS_DAMAGING_TAIL_KEEP_IT_UP:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 40, OSD_EXIT_ANIM_NONE, aKeepItUp);
      }
      score = 15000;
      StartSound(GEMS_AUDIO_SFX_BOSS_TAKEN_DAMAGE);
      break;
    case OSD_MSG_AWARD_SCORE_QUESTION:
      score = 5000;
      break;
    case OSD_MSG_LOOP_DE_FORCE_BONUS:
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_SWIPE_FROM_LEFT, 40, OSD_EXIT_ANIM_NONE, aBonus200000);
      score = 200000;
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_SUCCESS_JINGLE);
      break;
    case OSD_MSG_USING_SHORTCUT_MUD_LAUNCHER:
      QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 40, OSD_EXIT_ANIM_SWIPE_UP, aMovingUp___);
      score = 75000;
      StartSound(GEMS_AUDIO_SFX_TELEPORT_THE_MACHINE);
      break;
    case OSD_MSG_SCORPIUS_JUMPED_INTO_TRAP_SEWER_WARP:
      QueueMessage(OSD_MSG_COLOUR_FLAT_RED, 0, OSD_ENTER_ANIM_SCROLL_FROM_RIGHT, 0, OSD_EXIT_ANIM_SCROLL_TO_LEFT, aOops___Oops___);
      StartSound(GEMS_AUDIO_SFX_TELEPORT_THE_MACHINE);
      break;
    case OSD_MSG_SCORPIUS_QUICK_JUMP_INSIDE:
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 30, OSD_EXIT_ANIM_NONE, aQuickJumpInsid);
      break;
    case OSD_MSG_RAISING_RAIL_BRIDGE:
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_SCROLL_FROM_RIGHT, 0, OSD_EXIT_ANIM_SCROLL_TO_LEFT, aRaisingRailBri);
      QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, 0, OSD_ENTER_ANIM_NONE, 30, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aGoForTheCart);
      score = 200000;
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_SUCCESS_JINGLE);
      break;
    case OSD_MSG_MINECART_FORGOT_TO_RAISE_BRIDGE:
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 40, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aPullSwitchFirs);
      break;
    case OSD_MSG_SCORPIUS_TAIL_DESTROYED:
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_NONE_PERSISTENT, 60, OSD_EXIT_ANIM_SWIPE_UP, aTailDestroyed);
      QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 60, OSD_EXIT_ANIM_NONE, aFinishScorpius);
      score = 100000;
      StartSound(GEMS_AUDIO_SFX_ERUPTION_BONUS);
      break;
    case OSD_MSG_SCORPIUS_ENTER_BOSS_ROOM:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_NONE, 1, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aDestroyScorpiu);
      }
      /* (then-path ended the case) */
      break;
    }
    break;
  case LEVEL_LAVA_POWERHOUSE:
    switch(id){
    case 1:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_NONE_PERSISTENT, 40, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aGotcha);
      }
      score = 50000;
      break;
    case 2:
      QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 90, OSD_EXIT_ANIM_SWIPE_UP, aTeleporting___);
      score = 75000;
      break;
    case 3:
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_FOLDING_LETTERS, 60, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aClosingDrainPl);
      score = 100000;
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_SUCCESS_JINGLE);
      break;
    case 4:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 90, OSD_EXIT_ANIM_NONE, aPlugsAreClosed);
      }
      score = 75000;
      StartSound(GEMS_AUDIO_SFX_WAY_TO_GO_SONIC);
      break;
    case 5:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_RED, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 90, OSD_EXIT_ANIM_NONE, aFerronAlarm);
      }
      score = 5000;
      StartSound(GEMS_AUDIO_SFX_CLUCK_FERRON_ALERT);
      break;
    case 6:
    case 34:
      sprintf(buf, aDxMultiplier, (id == 6 ? tcMultiplier : lpMultiplier));
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_NONE_PERSISTENT, 60, OSD_EXIT_ANIM_CLIP_BOX_TO_MIDDLE, buf);
      score = 50000;
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_SUCCESS_JINGLE);
      break;
    case 7:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_SCROLL_FROM_LEFT, 40, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aLuckyAgain_Q);
      }
      score = 15000;
      StartSound(GEMS_AUDIO_SFX_THROUGH_CHUTE_UP);
      break;
    case 8:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_YELLOW, 0, OSD_ENTER_ANIM_SWIPE_FROM_LEFT, 60, OSD_EXIT_ANIM_SCROLL_TO_LEFT, aBogusMan___);
      }
      /* (then-path ended the case) */
      break;
    case 9:
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_NONE, 40, OSD_EXIT_ANIM_SPLIT_TEXT, aPressureBonus);
      break;
    case 10:
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_SCROLL_FROM_RIGHT, 0, OSD_EXIT_ANIM_SCROLL_TO_LEFT, aCoolingDownBon);
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_UNLOCKED_JINGLE);
      break;
    case 11:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FIERY_RED, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_SWIPE_FROM_LEFT, 60, OSD_EXIT_ANIM_SWIPE_UP, aSteamArena);
      }
      score = 25000;
      break;
    case 12:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_RED, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 140, OSD_EXIT_ANIM_NONE, aClucksAreComin);
        StartSound(GEMS_AUDIO_SFX_CLUCK_FERRON_ALERT);
      }
      /* (then-path ended the case) */
      break;
    case 13:
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_NONE, 1, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aBustingDoor___);
      score = 15000;
      break;
    case 14:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_NONE_PERSISTENT, 60, OSD_EXIT_ANIM_SCROLL_TO_RIGHT, aGoingDown_Q);
      }
      score = 5000;
      break;
    case 16:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_SCROLL_FROM_RIGHT, 0, OSD_EXIT_ANIM_SCROLL_TO_LEFT, aDestroyTheEvil);
      }
      /* (then-path ended the case) */
      break;
    case 18:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_NONE_PERSISTENT, 60, OSD_EXIT_ANIM_SPLIT_TEXT, aGettingScared_Q);
      }
      score = 15000;
      StartSound(GEMS_AUDIO_SFX_PISTON_CHUTE_DESCEND);
      break;
    case 19:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_NONE_PERSISTENT, 120, OSD_EXIT_ANIM_SPLIT_TEXT, aGoingDown_Q_0);
      }
      score = 5000;
      StartSound(GEMS_AUDIO_SFX_PISTON_CHUTE_DESCEND);
      break;
    case 20:
      QueueMessage(OSD_MSG_COLOUR_FLAT_YELLOW, 0, OSD_ENTER_ANIM_NONE_PERSISTENT, 90, OSD_EXIT_ANIM_CLIP_BOX_TO_MIDDLE, aOhNoooOO___);
      StartSound(GEMS_AUDIO_SFX_OH_NOOOOOOO);
      break;
    case 21:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_NONE_PERSISTENT, 40, OSD_EXIT_ANIM_SPLIT_TEXT, aGotHim);
      }
      /* (then-path ended the case) */
      break;
    case 22:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_YELLOW, 0, OSD_ENTER_ANIM_NONE, 40, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aRightOnSonic);
      }
      score = 25000;
      break;
    case 23:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_NONE, 40, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aTotalAction);
      }
      score = 15000;
      break;
    case 24:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_GREEN, 0, OSD_ENTER_ANIM_SCROLL_FROM_RIGHT, 0, OSD_EXIT_ANIM_SCROLL_TO_LEFT, aLightAllGatesF);
      }
      score = 50000;
      StartSound(GEMS_AUDIO_SFX_SWITCH_OR_LOOP_DE_FORCE);
      break;
    case 25:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 90, OSD_EXIT_ANIM_NONE, aCoolLoop);
      }
      score = 25000;
      StartSound(GEMS_AUDIO_SFX_POSITIVE_COMPUTER_BEEPS_2);
      break;
    case 26:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_GREEN, 0, OSD_ENTER_ANIM_NONE, 30, OSD_EXIT_ANIM_SPLIT_TEXT, aYeaah);
      }
      score = 50000;
      StartSound(GEMS_AUDIO_SFX_POSITIVE_COMPUTER_BEEPS_2);
      break;
    case 27:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_YELLOW, 0, OSD_ENTER_ANIM_FOLDING_LETTERS, 90, OSD_EXIT_ANIM_CLIP_BOX_TO_MIDDLE, aJumpToDropDown);
      }
      /* (then-path ended the case) */
      break;
    case 28:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_FOLDING_LETTERS, 50, OSD_EXIT_ANIM_SWIPE_UP, aJumpInsideRobo);
      }
      /* (then-path ended the case) */
      break;
    case 30:
      QueueMessage(OSD_MSG_COLOUR_FLAT_GREEN, 0, OSD_ENTER_ANIM_NONE, 40, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aHitItAgain___);
      score = 5000;
      StartSound(GEMS_AUDIO_SFX_SWITCH_HIT);
      break;
    case 31:
      QueueMessage(OSD_MSG_COLOUR_FLAT_RED, 0, OSD_ENTER_ANIM_NONE, 10, OSD_EXIT_ANIM_FLASH_TEXT_OUT, a500000_0);
      QueueMessage(OSD_MSG_COLOUR_FLAT_GREEN, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 60, OSD_EXIT_ANIM_CLIP_BOX_TO_MIDDLE, aEmeraldShaft);
      score = 500000;
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_SUCCESS_JINGLE);
      break;
    case 32:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_YELLOW, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 20, OSD_EXIT_ANIM_NONE, aLetSBoogie___);
      }
      score = 15000;
      StartSound(GEMS_AUDIO_SFX_WORMS_APPEAR);
      break;
    case 33:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_SWIPE_FROM_LEFT, 30, OSD_EXIT_ANIM_SCROLL_TO_RIGHT, aRoboheadDown);
      }
      score = 75000;
      StartSound(GEMS_AUDIO_SFX_BIG_OBJECT_DESTROYED);
      break;
    case 35:
    case 37:
      sprintf(buf, aBustSFirst___, (id == 35 ? aDoor : aCork));
      QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_NONE_PERSISTENT, 20, OSD_EXIT_ANIM_FLASH_TEXT_OUT, buf);
      score = 50000;
      StartSound(GEMS_AUDIO_SFX_ENEMY_DESTROYED);
      break;
    case 36:
      QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, 0, OSD_ENTER_ANIM_NONE, 10, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aDoorOpen);
      score = 50000;
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_SUCCESS_JINGLE);
      break;
    }
    break;
  case LEVEL_THE_MACHINE:
    switch(id){
    case 1:
      QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_SCROLL_FROM_RIGHT, 50, OSD_EXIT_ANIM_SWIPE_UP, aEnteringLiftSh);
      score = 25000;
      StartSound(GEMS_AUDIO_SFX_GEAR_GRIND);
      break;
    case 2:
      QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_SCROLL_FROM_LEFT, 50, OSD_EXIT_ANIM_SWIPE_UP, aFindOtherGems);
      score = 25000;
      StartSound(GEMS_AUDIO_SFX_GEAR_GRIND);
      break;
    case 3:
    case 51:
      sprintf(buf, aPowerChamberDx, (id == 51 ? chamberLeft : chamberRight));
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 90, OSD_EXIT_ANIM_NONE, buf);
      score = 75000;
      break;
    case 4:
    case 7:
      sprintf(buf, aSWheelStopped, (id == 4 ? aLeft : aRight));
      QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_SPLIT_TEXT, 90, OSD_EXIT_ANIM_NONE, buf);
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_UNLOCKED_JINGLE);
      break;
    case 5:
    case 8:
      sprintf(buf, aSpinningSWheel, (id == 5 ? aLeft : aRight));
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_SPLIT_TEXT, 90, OSD_EXIT_ANIM_NONE, buf);
      break;
    case 6:
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_SPLIT_TEXT, 90, OSD_EXIT_ANIM_NONE, aShortCircuit);
      break;
    case 9:
    case 12:
      sprintf(buf, aSDrainPlugOn, (id == 9 ? aLeft : aRight));
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_FOLDING_LETTERS, 60, OSD_EXIT_ANIM_CLIP_BOX_TO_MIDDLE, buf);
      score = 100000;
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_SUCCESS_JINGLE);
      break;
    case 10:
      QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_NONE_PERSISTENT, 50, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aRadicalShootin);
      score = 50000;
      StartSound(GEMS_AUDIO_SFX_WAY_TO_GO_SONIC);
      break;
    case 11:
      QueueMessage(OSD_MSG_COLOUR_FLAT_YELLOW, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 30, OSD_EXIT_ANIM_SWIPE_UP, aRightOnTarget);
      score = 25000;
      StartSound(GEMS_AUDIO_SFX_SWITCH_HIT);
      break;
    case 13:
      QueueMessage(OSD_MSG_COLOUR_FLAT_RED, 0, OSD_ENTER_ANIM_NONE, 1, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aPlugBusted);
      StartSound(GEMS_AUDIO_SFX_UNK_DEEP_WOBBLE);
      break;
    case 14:
      QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 60, OSD_EXIT_ANIM_SWIPE_UP, aRapidTransport);
      score = 75000;
      StartSound(GEMS_AUDIO_TELEPORT_ENTER_THE_MACHINE);
      StartSound(GEMS_AUDIO_SFX_TELEPORT_THE_MACHINE);
      break;
    case 15:
      QueueMessage(OSD_MSG_COLOUR_FLAT_RED, 0, OSD_ENTER_ANIM_SWIPE_FROM_LEFT, 60, OSD_EXIT_ANIM_CLIP_BOX_TO_MIDDLE, aSorryGoingNowh);
      score = 15000;
      StartSound(GEMS_AUDIO_TELEPORT_ENTER_THE_MACHINE);
      break;
    case 16:
      QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 50, OSD_EXIT_ANIM_SWIPE_UP, aFindHiddenEmer);
      score = 75000;
      StartSound(GEMS_AUDIO_TELEPORT_ENTER_THE_MACHINE);
      StartSound(GEMS_AUDIO_SFX_TELEPORT_THE_MACHINE);
      break;
    case 17:
      sprintf(buf, aDxMultiplier, tcMultiplier);
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_NONE_PERSISTENT, 60, OSD_EXIT_ANIM_SWIPE_UP, buf);
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_UNLOCKED_JINGLE);
      break;
    case 18:
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_SCROLL_FROM_RIGHT, 0, OSD_EXIT_ANIM_SCROLL_TO_LEFT, aTotalMega_looo);
      score = 200000;
      StartSound(GEMS_AUDIO_SFX_POSITIVE_COMPUTER_BEEPS_2);
      break;
    case 19:
      QueueMessage(OSD_MSG_COLOUR_FLAT_RED, 0, OSD_ENTER_ANIM_NONE, 1, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aBigMistake);
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_DANGER);
      break;
    case 20:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_GREEN, 0, OSD_ENTER_ANIM_SWIPE_FROM_LEFT, 40, OSD_EXIT_ANIM_SCROLL_TO_RIGHT, aUltraCoolSlide);
        score = 100000;
        StartSound(GEMS_AUDIO_SFX_ULTRA_COOL_SLIDE);
      }
      /* (then-path ended the case) */
      break;
    case 21:
      QueueMessage(OSD_MSG_COLOUR_FLAT_YELLOW, 0, OSD_ENTER_ANIM_FOLDING_LETTERS, 40, OSD_EXIT_ANIM_SCROLL_TO_LEFT, aBusterBusted);
      score = 50000;
      StartSound(GEMS_AUDIO_SFX_ENEMY_DESTROYED);
      break;
    case 22:
      QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_NONE_PERSISTENT, 10, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aDoTheFlipperCa);
      score = 15000;
      StartSound(GEMS_AUDIO_SFX_PISTON_CHUTE_DESCEND);
      break;
    case 23:
      sprintf(buf, aPistonLightsDx, pistonLights);
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, 0, OSD_ENTER_ANIM_NONE_PERSISTENT, 40, OSD_EXIT_ANIM_FLASH_TEXT_OUT, buf);
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_SUCCESS_JINGLE);
      break;
    case 24:
      QueueMessage(OSD_MSG_COLOUR_FLAT_RED, 0, OSD_ENTER_ANIM_SCROLL_FROM_RIGHT, 40, OSD_EXIT_ANIM_SCROLL_TO_LEFT, aBadMoveBro___);
      score = 5000;
      StartSound(GEMS_AUDIO_TELEPORT_ENTER_THE_MACHINE);
      StartSound(GEMS_AUDIO_SFX_TELEPORT_THE_MACHINE);
      break;
    case 25:
      QueueMessage(OSD_MSG_COLOUR_FLAT_GREEN, 0, OSD_ENTER_ANIM_NONE, 1, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aFlipperUp);
      StartSound(GEMS_AUDIO_TELEPORT_ENTER_THE_MACHINE);
      break;
    case 26:
      score = 5000;
      StartSound(GEMS_AUDIO_SFX_THROUGH_CHUTE_UP);
      break;
    case 28:
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_SWIPE_FROM_LEFT, 40, OSD_EXIT_ANIM_SCROLL_TO_RIGHT, aCellOpen);
      score = 100000;
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_SUCCESS_JINGLE);
      break;
    case 29:
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, 0, OSD_ENTER_ANIM_NONE, 1, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aEmeraldRelease);
      score = 100000;
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_SUCCESS_JINGLE);
      break;
    case 30:
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_SPLIT_TEXT, 40, OSD_EXIT_ANIM_SWIPE_UP, aAllCellsOpen);
      QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_NONE, 1, OSD_EXIT_ANIM_FLASH_TEXT_OUT, a500000_1);
      score = 500000;
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_UNLOCKED_JINGLE);
      break;
    case 31:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_NONE, 1, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aUnlocking___);
      }
      score = 15000;
      break;
    case 34:
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_SCROLL_FROM_RIGHT, 0, OSD_EXIT_ANIM_SCROLL_TO_LEFT, aDestroyTheVeg_);
      score = 50000;
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_UNLOCKED_JINGLE);
      break;
    case 35:
      QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_FOLDING_LETTERS, 50, OSD_EXIT_ANIM_SWIPE_UP, aSurgeActivated);
      score = 100000;
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_SUCCESS_JINGLE);
      break;
    case 36:
      QueueMessage(OSD_MSG_COLOUR_FLAT_GREEN, 0, OSD_ENTER_ANIM_NONE, 1, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aCMonLetSDoIt);
      score = 25000;
      break;
    case 37:
      QueueMessage(OSD_MSG_COLOUR_FLAT_YELLOW, 0, OSD_ENTER_ANIM_FOLDING_LETTERS, 40, OSD_EXIT_ANIM_NONE, aNeverGiveUp);
      break;
    case 38:
      QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, 0, OSD_ENTER_ANIM_SCROLL_FROM_RIGHT, 40, OSD_EXIT_ANIM_SCROLL_TO_LEFT, aPlatformStoppe);
      score = 50000;
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_SUCCESS_JINGLE);
      break;
    case 39:
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_SCROLL_FROM_RIGHT, 40, OSD_EXIT_ANIM_SCROLL_TO_LEFT, aPlatformStarte);
      score = 50000;
      break;
    case 40:
      QueueMessage(OSD_MSG_COLOUR_FLAT_RED, 0, OSD_ENTER_ANIM_SWIPE_FROM_LEFT, 40, OSD_EXIT_ANIM_SWIPE_UP, aLoopOfDeceptio);
      StartSound(GEMS_AUDIO_SFX_SWITCH_OR_LOOP_DE_FORCE);
      break;
    case 41:
      QueueMessage(OSD_MSG_COLOUR_FLAT_RED, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 30, OSD_EXIT_ANIM_SWIPE_UP, aWrongWay_Q);
      StartSound(GEMS_AUDIO_SFX_THROUGH_CHUTE_UP);
      break;
    case 42:
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_SWIPE_FROM_LEFT, 60, OSD_EXIT_ANIM_CLIP_BOX_TO_MIDDLE, aAnimalPrison);
      score = 15000;
      StartSound(GEMS_AUDIO_SFX_CLUCK_FERRON_ALERT);
      break;
    case 43:
      QueueMessage(OSD_MSG_COLOUR_FLAT_YELLOW, 0, OSD_ENTER_ANIM_NONE, 1, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aYeaahSonic);
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_SUCCESS_JINGLE);
      break;
    case 44:
      QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_SCROLL_FROM_RIGHT, 0, OSD_EXIT_ANIM_SCROLL_TO_LEFT, aGoingDoooOOWN_);
      score = 15000;
      StartSound(GEMS_AUDIO_SFX_FALLING_WHISTLE);
      break;
    case 45:
      QueueMessage(OSD_MSG_COLOUR_FLAT_RED, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 1, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aSmashing);
      score = 15000;
      StartSound(GEMS_AUDIO_SFX_HEAVY_METAL_COLLIDE);
      break;
    case 46:
      QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_SCROLL_FROM_RIGHT, 0, OSD_EXIT_ANIM_SCROLL_TO_LEFT, aBothTubesBuste);
      QueueMessage(OSD_MSG_COLOUR_FLAT_RED, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 60, OSD_EXIT_ANIM_NONE, aNowShootInside);
      score = 500000;
      StartSound(GEMS_AUDIO_SFX_BIG_OBJECT_DESTROYED);
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_UNLOCKED_JINGLE);
      break;
    case 47:
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_SCROLL_FROM_RIGHT, 0, OSD_EXIT_ANIM_SCROLL_TO_LEFT, aInfluxTubeDest);
      QueueMessage(OSD_MSG_COLOUR_FLAT_GREEN, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 60, OSD_EXIT_ANIM_NONE, aGetTheOtherOne);
      score = 100000;
      StartSound(GEMS_AUDIO_SFX_BIG_OBJECT_DESTROYED);
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_UNLOCKED_JINGLE);
      break;
    case 48:
      QueueMessage(OSD_MSG_COLOUR_FLAT_RED, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 60, OSD_EXIT_ANIM_SWIPE_UP, aBustTubesFirst);
      score = 50000;
      StartSound(GEMS_AUDIO_SFX_ENEMY_DESTROYED);
      break;
    case 49:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_NONE, 1, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aYeahYeahYeah);
        StartSound(GEMS_AUDIO_SFX_VEG_O_MACHINE_DAMAGE);
      }
      StartSound(GEMS_AUDIO_SFX_SLINGSHOT_BUMPER_HIT);
      score = 15000;
      break;
    case 50:
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 60, OSD_EXIT_ANIM_NONE, aOverheating);
      score = 25000;
      StartSound(GEMS_AUDIO_SFX_CLUCK_FERRON_ALERT);
      break;
    }
    break;
  case LEVEL_SHOWDOWN:
    switch(id){
    case 7:
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_NONE, 60, OSD_EXIT_ANIM_SWIPE_UP, aChimney3x);
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_SUCCESS_JINGLE);
      score = bonusMult * 100000;
      FormatNumber(buf, score);
      QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_NONE_PERSISTENT, 50, OSD_EXIT_ANIM_FLASH_TEXT_OUT, buf);
      break;
    case 8:
      QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 50, OSD_EXIT_ANIM_NONE, aChimneyRamp);
      score = bonusMult * 15000;
      StartSound(GEMS_AUDIO_SFX_THROUGH_CHUTE_UP);
      break;
    case 9:
      OSD_ClearMessageQueue();
      bonusMult++;
      sprintf(buf, aDxMultiplier_0, bonusMult);
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_NONE_PERSISTENT, 30, OSD_EXIT_ANIM_CLIP_BOX_TO_MIDDLE, buf);
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_SUCCESS_JINGLE);
      break;
    case 10:
      QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, 0, OSD_ENTER_ANIM_SCROLL_FROM_RIGHT, 0, OSD_EXIT_ANIM_SCROLL_TO_LEFT, aLightAllGate_0);
      StartSound(GEMS_AUDIO_SFX_SWITCH_OR_LOOP_DE_FORCE);
      score = bonusMult * 50000;
      break;
    case 11:
      OSD_ClearMessageQueue();
      QueueMessage(OSD_MSG_COLOUR_FLAT_YELLOW, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 60, OSD_EXIT_ANIM_NONE, aHitOtherTarget);
      break;
    case 13:
      score = bonusMult * 5000;
      StartSound(GEMS_AUDIO_SFX_THROUGH_CHUTE_UP);
      break;
    case 14:
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_NONE, 10, OSD_EXIT_ANIM_NONE, aReadyToFry_Q);
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_DANGER);
      break;
    case 16:
      OSD_ClearMessageQueue();
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 40, OSD_EXIT_ANIM_NONE, aEruptionBonus);
      StartSound(GEMS_AUDIO_SFX_ERUPTION_BONUS);
      score = bonusMult * 25000;
      if(showA >> 5 || showB >> 5)
        score *= (showA + showB) >> 5;
      FormatNumber(buf, score);
      QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_NONE_PERSISTENT, 50, OSD_EXIT_ANIM_FLASH_TEXT_OUT, buf);
      break;
    case 19:
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_NONE, 60, OSD_EXIT_ANIM_SWIPE_UP, aRumblingLoop4x);
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_SUCCESS_JINGLE);
      score = bonusMult * 100000;
      FormatNumber(buf, score);
      QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_NONE_PERSISTENT, 50, OSD_EXIT_ANIM_FLASH_TEXT_OUT, buf);
      break;
    case 20:
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, 0, OSD_ENTER_ANIM_NONE, 40, OSD_EXIT_ANIM_NONE, aRumblingLoop);
      score = bonusMult * 15000;
      StartSound(GEMS_AUDIO_SFX_THROUGH_CHUTE_UP);
      break;
    case 24:
      QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 60, OSD_EXIT_ANIM_SWIPE_UP, aDashAway);
      score = bonusMult * 50000;
      StartSound(GEMS_AUDIO_SFX_SWITCH_OR_LOOP_DE_FORCE);
      break;
    case 28:
      QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 20, OSD_EXIT_ANIM_NONE, aKeepGoing___);
      score = bonusMult * 15000;
      StartSound(GEMS_AUDIO_SFX_PLAYER_JUMP);
      break;
    case 85:
      QueueMessage(OSD_MSG_COLOUR_FLAT_YELLOW, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 60, OSD_EXIT_ANIM_NONE, aAlreadyLitMan_);
      StartSound(GEMS_AUDIO_SFX_HEAVY_METAL_COLLIDE);
      break;
    case 86:
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 6, OSD_ENTER_ANIM_NONE, 30, OSD_EXIT_ANIM_SWIPE_UP, aAirSurfingDude);
      break;
    case 87:
      QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_NONE, 30, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aBalloonMania);
      score = 15000;
      StartSound(GEMS_AUDIO_SFX_SLINGSHOT_BUMPER_HIT);
      break;
    case 88:
    case 89:
    case 90:
      OSD_ClearMessageQueue();
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_NONE, 35, OSD_EXIT_ANIM_NONE, (id == 88 ? aPartyTime : id == 89 ? aDemolition : aRockNRoll_0));
      score = bonusMult * 5000;
      StartSound(GEMS_AUDIO_SFX_SLINGSHOT_BUMPER_HIT);
      break;
    case 91:
    case 96:
      OSD_ClearMessageQueue();
      sprintf(buf, aEruptionTimerD, (id == 91 ? showA : showB) >> 5);
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_NONE, 15, OSD_EXIT_ANIM_NONE, buf);
      break;
    case 93:
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_NONE, 20, OSD_EXIT_ANIM_NONE, aRockIt);
      score = bonusMult * 50000;
      FormatNumber(buf, score);
      QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_NONE_PERSISTENT, 50, OSD_EXIT_ANIM_FLASH_TEXT_OUT, buf);
      StartSound(GEMS_AUDIO_SFX_BIG_OBJECT_DESTROYED);
      break;
    case 94:
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_NONE, 15, OSD_EXIT_ANIM_NONE, aNailedIt);
      score = 5000;
      StartSound(GEMS_AUDIO_SFX_SWITCH_HIT);
      break;
    case 95:
    case 97:
      OSD_ClearMessageQueue();
      sprintf(buf, aSRockWillShoot, (id == 95 ? aLeft : aRight));
      QueueMessage(OSD_MSG_COLOUR_FLAT_YELLOW, 0, OSD_ENTER_ANIM_SWIPE_FROM_LEFT, 30, OSD_EXIT_ANIM_FLASH_TEXT_OUT, buf);
      score = 100000;
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_SUCCESS_JINGLE);
      break;
    case 98:
      QueueMessage(OSD_MSG_COLOUR_FLAT_RED, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 60, OSD_EXIT_ANIM_NONE, aTargetsReset);
      StartSound(GEMS_AUDIO_SFX_HEAVY_METAL_COLLIDE);
      break;
    case 99:
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_NONE_PERSISTENT, 50, OSD_EXIT_ANIM_NONE, aNotEnoughEmera);
      sprintf(buf, aGetDMore, numEmeralds[currentLevel] - players[currentPlayer].emeralds);
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_NONE_PERSISTENT, 60, OSD_EXIT_ANIM_FLASH_TEXT_OUT, buf);
      StartSound(GEMS_AUDIO_SFX_PISTON_CHUTE_DESCEND);
      break;
    case 0:
      QueueMessage(OSD_MSG_COLOUR_FLAT_YELLOW, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 20, OSD_EXIT_ANIM_NONE, unk_BEEBC);
      break;
    case 1:
      OSD_ClearMessageQueue();
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_SWIPE_FROM_LEFT, 10, OSD_EXIT_ANIM_NONE, aBlockDestroyed);
      QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, 0, OSD_ENTER_ANIM_NONE, 10, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aHitTriggerAgai);
      StartSound(GEMS_AUDIO_SFX_BIG_OBJECT_DESTROYED);
      break;
    case 2:
      QueueMessage(OSD_MSG_COLOUR_RAINBOW, OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING, OSD_ENTER_ANIM_FOLDING_LETTERS, 80, OSD_EXIT_ANIM_CLIP_BOX_TO_MIDDLE, aRampOpen);
      GEMS_PlayJingle(GEMS_AUDIO_EVENT_SUCCESS_JINGLE);
      score = 500000;
      break;
    case 3:
      strcpy(buf, "TRIGGER ");
      score = bonusMult * 50000;
      FormatNumber(buf + 8, score);
      QueueMessage(OSD_MSG_COLOUR_FLAT_GREEN, OSD_MSG_COLOUR_ANIM_FLASHING, OSD_ENTER_ANIM_NONE, 60, OSD_EXIT_ANIM_NONE, buf);
      StartSound(GEMS_AUDIO_SFX_SWITCH_OR_LOOP_DE_FORCE);
      break;
    case 17:
      OSD_ClearMessageQueue();
      sprintf(buf, aRobotnikBonusX, ++robotnikHits);
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 70, OSD_EXIT_ANIM_NONE, buf);
      score = bonusMult * 50000;
      StartSound(GEMS_AUDIO_SFX_SOCK_LAUNCH);
      break;
    case 22:
      OSD_ClearMessageQueue();
      QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_NONE, 30, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aGotHim_0);
      score = bonusMult * 50000;
      StartSound(GEMS_AUDIO_SFX_ENEMY_DESTROYED);
      break;
    case 44:
    case 45:
    case 46:
      OSD_ClearMessageQueue();
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 40, OSD_EXIT_ANIM_NONE, (id == 44 ? aEerrr___click : id == 45 ? asc_BEF2A : asc_BEF38));
      break;
    case 47:
      OSD_ClearMessageQueue();
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 90, OSD_EXIT_ANIM_NONE, aRobotnikSShip);
      break;
    case 48:
      OSD_ClearMessageQueue();
      QueueMessage(OSD_MSG_COLOUR_FLAT_CYAN, 0, OSD_ENTER_ANIM_NONE_PERSISTENT, 40, OSD_EXIT_ANIM_SPLIT_TEXT, aBustBlocksFirs);
      score = bonusMult * 50000;
      StartSound(GEMS_AUDIO_SFX_ENEMY_DESTROYED);
      break;
    case 50:
      OSD_ClearMessageQueue();
      QueueMessage(OSD_MSG_COLOUR_FLAT_YELLOW, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 90, OSD_EXIT_ANIM_NONE, aSmellMySocks);
      break;
    case 52:
      QueueMessage(OSD_MSG_COLOUR_FLAT_YELLOW, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 70, OSD_EXIT_ANIM_NONE, aIGotYou);
      break;
    case 55:
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 80, OSD_EXIT_ANIM_NONE, aNotMuchTime);
      break;
    case 56:
      StartSound(GEMS_AUDIO_SFX_ENEMY_DESTROYED);
      OSD_ClearMessageQueue();
      QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_SCROLL_FROM_RIGHT, 0, OSD_EXIT_ANIM_SCROLL_TO_LEFT, aRobotnikIsGett);
      QueueMessage(OSD_MSG_COLOUR_TOXIC_GREEN, 0, OSD_ENTER_ANIM_NONE, 20, OSD_EXIT_ANIM_FLASH_TEXT_OUT, aGoGetHim);
      break;
    case 58:
      QueueMessage(OSD_MSG_COLOUR_FLAT_YELLOW, 0, OSD_ENTER_ANIM_NONE, 60, OSD_EXIT_ANIM_SWIPE_UP, aStrike3YerOut);
      break;
    case 59:
      QueueMessage(OSD_MSG_COLOUR_FLAT_YELLOW, 0, OSD_ENTER_ANIM_NONE, 60, OSD_EXIT_ANIM_SWIPE_UP, aStrike1);
      break;
    case 60:
      QueueMessage(OSD_MSG_COLOUR_FLAT_YELLOW, 0, OSD_ENTER_ANIM_NONE, 60, OSD_EXIT_ANIM_SWIPE_UP, aStrike2);
      break;
    case 66:
      if(newMessage){
        QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_NONE, 30, OSD_EXIT_ANIM_NONE, aOuch);
      }
      /* (then-path ended the case) */
      break;
    case 67:
      OSD_ClearMessageQueue();
      score = (u = *(p = &robotnikHits)) * 50000 * 2;
      sprintf(buf, aDX100kD, u, score);
      if(*p)
        QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 40, OSD_EXIT_ANIM_NONE, buf);
      if(*(p = &robotnikLeft)){
        sprintf(buf, aDMoreToGo, *p);
        QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 70, OSD_EXIT_ANIM_NONE, buf);
      }else{
        OSD_ClearMessageQueue();
        QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 90, OSD_EXIT_ANIM_NONE, aTotalRobotnikB);
        FormatNumber(buf, score * 10);
        QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 90, OSD_EXIT_ANIM_NONE, buf);
        QueueMessage(OSD_MSG_COLOUR_FIERY_RED, 0, OSD_ENTER_ANIM_SPLIT_TEXT, 70, OSD_EXIT_ANIM_NONE, aGoodbyeRobotni);
      }
      break;
    }
    break;
  }
  AwardScore(score);
  prevMessageId = id;
}

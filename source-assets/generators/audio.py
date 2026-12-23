"""Bake mono game effects from the credited originals. Requires FFmpeg on PATH."""
from array import array
from pathlib import Path
from subprocess import check_output
import math
import wave

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / 'source-assets/audio'
OUT = ROOT / 'assets/audio'
RATE = 44100

def read(name, filters='anull'):
    data = check_output(['ffmpeg','-v','error','-i',str(SRC/name),'-af',filters,
                         '-ar',str(RATE),'-ac','1','-f','f32le','-'])
    return array('f',data)

def write(name, signal, db=-4, loop=False):
    scale = 32767 * 10**(db/20) / max(map(abs,signal))
    pcm = array('h')
    for i, value in enumerate(signal):
        envelope = 1 if loop else min(1,i/18,(len(signal)-1-i)/360)
        pcm.append(round(value*scale*envelope))
    with wave.open(str(OUT/(name+'.wav')),'wb') as out:
        out.setparams((1,2,RATE,0,'NONE',''))
        out.writeframes(pcm.tobytes())
    print(name, len(pcm), round(20*math.log10(max(map(abs,pcm))/32768),1),'dBFS')

def layer(base, top, gain, delay=0):
    start = round(delay*RATE)
    for i in range(min(len(top),len(base)-start)):
        base[i+start] += gain*top[i]
    return base

# The source has baked-in stereo motion. Use short-window RMS compensation
# and crossfade the ends at an interior cut so the loop seam stays continuous.
wing = read('mosquito.wav','highpass=f=170')
energy = [0]
for sample in wing:
    energy.append(energy[-1]+sample*sample)
for i in range(len(wing)):
    a,b = max(i-1900,0),min(i+1901,len(wing))
    wing[i] /= math.sqrt(0.00016+(energy[b]-energy[a])/(b-a))
n = 4800
for i in range(n):
    t = i*math.pi/(2*n)
    wing[i-n] = wing[i-n]*math.cos(t)+wing[i]*math.sin(t)
write('wings',wing[n:],-6,True)
for i in range(1,4):
    write('step'+str(i),read('step%d.ogg'%i,'highpass=f=70,lowpass=f=2450,asetrate=37044'))
write('door',read('door.ogg','highpass=f=80,lowpass=f=3300'))
write('switch',read('switch1.ogg','atrim=end=0.15'))
write('swing',read('swing.wav','highpass=f=140,atrim=end=0.16'))
write('swing_fast',read('swing2.wav','highpass=f=140,atrim=end=0.12'))
tap = read('tap.ogg','highpass=f=480')
thud = read('thud.ogg')
write('clap',layer(read('smack.ogg','atrim=end=0.23,highpass=f=230,asetrate=53000'),tap,0.65,0.008))
write('slap',layer(tap[:],thud,0.6,0.004))
write('zap',layer(read('zap.ogg','atrim=start=0.111:end=0.32,highpass=f=520,afade=t=out:st=0.19:d=0.13'),tap,0.73))


package states;

import flixel.graphics.FlxGraphic;
import sys.FileSystem;
#if desktop
import sys.thread.Thread;
#end
import flixel.FlxG;
import flixel.FlxState;
import flixel.input.keyboard.FlxKey;
import flixel.addons.display.FlxGridOverlay;
import flixel.addons.transition.FlxTransitionSprite.GraphicTransTileDiamond;
import flixel.addons.transition.FlxTransitionableState;
import flixel.addons.transition.TransitionData;
import flixel.graphics.frames.FlxAtlasFrames;
import flixel.group.FlxGroup;
import flixel.input.gamepad.FlxGamepad;
import flixel.math.FlxPoint;
import flixel.math.FlxRect;
import flixel.system.FlxSound;
import flixel.system.ui.FlxSoundTray;
import flixel.text.FlxText;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;
import lime.app.Application;
import openfl.Assets;
import hxcodec.VideoHandler;
import states.TitleState;

using StringTools;


class Splash extends MusicBeatState
{
    override public function create()
    {
      var video:VideoHandler = new VideoHandler();
      video.canSkip=false;
		  video.finishCallback = function()
		{
      MusicBeatState.switchState(new TitleState());
    }
		video.playVideo(Paths.video('nightsight'));
    }
}
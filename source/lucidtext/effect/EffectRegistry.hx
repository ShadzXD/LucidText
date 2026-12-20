package lucidtext.effect;

import haxe.rtti.Meta;
import lucidtext.effect.builtin.Bigger;
import lucidtext.effect.builtin.Callback;
import lucidtext.effect.builtin.Color;
import lucidtext.effect.builtin.Fade;
import lucidtext.effect.builtin.Rainbow;
import lucidtext.effect.builtin.Shake;
import lucidtext.effect.builtin.Smaller;
import lucidtext.effect.builtin.Scrub;
import lucidtext.effect.builtin.Size;
import lucidtext.effect.builtin.Speed;
import lucidtext.effect.builtin.Slower;
import lucidtext.effect.builtin.Faster;
import lucidtext.effect.builtin.Wave;
import lucidtext.effect.builtin.Pause;
import lucidtext.effect.builtin.Page;

typedef EffectMaker = () -> Effect;

/**
 * Registry to hold all valid effects. New effects can be registered easily
**/
class EffectRegistry {
	private static var registry:Map<String, EffectMaker> = [
		"cb" => () -> return new Callback(),
		"color" => () -> return new Color(),
		"fade" => () -> return new Fade(),
		"rainbow" => () -> return new Rainbow(),
		"wave" => () -> return new Wave(),
		"shake" => () -> return new Shake(),
		"size" => () -> return new Size(),
		"bigger" => () -> return new Bigger(),
		"smaller" => () -> return new Smaller(),
		"scrub" => () -> return new Scrub(),
		"speed" => () -> return new Speed(),
		"slower" => () -> return new Slower(),
		"faster" => () -> return new Faster(),
		"pause" => () -> return new Pause(),
		"page" => () -> return new Page(),
	];

	private static var defaults:Map<String, Dynamic> = [];

	/**
	 * Prints all currently registered effects to console based on the available annotations
	**/
	public static function dumpToConsole() {
		var sortedKeys:Array<String> = [];
		for (key => value in registry) {
			sortedKeys.push(key);
		}
		sortedKeys.sort((a, b) -> {
			if (a < b) {
				return -1;
			  }
			  else if (a > b) {
				return 1;
			  } else {
				return 0;
			  }
		});
		for (key in sortedKeys) {
			var value = registry.get(key);

			trace('${["┌ ", [for (i in 0...key.length) '─'].join(""), " ┐"].join("")}');
			trace('│ ${key} │');
			trace('${["└ ", [for (i in 0...key.length) '─'].join(""), " ┘"].join("")}');

			var concrete = value();
			var clazz = Type.getClass(concrete);
			var meta = Meta.getFields(clazz);
			var clazzMeta = Meta.getType(clazz);
			var clazzFields = Reflect.fields(clazzMeta);
			var clazzFieldCount = clazzFields.length;
			var props = concrete.getUserProperties();
			var propCount = Lambda.count(props);
			var num = 0;

			for (f in clazzFields) {
				num++;
				trace('  ${num == clazzFieldCount && propCount == 0 ? "└" : "├"} ${f}: ${Reflect.field(clazzMeta, f)}');
			}

			if (propCount > 0) {
				var i = 0;
				trace('  └ parameters');
				for (key => _ in props) {
					i++;
					trace('     ${i == propCount ? "└" : "├"} ${key}');
					var fieldMeta = Reflect.field(meta, key);
					if (fieldMeta != null) {
						var fieldMetas = Reflect.fields(fieldMeta);
						var fieldMetaCount = fieldMetas.length;
						var k = 0;
						for (f in fieldMetas) {
							k++;
							trace('     ${i == propCount ? " " : "│"}  ${k == fieldMetaCount ? "└" : "├"} ${f}: ${Reflect.field(fieldMeta, f)}');
						}
					}
				}
			}

			trace('');
		}
	}

	public static function register(name:String, makerFunc:EffectMaker) {
		if (registry.exists(name)) {
			throw 'effect already exists with name \'${name}\'';
		}
		registry.set(name, makerFunc);
	}

	public static function registerDefault(name, allOpts:Dynamic) {
		if (!registry.exists(name)) {
			throw 'cannot set defaults: no registered effect with name \'${name}\'';
		}
		defaults.set(name, allOpts);
	}

	public static function get(name:String):() -> Effect {
		if (registry.exists(name)) {
			return registry.get(name);
		} else {
			return null;
		}
	}

	public static function getDefaults(name:String):Dynamic {
		return defaults.get(name);
	}
}

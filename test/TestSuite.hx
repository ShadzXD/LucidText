import massive.munit.TestSuite;

import lucidtext.parse.OptionsTest;
import lucidtext.parse.ParserTest;
import lucidtext.parse.TextParserTest;
import lucidtext.effect.EffectRegistryTest;

/**
 * Auto generated Test Suite for MassiveUnit.
 * Refer to munit command line tool for more information (haxelib run munit)
 */
class TestSuite extends massive.munit.TestSuite
{
	public function new()
	{
		super();

		add(ParserTest);
		add(TextParserTest);
		add(OptionsTest);
		add(EffectRegistryTest);
	}
}

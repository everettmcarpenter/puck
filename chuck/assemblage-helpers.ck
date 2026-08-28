[
	"position",
	"randomPosition",
	"size",
	"randomSize",
	"pitch",
	"randomPitch",
	"spacer",
] @=> string parameters[];

fun void parameter( Assemblage grains[], string parameter, float value )
{
	if( parameter == "position" )
	{
		for( int i; i < grains.size(); i++ )
		{
			grains[i].position( value );
		}
	}
	else if( parameter == "randomPosition" )
	{
		for( int i; i < grains.size(); i++ )
		{
			grains[i].randomPosition( value );
		}
	}
	else if( parameter == "size" )
	{
		for( int i; i < grains.size(); i++ )
		{
			grains[i].size( value );
		}
	}
	else if( parameter == "randomSize" )
	{
		for( int i; i < grains.size(); i++ )
		{
			grains[i].randomSize( value );
		}
	}
	else if( parameter == "pitch" )
	{
		for( int i; i < grains.size(); i++ )
		{
			grains[i].pitch( value );
		}
	}
	else if( parameter == "randomPitch" )
	{
		for( int i; i < grains.size(); i++ )
		{
			grains[i].randomPitch( value );
		}
	}
	else if( parameter == "spacer" )
	{
		for( int i; i < grains.size(); i++ )
		{
			grains[i].spacer( value::ms );
		}
	}
}

fun void parameter( Assemblage grains[], string parameter, float value, dur time_to )
{
	if( parameter == "position" )
	{
		for( int i; i < grains.size(); i++ )
		{
			grains[i].position( value, time_to );
		}
	}
	else if( parameter == "randomPosition" )
	{
		for( int i; i < grains.size(); i++ )
		{
			grains[i].randomPosition( value );
		}
	}
	else if( parameter == "size" )
	{
		for( int i; i < grains.size(); i++ )
		{
			grains[i].size( value );
		}
	}
	else if( parameter == "randomSize" )
	{
		for( int i; i < grains.size(); i++ )
		{
			grains[i].randomSize( value );
		}
	}
	else if( parameter == "pitch" )
	{
		for( int i; i < grains.size(); i++ )
		{
			grains[i].pitch( value, time_to );
		}
	}
	else if( parameter == "randomPitch" )
	{
		for( int i; i < grains.size(); i++ )
		{
			grains[i].randomPitch( value );
		}
	}
	else if( parameter == "spacer" )
	{
		for( int i; i < grains.size(); i++ )
		{
			grains[i].spacer( value::ms );
		}
	}
}

fun void parameter( Assemblage grains[], string parameter, float value[], dur time_to[] )
{
	value.size() => int n_values;
	time_to.size() => int n_times;

	if( parameter == "position" )
	{
		for( int i; i < grains.size(); i++ )
		{
			grains[i].position( value[i % n_values], time_to[i % n_times] );
		}
	}
	else if( parameter == "randomPosition" )
	{
		for( int i; i < grains.size(); i++ )
		{
			grains[i].randomPosition( value[i % n_values] );
		}
	}
	else if( parameter == "size" )
	{
		for( int i; i < grains.size(); i++ )
		{
			grains[i].size( value[i % n_values] );
		}
	}
	else if( parameter == "randomSize" )
	{
		for( int i; i < grains.size(); i++ )
		{
			grains[i].randomSize( value[i % n_values] );
		}
	}
	else if( parameter == "pitch" )
	{
		for( int i; i < grains.size(); i++ )
		{
			grains[i].pitch( value[i % n_values], time_to[i % n_times] );
		}
	}
	else if( parameter == "randomPitch" )
	{
		for( int i; i < grains.size(); i++ )
		{
			grains[i].randomPitch( value[i % n_values] );
		}
	}
	else if( parameter == "spacer" )
	{
		for( int i; i < grains.size(); i++ )
		{
			grains[i].spacer( value[i % n_values]::ms );
		}
	}
}

fun void parameter( Assemblage grain, string parameter, float value )
{
	if( parameter == "position" )
	{
		grain.position( value );
	}
	else if( parameter == "randomPosition" )
	{
		grain.randomPosition( value );
	}
	else if( parameter == "size" )
	{
		grain.size( value );
	}
	else if( parameter == "randomSize" )
	{	
		grain.randomSize( value );
	}
	else if( parameter == "pitch" )
	{	
		grain.pitch( value );
	}
	else if( parameter == "randomPitch" )
	{
		grain.randomPitch( value );
	}
	else if( parameter == "spacer" )
	{
		grain.spacer( value::ms );
	}
}

fun void parameter( Assemblage grain, string parameter, float value, dur time_to )
{
	if( parameter == "position" )
	{
		grain.position( value, time_to );
	}
	else if( parameter == "randomPosition" )
	{		
		grain.randomPosition( value );
	}
	else if( parameter == "size" )
	{
		grain.size( value );
	}
	else if( parameter == "randomSize" )
	{
		grain.randomSize( value );
	}
	else if( parameter == "pitch" )
	{
		grain.pitch( value, time_to );
	}
	else if( parameter == "randomPitch" )
	{
		grain.randomPitch( value );
	}
	else if( parameter == "spacer" )
	{
		grain.spacer( value::ms );
	}
}

fun void parameter( Assemblage grain, string parameter, float value[], dur time_to[] )
{
	value.size() => int n_values;
	time_to.size() => int n_times;

	if( parameter == "position" )
	{
		grain.position( value, time_to );
	}
	else if( parameter == "randomPosition" )
	{
		grain.randomPosition( value );
	}
	else if( parameter == "size" )
	{
		grain.size( value );
	}
	else if( parameter == "randomSize" )
	{
		grain.randomSize( value );
	}
	else if( parameter == "pitch" )
	{
		grain.pitch( value, time_to );
	}
	else if( parameter == "randomPitch" )
	{
		grain.randomPitch( value );
	}
	else if( parameter == "spacer" )
	{
		dur times[n_values];
		for( int i; i < n_values; i++ ) value[i]::ms => times[i];
		grain.spacer( times );
	}
}


SoundFile sound( "../audio/Leeds-Bells.wav" );
SoundFile sound2( "../audio/voice_collage.wav" );
Assemblage grain( 8 ) => dac;

grain.size( 100.0 );
grain.position( 0.5 );
grain.openFile( sound );

10::second => now;

grain.openFile( sound2 );

10::second => now;

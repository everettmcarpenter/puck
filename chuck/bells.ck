@import "Rec.ck"

Assemblage grains( "../audio/dad.wav", 16 )[2] => Envelope volume( 4::second )[2] => NRev rev( 0.125 )[2] => dac;

Rec.auto();

grains[0].position( 0.1 );
grains[1].position( 0.1 );

1::second => now;

volume[0].keyOn();
volume[1].keyOn();

3::second => now;

// begin high
grains[0].pitch( 1.0 );
grains[1].pitch( 1.01 );

grains[0].size( [ 80.0, 130.0, 120.4, 90.4, 80.2 ] );
grains[1].size( [ 80.0, 120.0, 120.2, 90.1, 70.8 ] );

grains[0].position( 0.0, 250::ms );
grains[1].position( 0.0, 250::ms );

500::ms => now;

grains[0].position( 1.0, grains[0].duration() * 2.01 );
grains[1].position( 1.0, grains[1].duration() * 1.97 );

// move for a bit
3::second => now;

grains[0].pitch( [ 0.5, 0.6, 0.8, 1.0, 1.33 ], [ ( 0.5 / 0.5 ) * 1::minute, ( 0.6 / 0.5 ) * 1::minute, (0.8 / 0.5) * 1::minute, (1.0 / 0.5) * 1::minute, (1.33 / 0.5) * 1::minute ] );

grains[1].pitch( [ 0.5, 0.6, 0.8, 1.0, 1.33 ], [ ( 0.5 / 0.5 ) * 1::minute, ( 0.6 / 0.5 ) * 1::minute, (0.8 / 0.5) * 1::minute, (1.0 / 0.5) * 1::minute, (1.33 / 0.5) * 1::minute ] );

60::second => now;

grains[0].pitch( [ 1.0, 1.0001 ], [ 5::second, 5.5::second ] );

grains[1].pitch( [ 1.0, 1.0001 ], [ 5::second, 5.5::second ] );

grains[0].size( 40.0 );
grains[1].size( 30.95 );

10::second => now;

grains[0].spacer( 20::ms );
grains[1].spacer( 13::ms );

2::second => now;

grains[0].size( 10000 );
grains[1].size( 10000 );

2::second => now;

grains[0].size( 40.0 );
grains[1].size( 30.95 );

16::second => now;

grains[0].size( 10000 );
grains[1].size( 10000 );

16::second => now;

grains[0].size( 40.0 );
grains[1].size( 30.95 );

30::second => now;

grains[0].spacer( 0::samp );
grains[1].spacer( 0::samp );

grains[0].position( 0.9988, 50::ms );
grains[1].position( 0.9988, 50::ms );

50::ms => now;

grains[0].position( 0.01, grains[0].duration() * 2.01 );
grains[1].position( 0.001, grains[1].duration() * 1.97 );

30::second => now;

grains[0].pitch( [ 0.5, 1.75, 0.25, 1.0, 1.33 ], [ ( 0.5 / 0.5 ) * 0.5::minute, ( 0.6 / 0.5 ) * 0.5::minute, (0.8 / 0.5) * 0.5::minute, (1.0 / 0.5) * 0.5::minute, (1.33 / 0.5) * 0.5::minute ] );

grains[1].pitch( [ 2.5, 2.0, 0.75, 1.0, 1.33 ], [ ( 0.5 / 0.5 ) * 0.5::minute, ( 0.6 / 0.5 ) * 0.5::minute, (0.8 / 0.5) * 0.5::minute, (1.0 / 0.5) * 0.5::minute, (1.33 / 0.5) * 0.5::minute ] );

45::second => now;

grains[0].pitch( [ 2.0, 0.8 ], [ 120::ms, 80::ms ] );

grains[1].pitch( [ 3.0, 1.0 ], [ 100::ms, 80::ms ] );

100::ms => now;

grains[0].pitch( [ 1.0 ], [ 45::second ] );

grains[1].pitch( [ 1.0 ], [ 45::second ] );

45::second => now;

grains[0].position( 0.4687 );
grains[1].position( 0.4687 );

grains[0].position( 0.89, grains[0].duration() * 2.0 );
grains[1].position( 0.89, grains[1].duration() * 2.0 );

2::minute => now;

volume[0].keyOff();
volume[1].keyOff();

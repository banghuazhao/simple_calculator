# R8 keep rules for the release build.
#
# Play Console showed every Android release from 1.9.0 (38) and 1.9.1 (39)
# crashing at launch, before the first frame:
#
#   Unable to get provider androidx.startup.InitializationProvider
#   Caused by: Failed to create an instance of androidx.work.impl.WorkDatabase
#     at androidx.room.Room.getGeneratedImplementation
#
# google_mobile_ads pulls in androidx.work, which owns a Room database
# (WorkDatabase). Room never constructs it directly: it reflects on the
# generated "WorkDatabase_Impl" by name and calls its no-arg constructor.
# R8 full mode only sees that class through a -keep rule that keeps the class
# but not its constructor, so the constructor is stripped and the reflective
# newInstance() fails during app start. The debug build is not minified, so
# this only ever shows up in signed release builds.
#
# Same fix as magic-tower/android/app/proguard-rules.pro.
-keep class * extends androidx.room.RoomDatabase { <init>(); }

# Room's generated code refers to these; they are absent unless the paging
# artifact is on the classpath, which it is not here.
-dontwarn androidx.room.paging.**

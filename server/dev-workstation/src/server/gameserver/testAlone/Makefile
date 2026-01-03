#----------------------------------------------------------------------
#
# Filename    : Makefile
# Written By  : Reiot
# Description :
#
#----------------------------------------------------------------------

#----------------------------------------------------------------------
# Directories Setting
#----------------------------------------------------------------------
#VSHOME   = ../../../..
# STLDIR removed - using standard C++ headers
BINDIR   = $(VSHOME)/bin
LIBDIR   = $(VSHOME)/lib
LOGDIR   = $(VSHOME)/log
SRCDIR   = ../../..
COREDIR  = ../../../Core
SERVDIR  = ../..
DBDIR    = ../../database
SKILLDIR = ../skill
GSDIR    = ..
WARDIR	 = ../war
CPPUNITDIR = /usr/local/include/cppunit


#----------------------------------------------------------------------
# General Rules
#----------------------------------------------------------------------
.SUFFIXES    : .cpp .o

CC       = g++
DEFS     = -D__LINUX__ -D_REENTRANT -D__GAME_SERVER__
INCLUDES = -I.  -I$(COREDIR) -I$(SERVDIR) -I$(DBDIR) -I$(GSDIR) -I$(SKILLDIR) -I$(CPPUNITDIR) -I$(WARDIR)
CCFLAGS = -Wall -std=c++98 -c -g 
#CCFLAGS = -Wall -std=c++98 -c
LIBS	 = #-L$(LIBDIR) -lWar
SYSLIBS  = -lcppunit

.cpp.o :
	$(CC) $(CCFLAGS) $(DEFS) $(INCLUDES) $<

#----------------------------------------------------------------------
# Objects
#----------------------------------------------------------------------

OBJS = \
	main.o \
#	Scheduler.o \
#	Schedule.o \
#	VSDateTime.o \
#	StringStream.o \
#	ScheduleTest.o

SRCS = $(OBJS:.o=.cpp)

TARGET = testAlone


#----------------------------------------------------------------------
# actions
#----------------------------------------------------------------------
all : 
	$(MAKE) $(TARGET)

$(TARGET) : $(OBJS) #$(LIBDIR)/libWar.a
	$(CC) -o $@ $(OBJS) $(LIBS) $(SYSLIBS)

clean :
	rm -rf *.o

cleanall :
	rm -rf *.o $(TARGET)

depall :
	gccmakedep $(SRCS) $(INCLUDES)

dep :
	gccmakedep $(SRCS) $(INCLUDES)

# DO NOT DELETE
main.o: main.cpp ../../../Core/Types.h \
 ../../../Core/types/SystemTypes.h \
 iostream.h streambuf.h \
 stdexcept stl_exception.h \
 stl_iterator_base.h memory \
 stl_pair.h type_traits.h \
 stl_raw_storage_iter.h algorithm \
 stl_hash_fun.h ../../../Core/types/PlayerTypes.h \
 ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
 ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
 ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
 ../../../Core/types/GuildTypes.h ../../../Core/types/WarTypes.h \
 ../../../Core/Utility.h ../../../Core/Exception.h \
 ../../../Core/StringStream.h \
 ScheduleTest.h /usr/local/include/cppunit/extensions/HelperMacros.h \
 /usr/local/include/cppunit/Portability.h \
 /usr/local/include/cppunit/config-auto.h strstream \
 strstream.h strfile.h \
 /usr/local/include/cppunit/extensions/AutoRegisterSuite.h \
 /usr/local/include/cppunit/extensions/TestSuiteFactory.h \
 /usr/local/include/cppunit/extensions/TestFactory.h \
 /usr/local/include/cppunit/extensions/TestFactoryRegistry.h \
 /usr/local/include/cppunit/extensions/TestSuiteBuilder.h \
 /usr/local/include/cppunit/TestSuite.h \
 /usr/local/include/cppunit/Test.h
 /usr/local/include/cppunit/TestCaller.h \
 /usr/local/include/cppunit/Exception.h \
 /usr/local/include/cppunit/SourceLine.h \
 /usr/local/include/cppunit/TestCase.h \
 /usr/local/include/cppunit/TestAssert.h \
 /usr/local/include/cppunit/Asserter.h \
 /usr/local/include/cppunit/TestFixture.h \
 /usr/local/include/cppunit/extensions/TypeInfoHelper.h \
 /usr/local/include/cppunit/TextTestRunner.h \
 /usr/local/include/cppunit/ui/text/TestRunner.h TestDef.h
Scheduler.o: Scheduler.cpp Scheduler.h
 stdexcept stl_exception.h \
 memory stl_algobase.h \
 iostream.h streambuf.h \
 stl_raw_storage_iter.h algorithm \
 stl_bvector.h queue \
 stl_hash_map.h ../../../Core/Exception.h \
 ../../../Core/Types.h ../../../Core/types/SystemTypes.h \
 fstream.h ../../../Core/types/PlayerTypes.h \
 ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
 ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
 ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
 ../../../Core/types/GuildTypes.h ../../../Core/types/WarTypes.h \
 ../../../Core/Utility.h ../../../Core/StringStream.h \
 stl_list.h Work.h Schedule.h \
 VSDateTime.h ../../../Core/Assert.h
Schedule.o: Schedule.cpp ../../../Core/Exception.h \
 ../../../Core/Types.h ../../../Core/types/SystemTypes.h \
 stdexcept stl_exception.h \
 stl_iterator_base.h memory \
 stl_pair.h type_traits.h \
 stl_raw_storage_iter.h algorithm \
 stl_hash_fun.h ../../../Core/types/PlayerTypes.h \
 ../../../Core/types/ObjectTypes.h ../../../Core/types/CreatureTypes.h \
 ../../../Core/types/ItemTypes.h ../../../Core/types/ZoneTypes.h \
 ../../../Core/types/QuestTypes.h ../../../Core/types/ShopTypes.h \
 ../../../Core/types/GuildTypes.h ../../../Core/types/WarTypes.h \
 ../../../Core/Utility.h ../../../Core/StringStream.h \
 stl_list.h Work.h Schedule.h
VSDateTime.o: VSDateTime.cpp VSDateTime.h
ScheduleTest.o: ScheduleTest.cpp ScheduleTest.h \
 /usr/local/include/cppunit/extensions/HelperMacros.h \
 /usr/local/include/cppunit/Portability.h \
 /usr/local/include/cppunit/config-auto.h
 stdexcept stl_exception.h \
 stl_iterator_base.h memory \
 stl_pair.h type_traits.h \
 iostream.h streambuf.h \
 stl_raw_storage_iter.h algorithm \
 stl_hash_fun.h strstream \
 strstream.h strfile.h \
 /usr/local/include/cppunit/extensions/AutoRegisterSuite.h \
 /usr/local/include/cppunit/extensions/TestSuiteFactory.h \
 /usr/local/include/cppunit/extensions/TestFactory.h \
 /usr/local/include/cppunit/extensions/TestFactoryRegistry.h \
 /usr/local/include/cppunit/extensions/TestSuiteBuilder.h \
 /usr/local/include/cppunit/TestSuite.h \
 /usr/local/include/cppunit/Test.h
 /usr/local/include/cppunit/TestCaller.h \
 /usr/local/include/cppunit/Exception.h \
 /usr/local/include/cppunit/SourceLine.h \
 /usr/local/include/cppunit/TestCase.h \
 /usr/local/include/cppunit/TestAssert.h \
 /usr/local/include/cppunit/Asserter.h \
 /usr/local/include/cppunit/TestFixture.h \
 /usr/local/include/cppunit/extensions/TypeInfoHelper.h \
 /usr/local/include/cppunit/TextTestRunner.h \
 /usr/local/include/cppunit/ui/text/TestRunner.h ../../../Core/Types.h \
 ../../../Core/types/SystemTypes.h \
 ../../../Core/types/PlayerTypes.h ../../../Core/types/ObjectTypes.h \
 ../../../Core/types/CreatureTypes.h ../../../Core/types/ItemTypes.h \
 ../../../Core/types/ZoneTypes.h ../../../Core/types/QuestTypes.h \
 ../../../Core/types/ShopTypes.h ../../../Core/types/GuildTypes.h \
 ../../../Core/types/WarTypes.h ../../../Core/Utility.h \
 ../../../Core/Exception.h ../../../Core/StringStream.h \
 stl_list.h TestDef.h Work.h \
 Schedule.h VSDateTime.h Scheduler.h queue

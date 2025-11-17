
#  Simple Makefile for the COPS system; compiles, and chmods 
# the programs.
#
#	make all	    -- makes everything
#	make <program_name> -- make a given program

EXECUTABLE = addto clearfiles filewriters members tilde \
		k_server k_client add_R_users process_success_files  

C_SRC      = addto.c clearfiles.c filewriters.c members.c tilde.c 

CFLAGS     = -O $(C2)


#
# Where the programs are....
#
CHMOD=/bin/chmod
TEST=/usr/bin/test
MKDIR=/bin/mkdir
CP=/bin/cp
CC=/usr/bin/cc
RM=/bin/rm

# make default
default:	$(EXECUTABLE)

# make all
all:	$(EXECUTABLE)


# <program_name>
####################################################

addto: src/addto.c
	$(CC) $(CFLAGS) -o addto src/addto.c

clearfiles: src/clearfiles.c
	$(CC) $(CFLAGS) -o clearfiles src/clearfiles.c

filewriters: src/filewriters.c
	$(CC) $(CFLAGS) -o filewriters src/filewriters.c

members: src/members.c
	$(CC) $(CFLAGS) -o members src/members.c


tilde: src/tilde.c
	$(CC) $(CFLAGS) -o tilde src/tilde.c

####################################################


k_server: server.c 
	gcc -o k_server -g server.c

k_client: client.c
	gcc -o k_client -g client.c


add_R_users: add_R_users.c
	gcc -g -o add_R_users add_R_users.c


####################################################

process_success_files: process_success_files.c
	gcc -o process_success_files -g process_success_files.c

####################################################

clean:
	$(RM) -f $(EXECUTABLE) Success* 


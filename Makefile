#Standard

NAME = client
SVR = server

# Directories
LIBFT = ./Libft_Complete/libft.a
SRC = ./src/
OFILES = ./obj/

# Compiler and flags
CC = cc
CFLAGS = -Wall -Wextra -Werror
RM = rm -f

# Path for source and object files
SRCS_C = $(addprefix $(SRC), $(addsuffix .c, $(NAME)))
SRCS_S = $(addprefix $(SRC), $(addsuffix .c, $(SVR)))

OFILES_C = $(addprefix $(OFILES), $(addsuffix .o, $(NAME)))
OFILES_S = $(addprefix $(OFILES), $(addsuffix .o, $(SVR)))

# Build rules
start:	
	@make all

$(LIBFT):
	@make -C ./Libft_Complete/

all: $(NAME) $(SVR)

$(NAME): $(OFILES_C) $(LIBFT)
	@$(CC) $(CFLAGS) $(OFILES_C) $(LIBFT) -o $(NAME)

$(SVR): $(OFILES_S) $(LIBFT)
	@$(CC) $(CFLAGS) $(OFILES_S) $(LIBFT) -o $(SVR)

$(OFILES)%.o: $(SRC)%.c
	@mkdir -p $(OFILES)
	@$(CC) $(CFLAGS) -c $< -o $@

clean:
	@$(RM) -r $(OFILES)
	@make clean -C ./Libft_Complete/
fclean: clean
	@$(RM) $(NAME) $(SVR)
	@make fclean -C ./Libft_Complete/
re: fclean all

.PHONY: start all clean fclean re
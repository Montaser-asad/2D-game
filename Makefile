NAME = chess2.0

CC = cc

CFLAGS = -Wall -Wextra -Werror

SRC_DIR = src
LIBFT_DIR = $(SRC_DIR)/libft
MLX_DIR = $(SRC_DIR)/minilibx-linux

LIBFT = $(LIBFT_DIR)/libft.a
MLX = $(MLX_DIR)/libmlx.a

MLX_FLAGS = -L$(MLX_DIR) -lmlx -lXext -lX11 -lm

SRCS = chess2.0.c \
       $(SRC_DIR)/chess2.0_utils.c \
       $(SRC_DIR)/chess2.0_utils2.c \
       $(SRC_DIR)/chess2.0_utils3.c \
       $(SRC_DIR)/start_game.c \
       $(SRC_DIR)/check_map.c

OBJS = $(SRCS:.c=.o)

all: $(NAME)

$(LIBFT):
	@make -C $(LIBFT_DIR)

$(MLX):
	@make -C $(MLX_DIR)

$(NAME): $(LIBFT) $(MLX) $(OBJS)
	@$(CC) $(CFLAGS) $(OBJS) $(LIBFT) $(MLX_FLAGS) -o $(NAME)

%.o: %.c $(SRC_DIR)/chess2.0.h
	@$(CC) $(CFLAGS) -I$(SRC_DIR) -I$(MLX_DIR) -I$(LIBFT_DIR) -c $< -o $@

clean:
	@make -C $(LIBFT_DIR) clean
	@rm -f $(OBJS)

fclean: clean
	@make -C $(LIBFT_DIR) fclean
	@rm -f $(NAME)

re: fclean all

.PHONY: all clean fclean re

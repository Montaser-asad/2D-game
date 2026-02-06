/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   chess2.0.c                                         :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: montser <montser@student.42.fr>            +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2026/01/24 20:28:18 by montser           #+#    #+#             */
/*   Updated: 2026/02/06 22:11:55 by montser          ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "src/chess2.0.h"

int	parse(char *input[])
{
	int		fd;
	t_game	game;

	fd = open_file(input[1]);
	init_game_variables(&game);
	game.map = read_map(fd);
	close(fd);
	if (!game.map)
		exit_with_error(3, NULL);
	if (check_map(&game) != 0)
	{
		free_map(game.map);
		exit_with_error(3, NULL);
	}
	game.total_collectibles = game.collectibles;
	start_game(&game);
	return (0);
}

int	main(int argc, char **argv)
{
	if (argc != 2)
	{
		ft_printf("Error\nInvalid number of arguments\n");
		exit(1);
	}
	if (parse(argv) == 1)
		exit(1);
	return (0);
}

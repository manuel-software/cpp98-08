#include "easyfind.hpp"

typedef std::vector<int> intv;
typedef std::list<int> intl;

int	main( void )
{
	int		array[] = { 10, 20, 30, 40 };
  	intv	numbers(array, array + 4);
  	intl	empty;

	try {
		LOG(easyfind< intl >(empty, 2));
	}
	catch( std::exception &e ) { ERROR("not found"); }

	LOG(easyfind< intv >(numbers, 20));

  	try {
		LOG(easyfind< intv >(numbers, 2));
	}
	catch( std::exception &e ) { ERROR("not found"); }

  	return 0;
}

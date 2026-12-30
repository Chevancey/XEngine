#pragma once

#include <XEngine/Export.hpp>
#include <memory>

class Renderable;

struct XENGINE_API GraphicsComponent
{
	std::shared_ptr<Renderable> renderable;
};

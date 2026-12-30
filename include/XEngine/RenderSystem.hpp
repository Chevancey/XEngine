#pragma once

#include <XEngine/Export.hpp>
#include <entt/fwd.hpp> //< header spécial qui fait des déclarations anticipées des classes de la lib

class SDLppRenderer;

class XENGINE_API RenderSystem
{
	public:
		RenderSystem(SDLppRenderer& renderer, entt::registry& registry);

		void Update(float deltaTime);

	private:
		SDLppRenderer& m_renderer;
		entt::registry& m_registry;
};
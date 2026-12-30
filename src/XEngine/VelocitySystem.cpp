#include <XEngine/VelocitySystem.hpp>
#include <XEngine/RigidBodyComponent.hpp>
#include <XEngine/VelocityComponent.hpp>
#include <XEngine/Transform.hpp>
#include <entt/entt.hpp>

VelocitySystem::VelocitySystem(entt::registry& registry) :
m_registry(registry)
{
}

void VelocitySystem::Update(float deltaTime)
{
	auto view = m_registry.view<Transform, VelocityComponent>(entt::exclude<VelocityComponent>);
	for (entt::entity entity : view)
	{
		Transform& entityTransform = view.get<Transform>(entity);
		VelocityComponent& entityVelocity = view.get<VelocityComponent>(entity);

		entityTransform.Translate(entityVelocity.linearVel * deltaTime);
		entityTransform.Rotate(entityVelocity.angularVel * deltaTime);
	}
}

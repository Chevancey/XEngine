#pragma once

#include <XEngine/Export.hpp>
#include <XEngine/Matrix3.hpp>
#include <XEngine/Vector2.hpp>

struct cpSpace;
class cpCollisionHandler;
class SDLppRenderer;

class XENGINE_API ChipmunkSpace
{
	public:
		ChipmunkSpace();
		ChipmunkSpace(const ChipmunkSpace&) = delete;
		ChipmunkSpace(ChipmunkSpace&& space) noexcept;
		~ChipmunkSpace();

		void DebugDraw(SDLppRenderer& renderer, const Matrix3f& cameraInverseTransform);

		cpSpace* GetHandle() const;

		void SetDamping(float damping);
		void SetGravity(const Vector2f& gravity);

		void Step(float deltaTime);

		ChipmunkSpace& operator=(const ChipmunkSpace&) = delete;
		ChipmunkSpace& operator=(ChipmunkSpace&& space) noexcept;

	private:
		cpCollisionHandler* handler;
		cpSpace* m_handle;
};
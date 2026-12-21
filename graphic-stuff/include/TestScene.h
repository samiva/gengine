#ifndef __TESTSCENE_h__
#define __TESTSCENE_h__
#include "Base.h"
#include "Camera3D.h"
#include "Framebuffer.h"
#include "Material.h"
#include "Mesh.h"
#include "Scene.h"
#include "ShaderProgram.h"
#include "VertexArray.h"
#include "pch.h"
#include <Texture.h>

class TestScene : public Scene
{
public:
    virtual bool init() override;
    virtual void onEvent(Event &e) override;
    virtual void update(float dt) override;
    virtual void onEnd() override;

private:
    ScopedPtr<VertexArray> m_vaScreenQuad;
    ScopedPtr<Mesh> m_meshCube;
    ScopedPtr<Material> m_material;
    SharedPtr<Framebuffer> m_fbo;
    SharedPtr<Camera3D> m_camera;

    SharedPtr<Texture> m_platformTexture;

    float m_rotY = 0.0f;
};
#endif // __TESTSCENE_h__

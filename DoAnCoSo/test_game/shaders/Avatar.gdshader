shader_type canvas_item;

void fragment() {
    vec2 uv = UV - vec2(0.5); // chuyển tâm về giữa
    float radius = 0.5;

    if (length(uv) > radius) {
        discard; // loại bỏ pixel ngoài vòng tròn
    }

    COLOR = texture(TEXTURE, UV);
}

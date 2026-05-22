/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
draw_self();
draw_set_halign(1);
draw_set_valign(1);
draw_set_font(fnt_botao);
var _x = x + sprite_width/2;
var _y = bbox_top - 20;
draw_set_colour(c_black);
draw_text_ext(_x+2, _y+2, texto, 20, sprite_width);
draw_set_colour(c_white);
draw_text_ext(_x, _y, texto, 20, sprite_width);
draw_set_font(-1);
draw_set_halign(-1);
draw_set_valign(-1);

var _cor = sobre == false ? c_white : c_fuchsia;

draw_sprite_stretched_ext(spr_jogo, 0, x - 8, y - 8, sprite_width + 16, sprite_height + 16, _cor, 1);

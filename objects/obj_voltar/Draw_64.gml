/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor



var _w = display_get_gui_width();
var _h = display_get_gui_height();
var _mouse_click = mouse_check_button_released(mb_left);
var _mouse_x = device_mouse_x_to_gui(0);
var _mouse_y = device_mouse_y_to_gui(0);

draw_set_font(fnt_botao2);
var _txt = exibindo ? "Ocultar" : "Voltar" 

var _l = string_width(_txt);
var _a = string_height(_txt);
var _mouse_sobre = point_in_rectangle(_mouse_x, _mouse_y, _w - _l * 2, 0, _w, _a * 2);



if (_mouse_sobre)
{
    alpha = lerp(alpha, 1, .1);
    if (_mouse_click)
    {
        exibindo = !exibindo;
    }
}
else
{
    alpha = lerp(alpha, .2, .1);
}

draw_set_alpha(alpha);
draw_set_colour(c_white);
draw_rectangle(_w - _l * 2, 0, _w, _a * 2, false);
draw_set_alpha(1);



draw_set_colour(c_white);

if (dimensao >= 0.02)
{


var _alt = _h * 0.08 * dimensao;



draw_rectangle(0, 0, _w, _alt, false);
draw_set_colour(c_black);
if (dimensao >= 0.5)
{
    var _larg = _w * 0.2;
    var _tam  = _alt * 0.8;
    
    var _x1 = (_w/2) - _larg/2;
    var _y1 = (_alt/2) - _tam/2;
    var _x2 = _x1 + _larg;
    var _y2 = _y1 + _tam;
    

    
    _mouse_sobre = point_in_rectangle(_mouse_x, _mouse_y, _x1, _y1, _x2, _y2);
    
    
    var _marg_y = 0;
     
    var _cor = c_gray;
    
    if (_mouse_sobre) 
    {
        _cor = c_yellow;
        _marg_y = 3 * sin(10 * get_timer()/1000000);
        
        if (_mouse_click)
        {
            volta_jogo();
        }
        
    }
    
    draw_set_colour(_cor);
    draw_rectangle(_x1, _y1, _x2, _y2, false);
    draw_set_colour(c_black);
    
    draw_set_halign(1);
    draw_set_valign(1);
    draw_text(_w/2, _alt / 2 + _marg_y, "VOLTAR");
    draw_set_halign(-1);
    draw_set_valign(-1);
}



draw_line_width(0, _alt, _w, _alt, 4);
draw_set_colour(-1);
}

draw_set_alpha(alpha);
draw_set_colour(c_black);
draw_set_halign(1);
draw_set_valign(1);
draw_text(_w - _l, _a, _txt);
draw_set_font(fnt_botao);
draw_set_halign(-1);
draw_set_valign(-1);
draw_set_alpha(1);
draw_set_alpha(1);
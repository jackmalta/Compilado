/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
var _mouse_sobre = position_meeting(mouse_x, mouse_y, id);
var _mouse_click = mouse_check_button_pressed(mb_left);

if (_mouse_sobre)
{
    
    y = ystart + sin(5 * get_timer()/1000000) * 15;
    
    if (_mouse_click)
    {
        troca_jogo();
    }
}
else
{
    y = lerp(y, ystart, .1);
}

sobre = _mouse_sobre;
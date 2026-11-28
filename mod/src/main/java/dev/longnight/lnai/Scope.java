package dev.longnight.lnai;

import net.minecraft.server.level.ServerPlayer;
import net.minecraftforge.event.TickEvent;

/**
 * 望遠鏡：玩家正在用望遠鏡看（右鍵按住）時加上 tag ln_scope，放開就拿掉。
 * 資料包用它判斷「用望遠鏡對準某個東西」（第二章標記能量源）。
 */
final class Scope {
    private Scope() {}

    static final String TAG = "ln_scope";

    static void onTick(TickEvent.PlayerTickEvent e) {
        if (e.phase != TickEvent.Phase.END || !(e.player instanceof ServerPlayer p)) return;
        boolean on = p.isScoping();
        boolean has = p.getTags().contains(TAG);
        if (on && !has) p.addTag(TAG);
        else if (!on && has) p.removeTag(TAG);
    }
}

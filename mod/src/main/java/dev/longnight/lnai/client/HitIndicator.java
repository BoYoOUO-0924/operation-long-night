package dev.longnight.lnai.client;

import com.mojang.math.Axis;
import java.util.ArrayList;
import java.util.List;
import net.minecraft.client.Minecraft;
import net.minecraft.client.gui.GuiGraphics;
import net.minecraft.util.Mth;

/**
 * 受擊方向：準星外圈的紅色弧形，指向開槍的人。
 * <ul>
 *   <li>記住攻擊者的位置（不是當下的角度），所以轉身時弧形會跟著轉到正確方向</li>
 *   <li>顯示 1.5 秒，最後 0.6 秒淡出；同方向（±25°）連續中彈只刷新、不疊加</li>
 * </ul>
 */
public final class HitIndicator {
    private HitIndicator() {}

    private static final int LIFE = 30, FADE = 12;
    private static final float RADIUS = 46, THICK = 4, ARC = 44;   // 半徑、粗細（GUI 像素）、弧長（度）

    private record Mark(double x, double z, long at) {}

    private static final List<Mark> MARKS = new ArrayList<>();

    public static void add(double x, double z) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.player == null || mc.level == null) return;
        long now = mc.level.getGameTime();
        float yaw = angleTo(mc, x, z);
        MARKS.removeIf(m -> Math.abs(Mth.wrapDegrees(angleTo(mc, m.x, m.z) - yaw)) < 25);
        MARKS.add(new Mark(x, z, now));
    }

    /** 攻擊者相對於玩家面向的角度：0 = 正前方，正值 = 右手邊（順時針） */
    private static float angleTo(Minecraft mc, double x, double z) {
        double dx = x - mc.player.getX(), dz = z - mc.player.getZ();
        float src = (float) Math.toDegrees(Math.atan2(dz, dx)) - 90f;
        return Mth.wrapDegrees(src - mc.player.getYRot());
    }

    static void draw(GuiGraphics g, int w, int h, float pt) {
        Minecraft mc = Minecraft.getInstance();
        if (MARKS.isEmpty() || mc.player == null || mc.level == null) return;
        float now = mc.level.getGameTime() + pt;
        MARKS.removeIf(m -> now - m.at > LIFE);
        var pose = g.pose();
        for (Mark m : MARKS) {
            float age = now - m.at;
            float a = age < LIFE - FADE ? 1f : Math.max(0, (LIFE - age) / FADE);
            float rel = angleTo(mc, m.x, m.z);
            pose.pushPose();
            pose.translate(w / 2f, h / 2f, 0);
            pose.mulPose(Axis.ZP.rotationDegrees(rel));
            // 弧形 = 一串小段，中間最亮、兩端漸淡
            int n = 11;
            float seg = (float) (2 * Math.PI * RADIUS * (ARC / 360f) / n) + 1;
            for (int i = 0; i < n; i++) {
                float t = (i - (n - 1) / 2f) / ((n - 1) / 2f);       // -1 ~ 1
                float edge = 1 - t * t * 0.75f;
                int alpha = (int) (Mth.clamp(a * edge, 0, 1) * 220);
                pose.pushPose();
                pose.mulPose(Axis.ZP.rotationDegrees(t * ARC / 2));
                int col = (alpha << 24) | 0xE0302A;
                g.fill((int) (-seg / 2), (int) (-RADIUS - THICK), (int) Math.ceil(seg / 2), (int) -RADIUS, col);
                pose.popPose();
            }
            // 中央一個小三角箭頭，往外指
            int alpha = (int) (Mth.clamp(a, 0, 1) * 230);
            int col = (alpha << 24) | 0xFF4A40;
            for (int k = 0; k < 4; k++)
                g.fill(-4 + k, (int) (-RADIUS - THICK - 2 - k), 4 - k, (int) (-RADIUS - THICK - 1 - k), col);
            pose.popPose();
        }
    }
}

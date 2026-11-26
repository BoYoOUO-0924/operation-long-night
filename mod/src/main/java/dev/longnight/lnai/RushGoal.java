package dev.longnight.lnai;

import java.util.EnumSet;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.world.entity.PathfinderMob;
import net.minecraft.world.entity.ai.goal.Goal;
import net.minecraft.world.phys.Vec3;

/**
 * 突進：ForgeData.ln_rush 1b 的 NPC 不管有沒有在交戰，都直奔 ln_wp（例如去拆 C4 的拆彈兵）。
 * 優先度比交戰的移動高，所以邊被打邊往前衝；到了 ln_wpr 範圍內就停下來讓其他行為接手。
 */
class RushGoal extends Goal {
    private final PathfinderMob mob;
    private int repath;

    RushGoal(PathfinderMob mob) {
        this.mob = mob;
        setFlags(EnumSet.of(Flag.MOVE));
    }

    private Vec3 point() {
        CompoundTag d = Orders.data(mob);
        if (!d.getBoolean("ln_rush") || !d.contains("ln_wp")) return null;
        int[] a = d.getIntArray("ln_wp");
        return a.length < 3 ? null : new Vec3(a[0] + 0.5, a[1], a[2] + 0.5);
    }

    private boolean wants() {
        Vec3 p = point();
        if (p == null) return false;
        double r = Orders.data(mob).contains("ln_wpr") ? Orders.data(mob).getInt("ln_wpr") : 1;
        return mob.position().distanceToSqr(p) > r * r;
    }

    @Override
    public boolean canUse() {
        return wants();
    }

    @Override
    public boolean canContinueToUse() {
        return wants();
    }

    @Override
    public void start() {
        repath = 0;
    }

    @Override
    public void tick() {
        if (--repath > 0) return;
        repath = 10;
        Vec3 p = point();
        if (p != null) mob.getNavigation().moveTo(p.x, p.y, p.z, Orders.speed(mob) * 1.2);
    }

    @Override
    public void stop() {
        mob.getNavigation().stop();
    }
}

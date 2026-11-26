package dev.longnight.lnai;

import java.util.function.Supplier;
import net.minecraft.network.FriendlyByteBuf;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.level.ServerPlayer;
import net.minecraftforge.api.distmarker.Dist;
import net.minecraftforge.fml.DistExecutor;
import net.minecraftforge.network.NetworkDirection;
import net.minecraftforge.network.NetworkEvent;
import net.minecraftforge.network.NetworkRegistry;
import net.minecraftforge.network.PacketDistributor;
import net.minecraftforge.network.simple.SimpleChannel;

/** 玩家端與伺服器之間的訊息。 */
public final class Net {
    private Net() {}

    private static final String VER = "1";
    public static final SimpleChannel CH = NetworkRegistry.newSimpleChannel(
            new ResourceLocation(LnAi.MODID, "main"), () -> VER, VER::equals, VER::equals);

    // ---- 玩家 → 伺服器 ----
    /** kind: 0 = 自動選醫療、1 = 指定醫療（arg = Med 序號）、2 = 裝備投擲物（arg = Grenade 序號）、3 = 快速近戰。prevSlot = 按鍵前手上的欄位。 */
    public record Action(int kind, int arg, int prevSlot) {
        public static final int MED_AUTO = 0, MED_PICK = 1, GRENADE = 2, MELEE = 3;

        void write(FriendlyByteBuf b) { b.writeByte(kind); b.writeByte(arg); b.writeByte(prevSlot); }

        static Action read(FriendlyByteBuf b) { return new Action(b.readByte(), b.readByte(), b.readByte()); }

        void handle(Supplier<NetworkEvent.Context> ctx) {
            ServerPlayer p = ctx.get().getSender();
            if (p != null) Loadout.handle(p, this);
            ctx.get().setPacketHandled(true);
        }
    }

    // ---- 伺服器 → 玩家 ----
    /** 治療進度。med = -1 表示結束；restore = 結束後要切回的欄位（-1 不切）。 */
    public record HealSync(int med, int total, int restore) {
        void write(FriendlyByteBuf b) { b.writeByte(med); b.writeShort(total); b.writeByte(restore); }

        static HealSync read(FriendlyByteBuf b) { return new HealSync(b.readByte(), b.readShort(), b.readByte()); }

        void handle(Supplier<NetworkEvent.Context> ctx) {
            ctx.get().enqueueWork(() -> DistExecutor.unsafeRunWhenOn(Dist.CLIENT, () -> () -> dev.longnight.lnai.client.ClientState.onHeal(this)));
            ctx.get().setPacketHandled(true);
        }
    }

    /** 擊殺通報。mine = 是收到的玩家自己打倒的。 */
    public record Kill(String killer, String role, boolean ally, boolean mine) {
        void write(FriendlyByteBuf b) { b.writeUtf(killer); b.writeUtf(role); b.writeBoolean(ally); b.writeBoolean(mine); }

        static Kill read(FriendlyByteBuf b) { return new Kill(b.readUtf(), b.readUtf(), b.readBoolean(), b.readBoolean()); }

        void handle(Supplier<NetworkEvent.Context> ctx) {
            ctx.get().enqueueWork(() -> DistExecutor.unsafeRunWhenOn(Dist.CLIENT, () -> () -> dev.longnight.lnai.client.ClientState.onKill(this)));
            ctx.get().setPacketHandled(true);
        }
    }

    /** 目前目標文字與導航點。text 空字串 = 清除；hasWp = 是否有導航點。 */
    public record Objective(String text, boolean hasWp, double x, double y, double z) {
        void write(FriendlyByteBuf b) { b.writeUtf(text); b.writeBoolean(hasWp); b.writeDouble(x); b.writeDouble(y); b.writeDouble(z); }

        static Objective read(FriendlyByteBuf b) { return new Objective(b.readUtf(), b.readBoolean(), b.readDouble(), b.readDouble(), b.readDouble()); }

        void handle(Supplier<NetworkEvent.Context> ctx) {
            ctx.get().enqueueWork(() -> DistExecutor.unsafeRunWhenOn(Dist.CLIENT, () -> () -> dev.longnight.lnai.client.ClientState.onObjective(this)));
            ctx.get().setPacketHandled(true);
        }
    }

    /** 過場動畫：json = 整個過場檔（不含伺服器指令）；空字串 = 中止。 */
    public record Cutscene(String json) {
        static final int MAX = 1 << 20;

        void write(FriendlyByteBuf b) { b.writeUtf(json, MAX); }

        static Cutscene read(FriendlyByteBuf b) { return new Cutscene(b.readUtf(MAX)); }

        void handle(Supplier<NetworkEvent.Context> ctx) {
            DistExecutor.unsafeRunWhenOn(Dist.CLIENT, () -> () -> dev.longnight.lnai.client.CutscenePlayer.start(json));
            ctx.get().setPacketHandled(true);
        }
    }

    /** 角色動作：entity = NPC 或玩家的實體編號；anim = lnai: 底下的動作名稱，空字串 = 停止。 */
    public record Anim(int entity, String anim) {
        void write(FriendlyByteBuf b) { b.writeVarInt(entity); b.writeUtf(anim); }

        static Anim read(FriendlyByteBuf b) { return new Anim(b.readVarInt(), b.readUtf()); }

        void handle(Supplier<NetworkEvent.Context> ctx) {
            DistExecutor.unsafeRunWhenOn(Dist.CLIENT, () -> () -> dev.longnight.lnai.client.NpcAnim.play(entity, anim));
            ctx.get().setPacketHandled(true);
        }
    }

    /** 遊玩中的對白字幕：who = 說話的人（可空）、color = 名字顏色 RGB、dur = 顯示幾 tick。 */
    public record Say(String who, int color, String text, int dur) {
        void write(FriendlyByteBuf b) { b.writeUtf(who); b.writeInt(color); b.writeUtf(text); b.writeVarInt(dur); }

        static Say read(FriendlyByteBuf b) { return new Say(b.readUtf(), b.readInt(), b.readUtf(), b.readVarInt()); }

        void handle(Supplier<NetworkEvent.Context> ctx) {
            DistExecutor.unsafeRunWhenOn(Dist.CLIENT, () -> () -> dev.longnight.lnai.client.DialogSubs.add(who, color, text, dur));
            ctx.get().setPacketHandled(true);
        }
    }

    /** 一位真人隊友的狀態。idx = P1～P4 編號（0 起算）；armor = 頭盔＋防彈衣平均耐久，-1 = 沒穿。 */
    public record Mate(int entity, String name, int idx, float hp, float max, float armor, int meds, boolean dead,
                       double x, double y, double z,
                       boolean downed, float bleed, int bleedSec, float revive, String helper) {
        void write(FriendlyByteBuf b) {
            b.writeVarInt(entity); b.writeUtf(name); b.writeVarInt(idx); b.writeFloat(hp); b.writeFloat(max);
            b.writeFloat(armor); b.writeVarInt(meds); b.writeBoolean(dead); b.writeDouble(x); b.writeDouble(y); b.writeDouble(z);
            b.writeBoolean(downed); b.writeFloat(bleed); b.writeVarInt(bleedSec); b.writeFloat(revive); b.writeUtf(helper);
        }

        static Mate read(FriendlyByteBuf b) {
            return new Mate(b.readVarInt(), b.readUtf(), b.readVarInt(), b.readFloat(), b.readFloat(), b.readFloat(),
                    b.readVarInt(), b.readBoolean(), b.readDouble(), b.readDouble(), b.readDouble(),
                    b.readBoolean(), b.readFloat(), b.readVarInt(), b.readFloat(), b.readUtf());
        }
    }

    /** 自己倒地／站起來（客戶端用來強制趴下、切手槍提示） */
    public record DownedSync(boolean down) {
        void write(FriendlyByteBuf b) { b.writeBoolean(down); }

        static DownedSync read(FriendlyByteBuf b) { return new DownedSync(b.readBoolean()); }

        void handle(Supplier<NetworkEvent.Context> ctx) {
            DistExecutor.unsafeRunWhenOn(Dist.CLIENT, () -> () -> dev.longnight.lnai.client.Revive.onDowned(down));
            ctx.get().setPacketHandled(true);
        }
    }

    /** 玩家 → 伺服器：按住／放開救援鍵。target = 倒地隊友的實體編號 */
    public record Revive(int target, boolean hold) {
        void write(FriendlyByteBuf b) { b.writeVarInt(target); b.writeBoolean(hold); }

        static Revive read(FriendlyByteBuf b) { return new Revive(b.readVarInt(), b.readBoolean()); }

        void handle(Supplier<NetworkEvent.Context> ctx) {
            ServerPlayer p = ctx.get().getSender();
            if (p != null) Downed.onRevive(p, target, hold);
            ctx.get().setPacketHandled(true);
        }
    }

    /** 所有真人玩家的狀態（含自己），每 10 tick 一次。 */
    public record Team(java.util.List<Mate> mates) {
        void write(FriendlyByteBuf b) { b.writeCollection(mates, (bb, m) -> m.write(bb)); }

        static Team read(FriendlyByteBuf b) { return new Team(b.readList(Mate::read)); }

        void handle(Supplier<NetworkEvent.Context> ctx) {
            DistExecutor.unsafeRunWhenOn(Dist.CLIENT, () -> () -> dev.longnight.lnai.client.ClientState.onTeam(mates));
            ctx.get().setPacketHandled(true);
        }
    }

    /** 關卡配樂：cue = 曲目名稱（空字串 = 停止）；fade = 淡入淡出幾 tick */
    public record Music(String cue, int fade) {
        void write(FriendlyByteBuf b) { b.writeUtf(cue); b.writeVarInt(fade); }

        static Music read(FriendlyByteBuf b) { return new Music(b.readUtf(), b.readVarInt()); }

        void handle(Supplier<NetworkEvent.Context> ctx) {
            DistExecutor.unsafeRunWhenOn(Dist.CLIENT, () -> () -> dev.longnight.lnai.client.MusicPlayer.play(cue, fade));
            ctx.get().setPacketHandled(true);
        }
    }

    /** 伺服器 → 玩家：打開改槍介面（玩家點了改槍台） */
    public record RefitOpen() {
        void write(FriendlyByteBuf b) {}

        static RefitOpen read(FriendlyByteBuf b) { return new RefitOpen(); }

        void handle(Supplier<NetworkEvent.Context> ctx) {
            DistExecutor.unsafeRunWhenOn(Dist.CLIENT, () -> dev.longnight.lnai.client.RefitClient::open);
            ctx.get().setPacketHandled(true);
        }
    }

    /** 玩家 → 伺服器：改槍介面目前選的配件種類（空字串 = 介面關掉了） */
    public record RefitMsg(String type) {
        void write(FriendlyByteBuf b) { b.writeUtf(type); }

        static RefitMsg read(FriendlyByteBuf b) { return new RefitMsg(b.readUtf(32)); }

        void handle(Supplier<NetworkEvent.Context> ctx) {
            ServerPlayer p = ctx.get().getSender();
            if (p != null) Refit.onClient(p, type.isEmpty() ? null : type);
            ctx.get().setPacketHandled(true);
        }
    }

    /** 伺服器 → 玩家：被打中了，攻擊來自 (x, z)（畫準星外圈的受擊方向弧形） */
    public record HitDir(double x, double z) {
        void write(FriendlyByteBuf b) { b.writeDouble(x); b.writeDouble(z); }

        static HitDir read(FriendlyByteBuf b) { return new HitDir(b.readDouble(), b.readDouble()); }

        void handle(Supplier<NetworkEvent.Context> ctx) {
            DistExecutor.unsafeRunWhenOn(Dist.CLIENT, () -> () -> dev.longnight.lnai.client.HitIndicator.add(x, z));
            ctx.get().setPacketHandled(true);
        }
    }

    static void register() {
        int id = 0;
        CH.messageBuilder(Action.class, id++, NetworkDirection.PLAY_TO_SERVER)
                .encoder(Action::write).decoder(Action::read).consumerMainThread((m, c) -> m.handle(c)).add();
        CH.messageBuilder(HealSync.class, id++, NetworkDirection.PLAY_TO_CLIENT)
                .encoder(HealSync::write).decoder(HealSync::read).consumerMainThread((m, c) -> m.handle(c)).add();
        CH.messageBuilder(Kill.class, id++, NetworkDirection.PLAY_TO_CLIENT)
                .encoder(Kill::write).decoder(Kill::read).consumerMainThread((m, c) -> m.handle(c)).add();
        CH.messageBuilder(Objective.class, id++, NetworkDirection.PLAY_TO_CLIENT)
                .encoder(Objective::write).decoder(Objective::read).consumerMainThread((m, c) -> m.handle(c)).add();
        CH.messageBuilder(Cutscene.class, id++, NetworkDirection.PLAY_TO_CLIENT)
                .encoder(Cutscene::write).decoder(Cutscene::read).consumerMainThread((m, c) -> m.handle(c)).add();
        CH.messageBuilder(Anim.class, id++, NetworkDirection.PLAY_TO_CLIENT)
                .encoder(Anim::write).decoder(Anim::read).consumerMainThread((m, c) -> m.handle(c)).add();
        CH.messageBuilder(Say.class, id++, NetworkDirection.PLAY_TO_CLIENT)
                .encoder(Say::write).decoder(Say::read).consumerMainThread((m, c) -> m.handle(c)).add();
        CH.messageBuilder(Team.class, id++, NetworkDirection.PLAY_TO_CLIENT)
                .encoder(Team::write).decoder(Team::read).consumerMainThread((m, c) -> m.handle(c)).add();
        CH.messageBuilder(Music.class, id++, NetworkDirection.PLAY_TO_CLIENT)
                .encoder(Music::write).decoder(Music::read).consumerMainThread((m, c) -> m.handle(c)).add();
        CH.messageBuilder(DownedSync.class, id++, NetworkDirection.PLAY_TO_CLIENT)
                .encoder(DownedSync::write).decoder(DownedSync::read).consumerMainThread((m, c) -> m.handle(c)).add();
        CH.messageBuilder(Revive.class, id++, NetworkDirection.PLAY_TO_SERVER)
                .encoder(Revive::write).decoder(Revive::read).consumerMainThread((m, c) -> m.handle(c)).add();
        CH.messageBuilder(RefitOpen.class, id++, NetworkDirection.PLAY_TO_CLIENT)
                .encoder(RefitOpen::write).decoder(RefitOpen::read).consumerMainThread((m, c) -> m.handle(c)).add();
        CH.messageBuilder(RefitMsg.class, id++, NetworkDirection.PLAY_TO_SERVER)
                .encoder(RefitMsg::write).decoder(RefitMsg::read).consumerMainThread((m, c) -> m.handle(c)).add();
        CH.messageBuilder(HitDir.class, id++, NetworkDirection.PLAY_TO_CLIENT)
                .encoder(HitDir::write).decoder(HitDir::read).consumerMainThread((m, c) -> m.handle(c)).add();
    }

    /** 送給看得到這個實體的所有玩家（含實體自己，如果它是玩家） */
    public static void around(net.minecraft.world.entity.Entity e, Object msg) { CH.send(PacketDistributor.TRACKING_ENTITY_AND_SELF.with(() -> e), msg); }

    public static void to(ServerPlayer p, Object msg) { CH.send(PacketDistributor.PLAYER.with(() -> p), msg); }
}

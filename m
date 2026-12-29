Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798503724;
	b=uuv5GBUSZVR+yVLmEj3BZ5i32BAvUaENy0q6y8Lv/7rJl3CM606kAUai1bTeHLh6i0Vs
	 Hkpp0sRBJbew8MPuOR/M4MpNpPlUhD437Hy9l57gRsNoD+ovxYfSPicRtOCIGO9KLKypt
	 XHu9wN6OPLv/RabIDCcZuKDzTKK+i8DgQIA4oykU7TowrikItJlqywCk30s1tcg+GHu0+
	 GOcaHP8R4UZBE4jNMskxpvCBSgnsoufMNgLRgfzsEHo7o1O8XEhT1AHD9crPlMvCsCx7w
	 ayZtNqk3WbgWW4KTcpIjvVmo+BhDQQkGq0ZgM15I1T+Wa8rRy4g8GxA15skHHJ9IeZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503724;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+EdNv71GxbWWZP5L/qm1PN6mWzEEQfh2aMrkeZHHrwc=;
	b=4yynewfVlN9kguEb/lfDxtdJLyW3H7AjlTN3UIZqFd+4FKZPz7HswPOq+ie6xurLxvGr
	 Lvs1Y8OcMwhkU6XGoVqPUjom2n9U62aIkeRTqBc6NtMWhdyJV5e9CugIPKb53NPeVjRjy
	 1p4p/zgPOcBIkl6EUopAOGPXoWeQ8rwOglKoGS9ZcwiaTo78qUpmPygmgXprGHee5Hz3Q
	 wMlLCt+QHkdr2hayASSNDLAz9ANUV61qacBCwbv5EvCSlvVGvtt3onNmErqrrP2Yfjb8l
	 HCOxy9klHu5JE2hLnHbTDGgvSJa3Zi1ZWRU5+kphyvdsXxgVuqw88iditO14JvEmylg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqB5X3jh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A77AC606A684;
	Tue, 29 Dec 2026 00:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqB5X3jh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798503724;
	b=I86iJAR5PXitnYJfmi48IvaujxwCb5WcfE5dl93sVpzSSVGOa2YUaglf74DxqdEOfl9q
	 Tpg69adciywyBhxM0GC7bOy6lpKmEOe5UgodQqeIqt2dKVSrE9DmFrB5NyTVuSe+BE3kf
	 /1WKPdpwWruMFeCg/VNvXyl4+mhHD0puE1Kx2Rur/YAUX9LfyUrY+icOgHkMa5gHr8Udq
	 /f2LyZVeQjhYqTptIcF4dX/brTr1XN0VO/K+Zk4yqtgkRAkECLpjLNE1p+u7UnGqMu56I
	 1R7FxCW8KPETgSJCSrikiN6G4YJC2Qbv2kCWTYf52n8fWP65OB9biOpO9u8UIuyH8kA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798503724;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+EdNv71GxbWWZP5L/qm1PN6mWzEEQfh2aMrkeZHHrwc=;
	b=Ct/W90yCiAGx0AwS89FyjNMOy4Z6q3aZP2O1scVWoIHZoslEuMvyop9MFSHRcXpkzAlK
	 ti+jbygCHC0CCrfIG+ReS5aVKMP96JHeNHqhsuvMnPdQjA8zFIWjqE5YSPQ+tfD+tnAsU
	 6QhPGXP2Q4INC9YOtLNiANNPNQnnE9dedOMuFX1G55GYCTSbH9cS3SAOjcOsUCJjAfZid
	 9k97wYhJ7bGAc0S82obkBBCPZD/mIrqK0CF3TW6i0OA+beau742aTUjuOXjpjTPW36HkA
	 eNbz2cdVYS+DyusuV+xpD7VaXPdABbfZwT2Cz9XJp+4Y1QigXv+6XNTIIxCNTRTpfeA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 76EDF1F000D9;
	Tue, 29 Dec 2026 00:22:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798503724;
	bh=+EdNv71GxbWWZP5L/qm1PN6mWzEEQfh2aMrkeZHHrwc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dqB5X3jhaEIt4eK1bp9KQzJLSkAT4q113EsK/RZoqM/ClGet3VdlNwWFXcdasMjNN
	 +IufgDNoKN3E8QdOOh1CJlRLgQJjWzmaKU7t7P8O2RyPSLjpkWVXV//q3Lfxk2gKZq
	 pEKJThTe+YVinjLuN0h33zqcX2te67yKlZsZR+dzH3pjfiMMM5+V2srL8ES6FlNZAS
	 LJGtXMoIiJCbdJSTwYyyedPRyvkRvsdUSNG20i+8pYv3ReG6L6cXXC/y4HhL7W3T8+
	 rEDrG8MDCvPnEEEiK9MJWCksrx7e0TjdEDkG7PsGVrT7VCawSlInGgjHNaiVuCRGv/
	 DqsawNoqKYDqQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 02910584EC;
	Tue, 29 Dec 2026 00:22:03 +0000 (UTC)
From: Yongzhen Ren via B4 Relay <devnull+yongzhen.ren.0423.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 19:21:58 -0500
Subject: [PATCH] HID: bpf: Add fixup for stuck KEY_PLAY on Bose QC 2 HP
 (USB)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-bose-qc2-play-fixup-v1-1-3f858746f509@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2M0QpAQBAAf0X7bItNzvkVeThnsSXOXUSXf3d5n
 KaZCIG9cIA2i+D5kiD7lqDMM7CL2WZGGRMDFVSXRA0Oe2A8LKFbzYOT3KdDXVeqssqoUROk0nl
 O4r92/ft+dhdST2UAAAA=
X-Change-ID: 20261228-bose-qc2-play-fixup-96474c7a7d92
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-input@vger.kernel.org, 
 bpf@vger.kernel.org, Yongzhen Ren <yongzhen.ren.0423@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798503722; l=9085;
 i=yongzhen.ren.0423@gmail.com; s=20261228; h=from:subject:message-id;
 bh=lCZwKa7Lxv6rOqwkDAmnA6/48GwhD3yKZKh47oj4tDA=;
 b=xYLkAbGk6JpDE5YEo3cIT7XGst5uoYfhn6D1Jc15Frtcbs7RjYOqrGEbwdXOPmjC3ZeYQphM3
 RGZVkdPSkIeA5zCz6wuVxW8vjd/3LHjt3pjs4VskTFvZpUAQRK/g05S
X-Developer-Key: i=yongzhen.ren.0423@gmail.com; a=ed25519;
 pk=CRKAQZmSd7CkvlmfBRdisfFN44IjL3u1USea610e/V8=
X-Endpoint-Received: by B4 Relay for yongzhen.ren.0423@gmail.com/20261228
 with auth_id=2031
X-Original-From: Yongzhen Ren <yongzhen.ren.0423@gmail.com>
Reply-To: yongzhen.ren.0423@gmail.com
Content-Transfer-Encoding: 7bit

From: Yongzhen Ren <yongzhen.ren.0423@gmail.com>

Bose QuietComfort Headphones (2nd Gen) in USB mode (05a7:4083,
"Bose QC 2 HP (USB)") expose a 176-byte Consumer Control + Telephony
HID report descriptor on interface 1 (verified on bcdDevice 31.45 and
31.57).

When pressing the headset's Play/Pause button, evtest and hid-recorder
show that pausing sends Play/Pause (0x0c00cd) = 1 followed ~1-8 ms
later by 0, whereas resuming sends Play (0x0c00b0) = 1 without a
matching release report (0). Because the input item at offset 42 (data
byte 43) declares Play/Pause/Fast Forward/Rewind (0xB0/0xB1/0xB3/0xB4)
as Input (Data,Var,Abs,NoPreferred) (0x81 0x22) rather than Relative,
hid-input leaves KEY_PLAY stuck pressed until another button sends a
subsequent report. Under compositors that auto-repeat XF86AudioPlay
(such as KDE Plasma Wayland), this triggers continuous play/pause
toggling.

Add a HID-BPF report descriptor fixup changing data byte 43 from 0x22
to 0x06 (Data,Var,Rel, also clearing NoPreferred to match Mute at
offsets 64..65), so hid-input synthesizes a key-release event
immediately after each press.

Verified via evtest and hid-recorder on Linux 7.0.0 with udev-hid-bpf
2.1.0:
- With the fixup loaded, evtest shows KEY_PLAY 1 immediately followed
  by KEY_PLAY 0, and the auto-repeat toggling under KDE Plasma Wayland
  no longer occurs.
- Subsequent reports for Volume Up, Volume Down, Play/Pause, Next, and
  Previous all have bit 4 (Play) cleared to 0, so switching this field
  to Relative causes no spurious KEY_PLAY triggers.
- The headset has no physical Fast Forward or Rewind buttons (double-
  and triple-tap emit Scan Next/Previous Track in the separate 0x81
  0x02 field at offsets 24..25), so converting the shared 4-bit field
  has no functional downside.

Signed-off-by: Yongzhen Ren <yongzhen.ren.0423@gmail.com>
---
Captured hid-recorder trace on bcdDevice 31.57 (Report ID 0x11)
showing Play = 1 omitting its release report and subsequent Volume Up,
Volume Down, Play/Pause, Next, and Previous reports all having bit 4
(Play) cleared to 0:

Play/Pause (pause -> press + release):
  E: 000000.000000 3 11 01 00
  E: 000000.007885 3 11 00 00
Play (resume -> press only, no release report):
  E: 000002.456105 3 11 10 00
Volume Up (bit 4 is 0, not 1 -> press + release):
  E: 000006.296125 3 11 00 01
  E: 000006.303983 3 11 00 00
Volume Down (bit 4 is 0 -> press + release):
  E: 000008.736044 3 11 00 02
  E: 000008.744075 3 11 00 00
Play/Pause (pause -> press + release):
  E: 000011.528098 3 11 01 00
  E: 000011.536046 3 11 00 00
Play (resume -> press only, no release report):
  E: 000015.368190 3 11 10 00
Play/Pause (pause, bit 4 is 0 -> press + release):
  E: 000019.024211 3 11 01 00
  E: 000019.032185 3 11 00 00
Double-tap / Scan Next Track (press + release):
  E: 000020.728235 3 11 02 00
  E: 000020.736185 3 11 00 00
Triple-tap / Scan Previous Track (press + release):
  E: 000023.992325 3 11 04 00
  E: 000024.000239 3 11 00 00
---
 drivers/hid/bpf/progs/Bose__QC-2-HP.bpf.c | 123 ++++++++++++++++++++++++++++++
 1 file changed, 123 insertions(+)

diff --git a/drivers/hid/bpf/progs/Bose__QC-2-HP.bpf.c b/drivers/hid/bpf/progs/Bose__QC-2-HP.bpf.c
new file mode 100644
index 000000000..c1bf6f43d
--- /dev/null
+++ b/drivers/hid/bpf/progs/Bose__QC-2-HP.bpf.c
@@ -0,0 +1,123 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (c) 2026 Yongzhen Ren
+ */
+
+#include "vmlinux.h"
+#include "hid_bpf.h"
+#include "hid_bpf_helpers.h"
+#include <bpf/bpf_tracing.h>
+
+#define VID_BOSE		0x05A7
+#define PID_BOSE_QC_2_HP	0x4083
+#define BOSE_RDESC_SIZE		176
+#define PLAY_INPUT_ITEM_OFFSET	42
+
+HID_BPF_CONFIG(
+	HID_DEVICE(BUS_USB, HID_GROUP_GENERIC, VID_BOSE, PID_BOSE_QC_2_HP)
+);
+
+/*
+ * Bose QuietComfort Headphones (2nd Gen) in USB mode (05a7:4083) expose a
+ * 176-byte Consumer Control + Telephony HID report descriptor on interface 1
+ * (verified on bcdDevice 31.45 with Report ID 0x01 and 31.57 with 0x11).
+ *
+ * When pressing the headset's Play/Pause button:
+ * - Pausing emits Play/Pause (0x0c00cd) = 1 followed ~1-8 ms later by 0.
+ * - Resuming emits Play (0x0c00b0) = 1 without a matching release report,
+ *   leaving KEY_PLAY stuck pressed until another button sends a new report.
+ *   Under compositors that auto-repeat XF86AudioPlay (e.g. KDE Plasma
+ *   Wayland), this causes rapid play/pause toggling.
+ *
+ * hid-recorder confirms that subsequent reports for other buttons (Volume Up,
+ * Volume Down, Play/Pause, Next, Previous) all have bit 4 (Play) cleared to 0,
+ * so marking this field Relative does not cause spurious KEY_PLAY events.
+ * The headset has no physical Fast Forward/Rewind buttons (double-/triple-tap
+ * emit Scan Next/Previous Track in the separate 0x81 0x02 field at 24..25),
+ * so converting the shared 4-bit field (Play, Pause, Fast Forward, Rewind)
+ * has no functional downside.
+ *
+ * Relevant Consumer Control portion of the original 176-byte descriptor
+ * (bcdDevice 31.57; offset 7 is 0x01 on bcdDevice 31.45):
+ *
+ * 0x05, 0x0c,        // Usage Page (Consumer Devices)          0
+ * 0x09, 0x01,        // Usage (Consumer Control)               2
+ * 0xa1, 0x01,        // Collection (Application)               4
+ * 0x85, 0x11,        //  Report ID (17)                        6
+ * 0x15, 0x00,        //  Logical Minimum (0)                   8
+ * 0x25, 0x01,        //  Logical Maximum (1)                  10
+ * 0x09, 0xcd,        //  Usage (Play/Pause)                   12
+ * 0x09, 0xb5,        //  Usage (Scan Next Track)              14
+ * 0x09, 0xb6,        //  Usage (Scan Previous Track)          16
+ * 0x09, 0xb7,        //  Usage (Stop)                         18
+ * 0x75, 0x01,        //  Report Size (1)                      20
+ * 0x95, 0x04,        //  Report Count (4)                     22
+ * 0x81, 0x02,        //  Input (Data,Var,Abs)                 24
+ * 0x15, 0x00,        //  Logical Minimum (0)                  26
+ * 0x25, 0x01,        //  Logical Maximum (1)                  28
+ * 0x09, 0xb0,        //  Usage (Play)                         30
+ * 0x09, 0xb1,        //  Usage (Pause)                        32
+ * 0x09, 0xb3,        //  Usage (Fast Forward)                 34
+ * 0x09, 0xb4,        //  Usage (Rewind)                       36
+ * 0x75, 0x01,        //  Report Size (1)                      38
+ * 0x95, 0x04,        //  Report Count (4)                     40
+ * 0x81, 0x22,        //  Input (Data,Var,Abs,NoPref)          42 (data byte 43 -> 0x06)
+ * 0x15, 0x00,        //  Logical Minimum (0)                  44
+ * 0x25, 0x01,        //  Logical Maximum (1)                  46
+ * 0x09, 0xe9,        //  Usage (Volume Up)                    48
+ * 0x09, 0xea,        //  Usage (Volume Down)                  50
+ * 0x75, 0x01,        //  Report Size (1)                      52
+ * 0x95, 0x02,        //  Report Count (2)                     54
+ * 0x81, 0x02,        //  Input (Data,Var,Abs)                 56
+ * 0x09, 0xe2,        //  Usage (Mute)                         58
+ * 0x75, 0x01,        //  Report Size (1)                      60
+ * 0x95, 0x01,        //  Report Count (1)                     62
+ * 0x81, 0x06,        //  Input (Data,Var,Rel)                 64
+ * 0x75, 0x01,        //  Report Size (1)                      66
+ * 0x95, 0x05,        //  Report Count (5)                     68
+ * 0x81, 0x01,        //  Input (Cnst,Arr,Abs)                 70
+ * 0xc0,              // End Collection                        72
+ *
+ * Changing item at offset 42, data byte 43 from 0x22 to 0x06 (Data,Var,Rel,
+ * also clearing NoPreferred to match Mute at offsets 64..65) instructs
+ * hid-input to synthesize a key-release event immediately after each press.
+ */
+
+SEC(HID_BPF_RDESC_FIXUP)
+int BPF_PROG(hid_rdesc_fixup_bose_qc2, struct hid_bpf_ctx *hctx)
+{
+	__u8 *data = hid_bpf_get_data(hctx, 0 /* offset */,
+				      HID_MAX_DESCRIPTOR_SIZE);
+
+	if (!data)
+		return 0; /* EPERM check */
+
+	if (hctx->size == BOSE_RDESC_SIZE &&
+	    data[PLAY_INPUT_ITEM_OFFSET] == 0x81 &&
+	    data[PLAY_INPUT_ITEM_OFFSET + 1] == 0x22)
+		data[PLAY_INPUT_ITEM_OFFSET + 1] = 0x06;
+
+	return 0;
+}
+
+HID_BPF_OPS(bose_qc2_hp) = {
+	.hid_rdesc_fixup = (void *)hid_rdesc_fixup_bose_qc2,
+};
+
+SEC("syscall")
+int probe(struct hid_bpf_probe_args *ctx)
+{
+	/*
+	 * Only apply to interface 1 (176-byte Consumer Control descriptor),
+	 * not interface 0 (126-byte vendor HID descriptor).
+	 */
+	if (ctx->rdesc_size == BOSE_RDESC_SIZE &&
+	    ctx->rdesc[PLAY_INPUT_ITEM_OFFSET] == 0x81 &&
+	    ctx->rdesc[PLAY_INPUT_ITEM_OFFSET + 1] == 0x22)
+		ctx->retval = 0;
+	else
+		ctx->retval = -EINVAL;
+
+	return 0;
+}
+
+char _license[] SEC("license") = "GPL";

---
base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
change-id: 20261228-bose-qc2-play-fixup-96474c7a7d92

Best regards,
-- 
Yongzhen Ren <yongzhen.ren.0423@gmail.com>



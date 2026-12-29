Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564649;
	b=hssM+EIKku7OJU+Dk/xMztrEXqIH97wBTX0bIV7D2GFtN0/99m0+hJkczLZd0x9y1cmX
	 0+L6ckb1Szd/0h9TAJUPak5pC166RkV8urK4H+HBkBw89paCw82IbM9X336bf2Beyiss5
	 lZHVCuVXTiIYyAjrfOdr3ZJuYXSh+zutDUa2Wct59cFbVkeM4qMzINzadWIFnkGmI6rRJ
	 NtSLOfERscaF2UfOhC1Xe8CxX8z5cY25aiBMSZ5uSI4XGnPQphxO/ERS6t0LABLtwZRQ/
	 51aRclR0uZz3t7D5DRtstlxc2xo55i8xLnWuA6xHv4fJdD3Ze7ojUuWy9JjGv5eNcaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564649;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=tGuvnsqZrduVvyfLOkt/4cq4oIcw5kJ08HcUkCkeSxA=;
	b=YV+K/gaqvgtMrVZgrSOuLuGGBBrmUxBiM4GS5TBVOMKMa3mrBCbB8sNhag9TvstkaTn7
	 qYPxR2mUyz48uT9bxC4eqm8sjLq47GGP+OLRXLEHzfRRAjhLDBM2lFN3/lKoXmWjJqCYo
	 uaiYSywCBaJ5H61j2iAw79ISsjxMYrmhBo7EV1xQBjUpcmbzESF79dDJwOaY2jv5CvsRP
	 o5coXEmxifTkhrF6R4K/WGDFRZfXMoLCuB6vxuPCXO6Th7YUukveZdwgDkzGLszmyOTvQ
	 ZnqkrmZPqGC+yco9nM1tOY3DMURp6u/9g6lbOc1JEPQdCGX4X7rQHUTZ85ScaK4zQJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=FrRPL3J3;
	arc=none smtp.remote-ip=185.70.43.16
Received: from mail-4316.protonmail.ch (mail-4316.protonmail.ch [185.70.43.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D967606A31F
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 17:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D967606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=FrRPL3J3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798564646; x=1798823846;
	bh=tGuvnsqZrduVvyfLOkt/4cq4oIcw5kJ08HcUkCkeSxA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=FrRPL3J3ChF3qc2sg/9tg/ATYyecSGk7HEe2BPXeVxz+amSgMRi4+TPu0nyR7auGH
	 TfgMggFPc8LZfuLQNeiIwuzrTLZdePv1wDP3Mmv/NA0kyVqwVIgitT94p4ZYVjHSXb
	 BwtXvm3ohkaaEL4oSHjUBjve212h+F0W83d5A/xDqfaNoYYuIBO7bSvP0kuus7CFMR
	 7juQjSk9Gkb2tcyklXSfHQTix+tJatOlpaC31d0qGJp4OB9TUVR9batOg0M2blwzg0
	 wbGM3+gSa6H58wBIb8TnVKvX0K5qPUs4A9M4Ne0UUonruo2kEQqcQ0dK3H2lqHNnp9
	 WhULxMLBXp8uQ==
Date: Tue, 29 Dec 2026 17:17:20 +0000
To: linux-input@vger.kernel.org
From: Owen <the.coding.email@proton.me>
Cc: jikos@kernel.org, bentiss@kernel.org, dmitry.torokhov@gmail.com
Subject: [PATCH v2] HID: bpf: fix input mapping for Freaks and Geeks A11
Message-ID: <20261229171622.122758-1-the.coding.email@proton.me>
In-Reply-To: <20261228165945.27353-1-the.coding.email@proton.me>
References: <20261228165945.27353-1-the.coding.email@proton.me>
Feedback-ID: 244981582:user:proton
X-Pm-Message-ID: 6c66ea86e52705971a1e13d1d708f485cd4ca40a
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

In PC/PS3/Android mode, the Freaks and Geeks A11 (USB 0c12:0e16)
describes the right-stick axes as trigger axes and the trigger axes
as right-stick axes. Several buttons also report incorrect codes.

Add a HID-BPF fixup that matches the original 171-byte report
descriptor. Relabel the axes to match xpad and assign explicit
usages to the button fields. Map Home to BTN_MODE and the pad click
to BTN_TRIGGER_HAPPY1. Preserve the input report layout.

Tested the sticks, triggers, and face buttons in Steam's controller
test on Fedora. Verified that the kernel exposes the corrected
report descriptor after reconnecting the controller.

OpenAI Codex helped interpret the captured descriptor and draft
the fixup.

Signed-off-by: Owen <the.coding.email@proton.me>
---
Changes in v2:
- Compare the descriptor size using the signed type of hctx->size.

 .../Zeroplus__PC-PS3-Android-Gamepad.bpf.c    | 192 ++++++++++++++++++
 1 file changed, 192 insertions(+)
 create mode 100644 drivers/hid/bpf/progs/Zeroplus__PC-PS3-Android-Gamepad.=
bpf.c

diff --git a/drivers/hid/bpf/progs/Zeroplus__PC-PS3-Android-Gamepad.bpf.c b=
/drivers/hid/bpf/progs/Zeroplus__PC-PS3-Android-Gamepad.bpf.c
new file mode 100644
index 000000000..3e416341a
--- /dev/null
+++ b/drivers/hid/bpf/progs/Zeroplus__PC-PS3-Android-Gamepad.bpf.c
@@ -0,0 +1,192 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include "vmlinux.h"
+#include "hid_bpf.h"
+#include "hid_bpf_helpers.h"
+#include <bpf/bpf_tracing.h>
+
+#define VID_ZEROPLUS=09=09=090x0c12
+#define PID_PC_PS3_ANDROID_GAMEPAD=090x0e16
+
+HID_BPF_CONFIG(
+=09HID_DEVICE(BUS_USB, HID_GROUP_GENERIC, VID_ZEROPLUS, PID_PC_PS3_ANDROID=
_GAMEPAD),
+);
+
+/*
+ * Original report descriptor captured from the gamepad. Offsets at the
+ * right are zero-based, in decimal, and refer to descriptor bytes.
+ */
+static const __u8 original_rdesc[] =3D {
+=090x05, 0x01,=09=09/* Usage Page (Generic Desktop)           0 */
+=090x09, 0x05,=09=09/* Usage (Game Pad)                       2 */
+=090xa1, 0x01,=09=09/* Collection (Application)               4 */
+=090x85, 0x01,=09=09/*  Report ID (1)                         6 */
+=090x09, 0x30,=09=09/*  Usage (X), left stick horizontal      8 */
+=090x09, 0x31,=09=09/*  Usage (Y), left stick vertical       10 */
+=090x09, 0x32,=09=09/*  Usage (Z), right stick horizontal    12 */
+=090x09, 0x35,=09=09/*  Usage (Rz), right stick vertical     14 */
+=090x15, 0x00,=09=09/*  Logical Minimum (0)                  16 */
+=090x26, 0xff, 0x00,=09/*  Logical Maximum (255)                18 */
+=090x75, 0x08,=09=09/*  Report Size (8)                       21 */
+=090x95, 0x04,=09=09/*  Report Count (4)                      23 */
+=090x81, 0x02,=09=09/*  Input (Data, Variable, Absolute)     25 */
+=090x09, 0x39,=09=09/*  Usage (Hat Switch)                    27 */
+=090x15, 0x00,=09=09/*  Logical Minimum (0)                  29 */
+=090x25, 0x07,=09=09/*  Logical Maximum (7)                  31 */
+=090x35, 0x00,=09=09/*  Physical Minimum (0)                 33 */
+=090x46, 0x3b, 0x01,=09/*  Physical Maximum (315)               35 */
+=090x65, 0x14,=09=09/*  Unit (Degrees)                       38 */
+=090x75, 0x04,=09=09/*  Report Size (4)                       40 */
+=090x95, 0x01,=09=09/*  Report Count (1)                      42 */
+=090x81, 0x42,=09=09/*  Input (Data, Var, Abs, Null State)   44 */
+=090x65, 0x00,=09=09/*  Unit (None)                          46 */
+=090x05, 0x09,=09=09/*  Usage Page (Button)                  48 */
+=090x19, 0x01,=09=09/*  Usage Minimum (Button 1)             50 */
+=090x29, 0x0e,=09=09/*  Usage Maximum (Button 14)            52 */
+=090x15, 0x00,=09=09/*  Logical Minimum (0)                  54 */
+=090x25, 0x01,=09=09/*  Logical Maximum (1)                  56 */
+=090x75, 0x01,=09=09/*  Report Size (1)                       58 */
+=090x95, 0x0e,=09=09/*  Report Count (14)                     60 */
+=090x81, 0x02,=09=09/*  Input (Data, Variable, Absolute)     62 */
+=090x06, 0x00, 0xff,=09/*  Usage Page (Vendor 0xff00)           64 */
+=090x09, 0x20,=09=09/*  Usage (0x20)                         67 */
+=090x75, 0x06,=09=09/*  Report Size (6)                       69 */
+=090x95, 0x01,=09=09/*  Report Count (1)                      71 */
+=090x81, 0x02,=09=09/*  Input (Data, Variable, Absolute)     73 */
+=090x05, 0x01,=09=09/*  Usage Page (Generic Desktop)          75 */
+=090x09, 0x33,=09=09/*  Usage (Rx), left trigger              77 */
+=090x09, 0x34,=09=09/*  Usage (Ry), right trigger             79 */
+=090x15, 0x00,=09=09/*  Logical Minimum (0)                  81 */
+=090x26, 0xff, 0x00,=09/*  Logical Maximum (255)                83 */
+=090x75, 0x08,=09=09/*  Report Size (8)                       86 */
+=090x95, 0x02,=09=09/*  Report Count (2)                      88 */
+=090x81, 0x02,=09=09/*  Input (Data, Variable, Absolute)     90 */
+=090x06, 0x00, 0xff,=09/*  Usage Page (Vendor 0xff00)           92 */
+=090x09, 0x21,=09=09/*  Usage (0x21)                         95 */
+=090x95, 0x36,=09=09/*  Report Count (54)                     97 */
+=090x81, 0x02,=09=09/*  Input (Data, Variable, Absolute)     99 */
+=090x85, 0x05,=09=09/*  Report ID (5)                        101 */
+=090x09, 0x22,=09=09/*  Usage (0x22)                        103 */
+=090x95, 0x1f,=09=09/*  Report Count (31)                    105 */
+=090x91, 0x02,=09=09/*  Output (Data, Variable, Absolute)   107 */
+=090x85, 0x03,=09=09/*  Report ID (3)                        109 */
+=090x0a, 0x21, 0x27,=09/*  Usage (0x2721)                      111 */
+=090x95, 0x2f,=09=09/*  Report Count (47)                    114 */
+=090xb1, 0x02,=09=09/*  Feature (Data, Variable, Absolute)  116 */
+=090x06, 0x80, 0xff,=09/*  Usage Page (Vendor 0xff80)          118 */
+=090x85, 0xe0,=09=09/*  Report ID (224)                      121 */
+=090x09, 0x57,=09=09/*  Usage (0x57)                        123 */
+=090x95, 0x02,=09=09/*  Report Count (2)                     125 */
+=090xb1, 0x02,=09=09/*  Feature (Data, Variable, Absolute)  127 */
+=090xc0,=09=09=09/* End Collection                      129 */
+=090x06, 0xf0, 0xff,=09/* Usage Page (Vendor 0xfff0)           130 */
+=090x09, 0x40,=09=09/* Usage (0x40)                         133 */
+=090xa1, 0x01,=09=09/* Collection (Application)             135 */
+=090x85, 0xf0,=09=09/*  Report ID (240)                      137 */
+=090x09, 0x47,=09=09/*  Usage (0x47)                        139 */
+=090x95, 0x3f,=09=09/*  Report Count (63)                    141 */
+=090xb1, 0x02,=09=09/*  Feature (Data, Variable, Absolute)  143 */
+=090x85, 0xf1,=09=09/*  Report ID (241)                      145 */
+=090x09, 0x48,=09=09/*  Usage (0x48)                        147 */
+=090x95, 0x3f,=09=09/*  Report Count (63)                    149 */
+=090xb1, 0x02,=09=09/*  Feature (Data, Variable, Absolute)  151 */
+=090x85, 0xf2,=09=09/*  Report ID (242)                      153 */
+=090x09, 0x49,=09=09/*  Usage (0x49)                        155 */
+=090x95, 0x0f,=09=09/*  Report Count (15)                    157 */
+=090xb1, 0x02,=09=09/*  Feature (Data, Variable, Absolute)  159 */
+=090x85, 0xf3,=09=09/*  Report ID (243)                      161 */
+=090x0a, 0x01, 0x47,=09/*  Usage (0x4701)                      163 */
+=090x95, 0x07,=09=09/*  Report Count (7)                     166 */
+=090xb1, 0x02,=09=09/*  Feature (Data, Variable, Absolute)  168 */
+=090xc0,=09=09=09/* End Collection                      170 */
+};
+
+#define BUTTON_USAGE_OFFSET=0950
+#define BUTTON_USAGE_END=0954
+
+/*
+ * Replace the consecutive Button Page range with one usage per report bit=
.
+ * The slot numbers are zero-based and refer to the unpatched descriptor.
+ * Use the face-button codes reported by xpad for Xbox-style controllers.
+ * Map the Home button to Guide. Expose the separate pad click as an
+ * additional gamepad button using Button Page usage 17.
+ */
+static const __u8 button_usages[] =3D {
+=090x09, 0x04,=09=09/* Slot  0: X           -> BTN_X */
+=090x09, 0x01,=09=09/* Slot  1: A           -> BTN_SOUTH */
+=090x09, 0x02,=09=09/* Slot  2: B           -> BTN_EAST */
+=090x09, 0x05,=09=09/* Slot  3: Y           -> BTN_Y */
+=090x09, 0x07,=09=09/* Slot  4: LB          -> BTN_TL */
+=090x09, 0x08,=09=09/* Slot  5: RB          -> BTN_TR */
+=090x09, 0x09,=09=09/* Slot  6: LT (click)  -> BTN_TL2 */
+=090x09, 0x0a,=09=09/* Slot  7: RT (click)  -> BTN_TR2 */
+=090x09, 0x0b,=09=09/* Slot  8: Back        -> BTN_SELECT */
+=090x09, 0x0c,=09=09/* Slot  9: Start       -> BTN_START */
+=090x09, 0x0e,=09=09/* Slot 10: Left stick  -> BTN_THUMBL */
+=090x09, 0x0f,=09=09/* Slot 11: Right stick -> BTN_THUMBR */
+=090x09, 0x0d,=09=09/* Slot 12: Home       -> BTN_MODE */
+=090x09, 0x11,=09=09/* Slot 13: Pad click  -> BTN_TRIGGER_HAPPY1 */
+};
+
+static __always_inline bool matches_original_descriptor(const __u8 *data)
+{
+#pragma clang loop unroll(full)
+=09for (unsigned int i =3D 0; i < sizeof(original_rdesc); i++) {
+=09=09if (data[i] !=3D original_rdesc[i])
+=09=09=09return false;
+=09}
+
+=09return true;
+}
+
+/*
+ * Use the axis codes exposed by Linux's Xbox 360 driver (xpad).
+ * Relabel the right-stick and trigger fields in report 1 while preserving
+ * their byte positions and 8-bit values.
+ *
+ * Control           Report byte   Original descriptor byte   Usage
+ * Right stick X          3               13          Z  -> Rx
+ * Right stick Y          4               15          Rz -> Ry
+ * Left trigger           8               78          Rx -> Z
+ * Right trigger          9               80          Ry -> Rz
+ */
+SEC(HID_BPF_RDESC_FIXUP)
+int BPF_PROG(zeroplus_fix_rdesc, struct hid_bpf_ctx *hctx)
+{
+=09const size_t new_button_usage_end =3D BUTTON_USAGE_OFFSET + sizeof(butt=
on_usages);
+=09const size_t added_bytes =3D new_button_usage_end - BUTTON_USAGE_END;
+=09const size_t new_size =3D sizeof(original_rdesc) + added_bytes;
+=09__u8 *data =3D hid_bpf_get_data(hctx, 0, new_size);
+
+=09if (!data || hctx->size !=3D (__s32)sizeof(original_rdesc) ||
+=09    !matches_original_descriptor(data))
+=09=09return 0;
+
+=09__builtin_memcpy(data + BUTTON_USAGE_OFFSET, button_usages, sizeof(butt=
on_usages));
+=09__builtin_memcpy(data + new_button_usage_end, original_rdesc + BUTTON_U=
SAGE_END,
+=09=09=09 sizeof(original_rdesc) - BUTTON_USAGE_END);
+
+=09data[13] =3D 0x33;=09/* Rx */
+=09data[15] =3D 0x34;=09/* Ry */
+=09data[78 + added_bytes] =3D 0x32;=09/* Z */
+=09data[80 + added_bytes] =3D 0x35;=09/* Rz */
+
+=09return new_size;
+}
+
+HID_BPF_OPS(zeroplus_gamepad) =3D {
+=09.hid_rdesc_fixup =3D (void *)zeroplus_fix_rdesc,
+};
+
+SEC("syscall")
+int probe(struct hid_bpf_probe_args *ctx)
+{
+=09if (ctx->rdesc_size =3D=3D sizeof(original_rdesc) && matches_original_d=
escriptor(ctx->rdesc))
+=09=09ctx->retval =3D 0;
+=09else
+=09=09ctx->retval =3D -EINVAL;
+
+=09return 0;
+}
+
+char _license[] SEC("license") =3D "GPL";

base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
--=20
2.98.0



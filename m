Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796416668;
	b=FN85emjotAw1wq5wuamNflCKJGuUYl34VlK7cjUrrulMYx4XsYPN77OwQce/NqTAUowR
	 ETM6R2BUylg8oJGBW4McgFOZsyGoWxdWgMHz4zceEJABq+QhG2l4JVvfbYzJSqsloS/xr
	 Bu+GhcZENZk3E1ssFGAIQ7K/OIc5C5spw94LdkCjOTRrNPYZxS9AnhHBDwEP7hnHXtt/j
	 kK3CCOytEZDs+u3VSgp4Wi31X9G4mV1vUxGyqiVRtxa+UsNlXEHz+T4PCgITq7daWZgfF
	 SQFs9wWio0mcFwwnYEJpeBPVU9Pmv2Lnzw7e6e6YbEs7srjq7Ew35Ls1A8M+YE1T8Rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416668;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0MlZcObDNryL861QIB8N0BX5bag5GYSdjXFh5nNY9J0=;
	b=oKVM7x1rjE9w5mkSxc73cxsVXMQWxLo3Xz4hhDfCt6UHa1HwzSZtND8HqSbgwLRZihJ7
	 ANEZ0XF/7faDDTUIh7wh0hu5xNIBmkX0nZNdHaLWWOxTTpqp8+vKaa+cXMQgytz80WiW+
	 wi6npggxQCkaiYUV+nim2bPTjjB+BNfjGlvqBPqL6U1JgjXAye/ft3Q6lr5pg1PQGAiwj
	 d4sNj7IxwxdIUYQARy8dwmbcvcuINWI66XF/isTHpoYPgbg9wtbiuvDMnIPGrz9dI6trN
	 O2ApPuwQ2P1eZ1Kx2phRE3V00gbOVHQz7EZBXQES5+u05XdcepDHI53pUe3YmaWrXuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XyfxUdF7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69420606A683;
	Fri,  4 Dec 2026 20:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XyfxUdF7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796416668;
	b=T3vMI8AkgHxZK52tdtABwvf1ixh/uIlqbUqIwhfOsAbkZYSmnYfGwmY8dsmMF8jQRiw3
	 BZMNTqAdmG95+Nhy1QlLdzTh8830ZN7mZiWhQz4IuMtIQfIyjI09ty/AhWm1CI2tp462E
	 0DdO5yJMvTam2w3Azt+p3LLZwfsphdAqbpbEYQ5dzeqQ3zN+f3FthiY8r2ekXE4kEaApr
	 NsEMV8ffsRIQj57o3/YAhqD/CFqY2V1L9RAkKCC6RyMUS9PV6wCdetBjEJMaNFQwIpmAS
	 /QxNGwg115ToMTqR/6yyFDrAl3PhArO6rBHfkSHGdp624Ss4YDPJb0hpuOYy21VD6lg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796416668;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0MlZcObDNryL861QIB8N0BX5bag5GYSdjXFh5nNY9J0=;
	b=1uqAdDK+0wijbl7dJgoZ3N3MPf2M9Y83r5lu/qU22jrzjfSzDtqLC/Dr0SGLcjVVtDhr
	 rvnwwx/OO6B7KFIzkUCfLMvbhFlgikDEwZy6YuPQ3e+iW7goOyY9VEC9mOmqe0vWnWcA+
	 e+6eVbDZjktZ0h9utFozpu+uEBLNReuc7iArei89cocQlNpljouvAC7Qdl1ZanG85b79P
	 ItHMhfUmUyQp3BbGwDGFVWUB/NXs+MEte3yLVpWn+6OhU86eZAa4Sl4ydQ94ZuzsIGr8W
	 y1TPx/shHQ0GURw4QbR2B0Voj96wHSF+fFxPkTJnCmQg5W4xb3opTKtOFXFadcScESQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 683981F00A07;
	Fri,  4 Dec 2026 20:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796416668;
	bh=0MlZcObDNryL861QIB8N0BX5bag5GYSdjXFh5nNY9J0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XyfxUdF7SUI1q6b2KDTLg64zhl/6NajSYI+QYV86H9YRg1xJXynATj7jXW+Ant9HR
	 nkakIxSwoO0qzU6gTBM/PmsiCn31D+rzblHUvGPRCPdyWbyLEVtkmSddXlcHsqrv6V
	 rKMsvEAab9kr1r6+H9gdGN+swteOR7wsodLZEpEkUG+asPN7kkJcDm2D9T0aYCqBhK
	 r5K/Mw3Q4dyDbKZWCXidel6QbGwi9c0fNLTOYZ5WRv8lMpPZrb9+Q2dB4tz4VSiAco
	 s4YmvTgWi8UetFUc0xtycKy/cU17+u2qZ6wE+qAirRhmv5Gcq+6WfqpqwxnCDJGOI6
	 oiLkt9qg8Hfcw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EF08C5003E;
	Fri,  4 Dec 2026 20:37:46 +0000 (UTC)
From: Yassine Ouamer via B4 Relay <devnull+yassine.ouamer.proton.me@kernel.org>
Date: Fri, 04 Dec 2026 21:36:57 +0100
Subject: [PATCH v2 3/4] HID: bpf: don't copy a report longer than the
 device event buffer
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
Message-Id: <20261204-hid-bpf-event-buffer-v2-3-188e8e960231@proton.me>
References: <20261204-hid-bpf-event-buffer-v2-0-188e8e960231@proton.me>
In-Reply-To: <20261204-hid-bpf-event-buffer-v2-0-188e8e960231@proton.me>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-input@vger.kernel.org, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Yassine Ouamer <yassine.ouamer@proton.me>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796416619; l=2974;
 i=yassine.ouamer@proton.me; s=20261202; h=from:subject:message-id;
 bh=DN62dmQ3kDEHO7aAqNqslCMCtFs/MmlDZMK9qme5ZVg=;
 b=YnSRDyIcPdDQ+R+VQrtRDTP6L9g+nGkDec1KXKVGlbrESZkMryL4tXqaNXW+KSaZtgUraPBNt
 Xh+AFEQnrHAB/oQiaf3iX0I7ko/eNFshHD4I+7Dy4bc0FngSKLT0amB
X-Developer-Key: i=yassine.ouamer@proton.me; a=ed25519;
 pk=gkJ91ZESe2vybH06g6rhwkRKLj/Uh2p1mvCXczI4azU=
X-Endpoint-Received: by B4 Relay for yassine.ouamer@proton.me/20261202 with
 auth_id=1727
X-Original-From: Yassine Ouamer <yassine.ouamer@proton.me>
Reply-To: yassine.ouamer@proton.me
Content-Transfer-Encoding: 7bit

From: Yassine Ouamer <yassine.ouamer@proton.me>

dispatch_hid_bpf_device_event() copies each input report whole into
device_data, which is sized from the longest report the device's report
descriptor declares, rounded up to 64 bytes. Nothing makes a device
keep to its descriptor: through uhid (as bluetoothd does for Bluetooth
LE HID) or HIDP, a report is as long as the device sent it, and the HID
core accepts a longer report, ignoring the extra bytes. So once a
HID-BPF program with a hid_device_event hook is attached, a device can
write past device_data, with data of its choosing:

  BUG: KASAN: slab-out-of-bounds in dispatch_hid_bpf_device_event+0x1a9/0x3a0
  Write of size 128 at addr ffff888002baa500 by task hid_bpf/248
  Call Trace:
   __asan_memcpy
   dispatch_hid_bpf_device_event
   __hid_input_report
   hid_safe_input_report
   uhid_char_write

Copy only what fits and give the programs that size; the HID core and
hidraw then get the report cut the same way. Cut the size given back to
the HID core too, not only the programs' one: a program may set
ctx->size to 0, which keeps the size the report came with, and the HID
core would then read device_data up to the device's size, in
hid_dump_report() and the driver's raw_event(). The buffer still holds
the longest report the descriptor declares, so only bytes the descriptor
doesn't define are lost. Dropping such a report instead, as is done
when a program returns a size larger than the buffer, would lose every
report of a device that pads them as soon as a program is attached.

The bug was found while writing a HID-BPF program for that device; the
analysis, this change and its commit message were written with an AI
coding assistant (Claude, by Anthropic).

Fixes: 658ee5a64fcf ("HID: bpf: allocate data memory for device_event BPF programs")
Cc: stable@vger.kernel.org
Signed-off-by: Yassine Ouamer <yassine.ouamer@proton.me>
---
 drivers/hid/bpf/hid_bpf_dispatch.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/bpf/hid_bpf_dispatch.c b/drivers/hid/bpf/hid_bpf_dispatch.c
index 714014560fb8..656fabeff874 100644
--- a/drivers/hid/bpf/hid_bpf_dispatch.c
+++ b/drivers/hid/bpf/hid_bpf_dispatch.c
@@ -50,8 +50,17 @@ dispatch_hid_bpf_device_event(struct hid_device *hdev, enum hid_report_type type
 	if (!hdev->bpf.device_data)
 		return data;
 
+	/*
+	 * A device may send a report longer than its report descriptor
+	 * declares, and so longer than the buffer: the programs get what
+	 * fits, which holds the longest report the descriptor declares.
+	 * Cut *size itself: a program leaving ctx->size at 0 keeps it.
+	 */
+	*size = min(*size, hdev->bpf.allocated_data);
+	ctx_kern.ctx.size = *size;
+
 	memset(ctx_kern.data, 0, hdev->bpf.allocated_data);
-	memcpy(ctx_kern.data, data, *size);
+	memcpy(ctx_kern.data, data, ctx_kern.ctx.size);
 
 	rcu_read_lock();
 	list_for_each_entry_rcu(e, &hdev->bpf.prog_list, list) {

-- 
2.53.0



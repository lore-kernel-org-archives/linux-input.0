Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796246611;
	b=szvyw72KlO74WmDGzZaabj2NJLON+CKmwF8V3R7KHRqZAex9ha4QyPACNqOJzSc39Rtf
	 k+hf3vQMkeEo3P0GnbSVdbnHaTNAE0I9fkOb+RmvuwAxhJPJlEiZ6Ep7xmQU63Vrxd1Pg
	 0NS/yKa87NDJPaS7kmijg2YZlkG+v54Nu5C7FsjVCxDA1w9UtXLv/mt+MxoiMDl3LNTiQ
	 bFBTo6gVQ3Gr+LwetukVadrz2cYkE6Ba3/jUdirtY+4vVyUx/tlsfK//xBF5SZ+NwB5bT
	 NMa8zD1m/wbsegrARXmoiVZq/WmKS1CWvtZk4JFNbAJ3jvQW7xOc0CCKaZoldiLphow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246611;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aK1BZl0TPBmu99OgE1F8CajRtQYFJTib9f0LIOJtB70=;
	b=t3ziI6z6KH1yZbDNSljBR5qoV9okn3athjpV3lFvUY9ZsadLAdX3oc7y74gyBZD4qKuy
	 dmRCW1VADshcuvgkS+wpP1815K0ax1YPwYbT/U5MJRe42RDCU0vedhAqyYYbL8Eg488o5
	 hNlj5reWByIKgomo3JpQz4Dcsru9LV8lfODPGYxpKG8r89H90D1SQVp9ivwAUlY3Tr3Yt
	 RQG9YTg+t1inF6kolyFjE+j02GBekipsCZpbC0QcwYOySVcDLcE9yuk/o/BqLOr1dsCy4
	 x8m3uGR/smdl51w0UM8lNeSym0XM9LrOv2oOorjYbYxkik4bT8yGsol0IpnMyEvLIMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuVKWDec;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C49606A335;
	Wed,  2 Dec 2026 21:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuVKWDec
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796246611;
	b=og8VC/T0QojyMBq+F+XvfSyM2q3qTApHIjNENi0T2ie6pUXYm/0hCrU65uICP99VKhPv
	 JdB2msmDX1KWTdgfTKZyhIemF7l/kgE09vbzbsWl48n2G+rvDOSK8mTx+WWJkuRfOZO9c
	 hNn/nqz96/PsFLZJLJhVSGUnSV/mqH6L6kvI+oIvY1eDZ3xvvQPs4iMuEBtsDQ/5v7GpD
	 w++tTvSVFWyTT7mr2+z9PCY19BJMT2wcScLN91a8GEdco31ZD4gReX/ptUQRDjO3tq3l8
	 KuEs3G/zg/0Piy0nUpS62p6GawCWCopXs/I1MfIeqYhLJRR5qMew+mspgN5YiHwvTTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796246611;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aK1BZl0TPBmu99OgE1F8CajRtQYFJTib9f0LIOJtB70=;
	b=Wr/O/KW9OGynxum2Usdal9MhFE+7wxUt3e2kNvA9mipPQTheIQ3PKPyOT8GK+1ed+9mF
	 kkDZgcsftxCUTYiu8L0zoh/AUq2JpcOiscjfwxaRPP+sQLzIBezPsXwU+sUOP+uD1jC6y
	 vxRBRJGXvOhyPirEEzV0GlAmf7INkpv+WZoEvrW3cGgb5+ubepAskSkjAne0LWiiH37Bq
	 97C00z5GrAP7hM9Lx2TjwAxgLER5c6Re4v757BqKR+qcCudJQHchLsPZttKpAG3epj1JS
	 YaBl3ZzpPjjBqvqrD2Aw4lKyjzETnqR2Qp45cvOg7x6EiwKQnYWWS9KJU+ze9GJ9B3A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 090891F0089F;
	Wed,  2 Dec 2026 21:23:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796246611;
	bh=aK1BZl0TPBmu99OgE1F8CajRtQYFJTib9f0LIOJtB70=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LuVKWDec+8TO/IXi50FriRhB6Ex2HFnCCdyjPRbgbPtjNDSJp3t7gRdFGYv2T2nDT
	 iGaPny+KJ5uVj4pqS9XnUX4msp5/AnD6Kkg38VgNDBrZpYs1EFb14ATNxerXR0VK0p
	 u1QWj7n328qEDWl60FYmbaZU2KNmVe9D8U6kvX1Wbzpx8aErIn9Lk7kreGN4BvDbVE
	 4YS86gdVJv15bgHybfhf+oAA4J4sPwf5m4aVOSYdwhYCvDO9K74YQ+zqoi/kNv16Eh
	 WtvU8GWz3yEy9s9hJij0q4SZ91g6P+e9EnUOW0m1n6oRvcx24bemnfQCuuiQU2r1f9
	 i0y0eVBkq2Dqw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A90B4F665;
	Wed,  2 Dec 2026 21:23:19 +0000 (UTC)
From: Yassine Ouamer via B4 Relay <devnull+yassine.ouamer.proton.me@kernel.org>
Date: Wed, 02 Dec 2026 22:22:28 +0100
Subject: [PATCH 1/4] HID: bpf: don't allocate an empty device event buffer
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
Message-Id: <20261202-hid-bpf-event-buffer-v1-1-53e3b6ce8336@proton.me>
References: <20261202-hid-bpf-event-buffer-v1-0-53e3b6ce8336@proton.me>
In-Reply-To: <20261202-hid-bpf-event-buffer-v1-0-53e3b6ce8336@proton.me>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-input@vger.kernel.org, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Yassine Ouamer <yassine.ouamer@proton.me>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796246553; l=2662;
 i=yassine.ouamer@proton.me; s=20261202; h=from:subject:message-id;
 bh=2LA3Hed/OqXgXRR0pnvSAHT9Wv44SV+rWO0SseNBSdk=;
 b=fK1nqeCDGdBDBzmJ+2jc5dpZNjCMAuj2+4bW1wCGEJIMxBFry208+RMx+HU4aoln3SvH4RlY2
 mcfHe7/jJtwA79n0S2NKT2yPtX1RzcAtnbuGHLwF7GNeMxFcEvVoxEW
X-Developer-Key: i=yassine.ouamer@proton.me; a=ed25519;
 pk=gkJ91ZESe2vybH06g6rhwkRKLj/Uh2p1mvCXczI4azU=
X-Endpoint-Received: by B4 Relay for yassine.ouamer@proton.me/20261202 with
 auth_id=1727
X-Original-From: Yassine Ouamer <yassine.ouamer@proton.me>
Reply-To: yassine.ouamer@proton.me
Content-Transfer-Encoding: 7bit

From: Yassine Ouamer <yassine.ouamer@proton.me>

A device whose own report descriptor the HID core refuses (for instance
one with a report size over 256 bits) has no reports until a HID-BPF
report descriptor fixup is attached and the device is probed again. If
the struct_ops carrying the fixup also has a hid_device_event hook,
hid_bpf_allocate_event_data() runs when it is attached, before that
probe, finds no report, and kzalloc(0) returns ZERO_SIZE_PTR. When the
probe then connects the device, hid_bpf_connect_device() sees a
non-NULL device_data, takes it as already allocated and keeps it, so
the first input report is copied to ZERO_SIZE_PTR:

  BUG: kernel NULL pointer dereference, address: 0000000000000010
  #PF: supervisor write access in kernel mode
  RIP: 0010:memcpy_orig+0xcd/0x140
  Call Trace:
   dispatch_hid_bpf_device_event
   __hid_input_report
   hid_safe_input_report
   uhid_char_write

Seen with the Apple Siri Remote (4th generation, 004C:0316) over
Bluetooth LE, whose report descriptor declares a single 1664-bit
report, and a HID-BPF program replacing it: the machine had to be
rebooted, bluetoothd being stuck in D state.

Allocate nothing while the device has no reports: device_data stays
NULL, which dispatch_hid_bpf_device_event() already takes as no buffer
yet, and hid_bpf_connect_device() allocates it once the fixed report
descriptor has been parsed.

The bug was found while writing a HID-BPF program for that device; the
analysis, this change and its commit message were written with an AI
coding assistant (Claude, by Anthropic).

Fixes: 658ee5a64fcf ("HID: bpf: allocate data memory for device_event BPF programs")
Cc: stable@vger.kernel.org
Signed-off-by: Yassine Ouamer <yassine.ouamer@proton.me>
---
 drivers/hid/bpf/hid_bpf_dispatch.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/hid/bpf/hid_bpf_dispatch.c b/drivers/hid/bpf/hid_bpf_dispatch.c
index 6b467c74601c..714014560fb8 100644
--- a/drivers/hid/bpf/hid_bpf_dispatch.c
+++ b/drivers/hid/bpf/hid_bpf_dispatch.c
@@ -243,6 +243,15 @@ static int __hid_bpf_allocate_data(struct hid_device *hdev, u8 **data, u32 *size
 		}
 	}
 
+	/*
+	 * A device whose own report descriptor was refused has no reports
+	 * until a report descriptor fixup makes them and the device is probed
+	 * again: nothing to allocate before, hid_bpf_connect_device() does it
+	 * then. kzalloc(0) would give ZERO_SIZE_PTR, which looks allocated.
+	 */
+	if (!max_report_len)
+		return 0;
+
 	/*
 	 * Give us a little bit of extra space and some predictability in the
 	 * buffer length we create. This way, we can tell users that they can

-- 
2.53.0



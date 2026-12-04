Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796416667;
	b=JjudLq4ZsspIx5AgLy2SGnTnGFlKD3ZSZOqCXy5nyrrPAww9Fx8FDajT0NN2HItprLNo
	 I2cXXw6LkfsA0nq01fgZX0PI+NtGr14bUrYEdbN4KuNLJvHE57gBocJEWvogjEf+84jUd
	 NIwgVuOLyqVbAE7/Qd1SvZf2L05QCP0GX/rG2A3ZuhHEpy78fsize3or/+FPXobrovDYn
	 wTKzsr8Il7lA3TO63XnCI/jyAclCfvXhLrYqe+Dqx6H7LVws9z3UuM9gglMsd3iCdv97O
	 UjKNLwfDVLpH3a+W950QEiVMmDgSr7uGGTE2DfbTVQEPLPRQbVb0hHlHxM1GdA+tbCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416667;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aK1BZl0TPBmu99OgE1F8CajRtQYFJTib9f0LIOJtB70=;
	b=iMEas5aUG6DlWyOn/oLwheE+l+sDaxZ5WzoqA3auwm9ypKwd8YT2+MGgQk6gVLImAAlL
	 VfXGYE56W0mEbWVOWjiBEj1859/sVHIFGu++m1bnp52hqhuiOSvscdRz40xOFeQRpJWoM
	 DnI83aflC1seoeyR+hGlickP1KXlauf2bMjkoAFN3ZbwuFxeyq8huZZwL6SJ0EhSp02iD
	 6sM86HfxpZKGHxrkJLQa63beBqI71UEwbKXEusmwcFA0wDj6sY96V/d7X3ZKVCrv7E40c
	 WP3nmXORlht6waPehxWVwXQwOPFusnQRgfgx4fycCAghhIbiZ+Im/jFfwi0TX1sRbkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G1P+5K9Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CAA606A32C;
	Fri,  4 Dec 2026 20:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G1P+5K9Q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796416667;
	b=KgrNfIFCLndVvHLj3PaC+T3WjHzql4x53hhhXEpedL+dT/cmEv5sJ+ytbGv8y4PzW1cd
	 Z3uoUWY5Pa5KTqw+nQSeimQWpBkVxq9CKxOQ+6qatTx8rk5bnAzcUqI/Qy6q76r/4hvLT
	 kpAcn3+nw5PNH2broIqQknNY7VdTqhGsoVhdIpq+L3HxAy+6m6QK8QaOLsQ5Vrw1gFNnX
	 MgK+roCrXddie7SAmkKwH/rmhWeeEtUR9shrqFp+kIOQva6py/+/J9r1FAQCJO6ozVWa+
	 +Y80bNVYhxoydzk52lmKpirytjbXsLY2070ra6HPSa2yo9Gn6oQDU3BVWJouFrXy2xA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796416667;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aK1BZl0TPBmu99OgE1F8CajRtQYFJTib9f0LIOJtB70=;
	b=qN541hKNA9QCnFod+oq8z/WwwsPXc2EN8vQcjVm3p63dP15czTUrV9/DM0u2oMN0asK6
	 n6IfkJw61Y83YOgOIR/0pdi8f32ewiVU3GOHHFnAt3+RbG1tSZiE7uB21NCV8QdsyghDQ
	 rylzqEZ2QZy4r3eLCcuPlCh9GUlObLjNf5s/g8nZ5/k14OtznS51jbhSc/qDF+5iTPUaa
	 1WKqrgOqwHp4dJl2G8TDdj//mj4JFCgKm3IFB/ZpavvxS/S0PbSYNpxjSQN1ue1hb9RAP
	 fhhoDbSdHLE8lruSqssrDMEL/EIipzlrUpavm0qiXSBKNR1QdV4JUl/2Z5AKnKMTE6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 155B81F00A06;
	Fri,  4 Dec 2026 20:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796416667;
	bh=aK1BZl0TPBmu99OgE1F8CajRtQYFJTib9f0LIOJtB70=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=G1P+5K9QBRyf3VJgFOLoKyrpyYADD5CRZaxVgLwNC9tcfxv9eEjjveKUnreGyL3pl
	 6NMqx/uK+ctZKU6Y3wEcXVKB+6yCIgqL5so1yhT1KOqx650ANsy22CaF+I37jesC4s
	 9sobvTPylXr6E51xQ0RJVnjYJkD+2SLx+8k9sQvfumlU7zJQMSyOQfn9c5wReuqeLJ
	 6ml4Z0EcJS95HVD9TjPPR3XhiwWQQcur+T+Ze2aTU6GTaQifxpDM9JH1/2co7WtWSU
	 rO3z3iSH8K0MFDMS/H1hntqJ05LNVihzzXF2k2WlaIrbBrVO6CACmCqoLBTb1w/jVG
	 KPo+zeXHZbI9g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9D7385002E;
	Fri,  4 Dec 2026 20:37:46 +0000 (UTC)
From: Yassine Ouamer via B4 Relay <devnull+yassine.ouamer.proton.me@kernel.org>
Date: Fri, 04 Dec 2026 21:36:55 +0100
Subject: [PATCH v2 1/4] HID: bpf: don't allocate an empty device event
 buffer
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
Message-Id: <20261204-hid-bpf-event-buffer-v2-1-188e8e960231@proton.me>
References: <20261204-hid-bpf-event-buffer-v2-0-188e8e960231@proton.me>
In-Reply-To: <20261204-hid-bpf-event-buffer-v2-0-188e8e960231@proton.me>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-input@vger.kernel.org, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Yassine Ouamer <yassine.ouamer@proton.me>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796416619; l=2662;
 i=yassine.ouamer@proton.me; s=20261202; h=from:subject:message-id;
 bh=2LA3Hed/OqXgXRR0pnvSAHT9Wv44SV+rWO0SseNBSdk=;
 b=i5iSs1HdyVNyL8QfT2BK6WwPa6Qy1Knr2n7CNN8X016IG19bIf7A26KHQLhwTv76lvuxSyedZ
 T4o+xznxgPNDWtG6npO3X5o51XvVykLIc0p2IliidMa47D3IeMdSMcj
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



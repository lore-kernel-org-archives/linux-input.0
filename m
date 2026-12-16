Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422544;
	b=5NoYsKSlAYir/NpUtq1eDr+yFSyer60R6CNq8Gqz3btc3wxo7skSP8isoVB+4R7EqNXI
	 4yEIvPv+SErsytqFrPriDauoQVi4+emilhQ/W1F2bZS9KdAkK4Pw1hkHt4OSU4/rJPDGV
	 /VyKBaubIyQ4Grb4WoIYB3AkKuVUIIvTTJ00Zsfz/TpxCEk3wlA1C/ItSb7boQNyyrBm0
	 ysDwwILK+hjZGiLiV6XxngROlQJG3dnFNQPVHfiRWUrFm+rNQBnLrNeqZCmVFBx7iNiPr
	 sdaHe07eIIBZBynr8KHd1E0LoFJ2tXfSDQwFRiG/Cr0t5SiyVRPts4s7ihQ7UceK+VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zEBPVzafOL7Jr1eEzDjNV9vmRKmQ9jMvvHIL7yDt+lE=;
	b=qlmwl4Py0nF+9oQpF5GIuYh+WKO45LrHK5AIIx0Ka/MlFMQqoj5T0excrfA8ujVLEfYb
	 nXbwwz5+syea02XEGBynLEd/VEf2JM9XHN416b7O+YxlK/r9UKf6YwNOTRet+JGVXDoyP
	 DZWSIxNHoAD6ZsJmiHs6DIzdZ3WEZ/GlAoN0KClGeqJMiDyEL25i92Spy3YcIfBUTBcG7
	 8LYeYrKkVbTiacL6Ri7EypyGfJgDC5HHyt/qiRgnIsXdoXOp+43vuyE46Pg8OIRvHFJer
	 myHuiF/ZE5dZ5kCijNbyaDOKEAUinuQSe4h4f8YKHHMaOf3OHnRkLfVc0gER2r099zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdc7xuKh;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E370606A336
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 12:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E370606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdc7xuKh
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b8ae479cfdso15303601fa.1
        for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 04:02:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797422542; x=1798027342; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zEBPVzafOL7Jr1eEzDjNV9vmRKmQ9jMvvHIL7yDt+lE=;
        b=qdc7xuKh/OJMIto+tdEdiCRZs70ojfyXMvcgXfG5RNO3RD7Vfy7bZ+4EVKdglxDAZT
         Ro7SB3BSJSWOb5deeQwyBzGiX/9F1wjrxrSpHj+VgNNp4hfMjo4slgrCy4V1+q7xftm5
         6T1Xv/Dlum1Cpfrg28xBCNmSX602vEV79Ofb9NxhrR2A6rYIq+GpjzVdaUBhu6OL4Gc4
         YB8pfnAnLGyMt3XJdp5HQ1/T3ztd5KV5q32Q69BI0iJq1Id8ZxKPk6nFlAmn4NNbUEnx
         hB8yww323VGxBgZVJXvOSwejf43dl0r0FqoVUorOLz3NtwA7n+cwP7kjcwAhmI4DP7Et
         MSHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422542; x=1798027342;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zEBPVzafOL7Jr1eEzDjNV9vmRKmQ9jMvvHIL7yDt+lE=;
        b=pzCEr8G9XaZxJzF49nvGnhQ2T4HRuKJ4jsL/2jNiX/LmGowAziLmal/FkdEWS+E3JJ
         /nAL2tn04MNVm85btF7qHIla8v8vddzuHx8JS0WOxrifpZNtVXMRtjByjdO6k69MuA1O
         CXNNMm4bXFZnyLJcC66ZYPcg+5006RjxyYa2Dz5aA+r1726MEhIq7ga12ZGR51+ceBAE
         I/l+GPGxzZBNfGtdAGgu/UeS9Wz41UG7qhmzNF0Bdk0vyKDCe1MtbbgfyJ/Hax7TRFOM
         gRlIswxBLl8ctqtd5lrY0465Yr/I3Kt8fgWw6UU0pTXQidm89qst5oXgk0T2yMRYl1b+
         IzDw==
X-Forwarded-Encrypted: i=1; AL+hErEc3xVRR1E3AzWnpMLmUw/O5lFW4X15759FxpyMS4X86Kwr88+j7o5dHxwPN9+2smjT2MLNUfzki4Oy9w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFuJzdoLpcYJGh5cHJLrXlPip3JPXj3G+0jwb3vZuDDJROT/e/f
	Hw0ydEaP7LlNmFeMTJh0zQ5X+weaZ+SdZQusROxAc1iei1OCKZ4HS8Kd
X-Gm-Gg: AZFdTZeyfHRK1Kg+S8s8NfAuCFKfQRZYLOyWZ0RGvAWIEvjIvCdFPpGxm6gj2CivIAD
	RBP2endM1Shk8eZs8P6QY4lNaMPR1L20e8V9YU6Z6OYtdT4gSqCqF4+OdEeQt4M9HKFa3VJKmnZ
	Ts49ct68/vk2NHz47duW4zaRnt5u6RTOfLZcYnGvhvwYC7mKncFQdGq48Ju9SS17KkrITugu3po
	1thIh518mvGZC4rj48IQFXZTyWFp+QOKn3KjXI394vx0WgERqVy6HP1gWSmXyhbmUJUrfUosMw3
	GT5kvkqZIbCukk5Lb/DNoPu6Y//IuddFXkmwGxd/yLamaGHxkzP1YAV+IVTJVz0OtU12X5abg3g
	dIae+wpdcxts99gIwzjTvWp9dhZTFJxo4Ggd8cAY66Ry6gtyGF/92iSqhmtdhKMUB3AIY8bbeRt
	TardD9LC/8lW/MeXNf+dOanebDeu5uLBotrCJmj2Hf/cIREmiUnspEqoIalJRG8yVsc1/vVB+wE
	OFeodAqpRnWC03Hel7EvjFJyE1uyP9sIn82NsLcYJ1DHHLdpgWrGwceKIEKTn74EIUzN0UpcKGA
	oh3Q5ER/k0WfJ3byIGUe8egsnww=
X-Received: by 2002:a05:6512:3b83:b0:5c5:53ff:d809 with SMTP id 2adb3069b0e04-5c553ffd962mr152560e87.28.1797422541784;
        Wed, 16 Dec 2026 04:02:21 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm5247965f8f.35.2026.12.16.04.02.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:02:21 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: =?UTF-8?q?Jose=20Villase=C3=B1or=20Montfort?= <pepemontfort@gmail.com>,
	Alec Hall <signshop.alec@gmail.com>,
	=?UTF-8?q?Jos=C3=A9=20Exp=C3=B3sito?= <jose.exposito89@gmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] HID: magicmouse: avoid NULL deref in raw_event without an input device
Date: Wed, 16 Dec 2026 13:02:11 +0100
Message-ID: <20261216120211.549467-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Jose Villaseñor Montfort <pepemontfort@gmail.com>

__magicmouse_raw_event() dereferences msc->input (input->id.product, and
through magicmouse_emit_touch() and magicmouse_emit_buttons()) without
checking it for NULL. msc->input is only set by ->input_mapping when
hid-input creates an input device, and magicmouse_probe() clears it
again when the HID core did not claim one.

magicmouse_probe() has an "input not registered" check that fails the
probe when msc->input is NULL, but the USB Magic Mouse 2 / Magic
Trackpad 2 path returns 0 before reaching it. Real hardware ends up in
that state: a USB Magic Trackpad 2 exposes four HID interfaces and only
the first two register an input, and a USB-C Magic Trackpad (05ac:0324)
exposes three with the same split. The remaining interfaces are
vendor-defined, are claimed as hiddev/hidraw only, and stay bound to
this driver with msc->input == NULL.

->raw_event is called for every incoming report whose report ID is
declared in the descriptor, before hid_report_raw_event() and regardless
of HID_CLAIMED_INPUT. A report in that state with one of the IDs the
driver parses (0x02, 0x12, 0x28, 0x29, 0x31, or a 0xf7 double report
wrapping them) that passes the size checks dereferences a NULL pointer.
A device that binds this driver by presenting an Apple USB VID/PID, with
a report descriptor that does not produce an input device, reaches it
with a single report. Emulated with uhid (BUS_USB, 05ac:0265, one
vendor-defined collection declaring report 0x02, then a 12-byte report
0x02):

  KASAN: null-ptr-deref in range [0x0000000000000018-0x000000000000001f]
  RIP: 0010:__magicmouse_raw_event.isra.0+0x1f1/0xf20
  Call Trace:
   __hid_input_report.constprop.0
   uhid_char_write
   vfs_write
   ksys_write
   do_syscall_64

The ->event half of the same problem was fixed by commit 5b66b65cfd6f
("HID: magicmouse: fix null pointer dereference in magicmouse_event()").

Bail out of ->raw_event when msc->input is NULL and leave the report to
the generic HID paths, which is what those interfaces get today.
Rejecting the bind in magicmouse_probe() instead would unbind interfaces
that a healthy device legitimately exposes and drop their hidraw nodes.

Fixes: 0b91b4e4dae6 ("HID: magicmouse: Report battery level over USB")
Suggested-by: Alec Hall <signshop.alec@gmail.com>
Link: https://lore.kernel.org/linux-input/20260714102540.3EB2E1F000E9@smtp.kernel.org/
Link: https://lore.kernel.org/linux-input/20260728072554.47069-1-signshop.alec@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Jose Villaseñor Montfort <pepemontfort@gmail.com>
Reviewed-by: Alec Hall <signshop.alec@gmail.com>
Tested-by: Alec Hall <signshop.alec@gmail.com>
[ignacio: rebased onto __magicmouse_raw_event(), dropped the ->event
 hunk already fixed by 5b66b65cfd6f, reworded the changelog accordingly]
Signed-off-by: Ignacio Gallegos Sánchez <igallaecus@gmail.com>
---
This is a resend of José's v2, which collected Reviewed-by and Tested-by
from Alec but was not applied:

  v2: https://lore.kernel.org/all/20260728184059.688513-1-pepemontfort@gmail.com/
  v1: https://lore.kernel.org/linux-input/20260715195853.1302765-1-pepemontfort@gmail.com/

What went in since v2, all in for-7.4/upstream-fixes:
- db8d634128d2 ("HID: magicmouse: prevent unbounded recursion in
  magicmouse_raw_event()") moved the body into __magicmouse_raw_event().
- 0af3b8970568 ("HID: magicmouse: do not keep a stale msc->input if no
  input is claimed") sets msc->input to NULL when the core claimed no
  input. As José explained in the v2 thread, it relies on the NULL checks
  this patch adds; on its own it turns a dangling pointer into a NULL one.
- 5b66b65cfd6f ("HID: magicmouse: fix null pointer dereference in
  magicmouse_event()") added the guard to ->event (syzbot report), which
  was the other half of v2.
- 348597b22005 ("HID: magicmouse: disable the multitouch work on
  removal"), unrelated, touches the same file.

The ->raw_event half is still missing in for-7.4/upstream-fixes and in
for-next as of today.

Changes in v3:
- Rebased onto for-7.4/upstream-fixes. The guard sits in
  __magicmouse_raw_event(), above the size check; code and comment are
  unchanged from v2.
- Dropped the magicmouse_event() hunk, already fixed by 5b66b65cfd6f.
- Changelog limited to ->raw_event, with the oops from the reproducer
  below. No other code change.

José: I am resending this with your authorship and Signed-off-by
because it looked ready and stalled. If you would rather send it
yourself, or want anything changed, say so and I will step back.

Alec: I kept your Reviewed-by and Tested-by because the guard is the
same code, in the same place, that you tested on top of the recursion
fix (__magicmouse_raw_event(), above the size check). The ->event hunk
you also tested is gone because it is already upstream. If you would
rather re-review or re-test v3, tell me and I will drop the tags.

Testing done for v3 (not on real hardware):
- QEMU/KVM guest (virtme-ng), kernel built from for-7.4/upstream-fixes
  (base below) with KASAN, HID_MAGICMOUSE=y, UHID=y, HIDRAW=y.
- uhid device on BUS_USB as 05ac:0265 (Magic Trackpad 2) with a single
  vendor-defined application collection declaring report 0x02, so no
  input device is created and the driver stays bound through the early
  return in magicmouse_probe(); then one 12-byte report 0x02. Same with
  05ac:0269 (Magic Mouse 2), report 0x12, 8 bytes.
- Without the patch: the KASAN null-ptr-deref quoted above in
  __magicmouse_raw_event(), for both IDs.
- With the patch: no splat, the device stays bound to hid-magicmouse,
  and each report is read back intact from its hidraw node.
- The real-hardware testing is Alec's on v2 (Magic Trackpad 2,
  05ac:0265, USB and Bluetooth, on 7.1.5 with the recursion fix applied),
  not repeated on this base.

The uhid/QEMU reproducer was prepared with an AI coding assistant. I
have read the patch and understand what it does.

Stable: in trees without db8d634128d2 the same two-line guard goes into
magicmouse_raw_event() instead.

 drivers/hid/hid-magicmouse.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/hid/hid-magicmouse.c b/drivers/hid/hid-magicmouse.c
index 0448cb2d0711..5073458d695c 100644
--- a/drivers/hid/hid-magicmouse.c
+++ b/drivers/hid/hid-magicmouse.c
@@ -390,6 +390,14 @@ static int __magicmouse_raw_event(struct hid_device *hdev,
 	struct input_dev *input = msc->input;
 	int x = 0, y = 0, ii, clicks = 0, npoints;
 
+	/*
+	 * This driver also binds interfaces that hid-input does not create an
+	 * input device for, so msc->input can legitimately be NULL here. Leave
+	 * their reports to the generic HID paths instead of dereferencing it.
+	 */
+	if (!input)
+		return 0;
+
 	/* Protect against zero sized recursive calls from DOUBLE_REPORT_ID */
 	if (size < 1)
 		return 0;

base-commit: ef8cb92017fa37aa882a1f02394b8b2e88a5ac4a
-- 
2.56.1


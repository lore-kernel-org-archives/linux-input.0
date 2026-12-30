Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798619697;
	b=4dSUrzHqFvxM70cY+HuFhPHkmQHsgiTexS/0Om3yfdMsOH2y266o08nTaFEbXvrIjsDD
	 hnGpJmiQhxlFAB0picpYI74k6v3ozk3/kDpG0ka9MdJNCZG5hr2r7TNnLF9vFW11bPUWj
	 jpquRmNuwNEFWQf00OjHRtFQTxvSyGH+KNq2mM9YVGKbG782sWjEHoL9rigH7582skclp
	 uBqH1gX+qkoA0s2DhHUnVIMWaFp09IovQsTqv+X1xm22CbF3tFdBXj6m6uz3/d/oyzrEU
	 HDznKH37+pc+iKIEkdEvz6Il8+28gMZHBWH58DP1BiM5iywzBPKyY9W9NtOq8b3kbcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619697;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=igjz2msV4CDcov2+k8Q19ZL/gw1ZxK1EzDXjqV6VHS4=;
	b=H/Qc5SzchihBj0RbjEn9cmvkpnupe7VLP8iEFjY9XxH4IXJUSpiS+/HuNlq7S151jDMm
	 +6qUT0DxGS5bplhh059A05XxaR+fFEpi5i11LhI3ZUnqXa3aunXTmbnMUHqwWHDLM+xIz
	 I9A+T7OW1uzO6Qu2JhQcr30F+2UYqrdyM6svuSSRtiMgrr82fYgwJej8oxv92iaIOesdY
	 2EqZYKvbdvlSpKCY+ae2i5O/uEp6b6ztKEcAd4WLhoLuoRsm5wH9KwiSRE6HmQO0A8FLF
	 khBmy3Y8eiaVvPcFnR4YsgsU4KG7Eynh92m5nxynaNeuxuQecT8wDz1Tj+6dErD6gYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GU7Qt6qp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5190C606A68F
	for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 08:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GU7Qt6qp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798619696;
	b=iisbHEBSDdRxelm/N580S5wsNCVYY3CKNYZyfZDJNgkLwVWKLciBG/bHSjTY2PXVOpLb
	 lXxdogxD5zSFiKtCD9q4vSOgdMCW2N3QY9zW8fJbwJZXfT82GHGxImTGtNKcMq2M/RHxv
	 0V8xET08mXZ4cFsMcKTaqYtqEvzsIpljTzQJ/LX6+5T/JRH/7/ijKGJhD1sNUl7otBEeE
	 MOdGDTP4/a+v6jKIu6Yhz+W95kLqMzj/gLW05TE2Wmw4XIb6xnTSt50OR1qZam4ZDppqK
	 dH6SVpHG5lfdcHfSDPYzxn/n8dfF7uoQqk91FUgJs41rnLGOrti0ds4jmLedaKNs9HA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798619696;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=igjz2msV4CDcov2+k8Q19ZL/gw1ZxK1EzDXjqV6VHS4=;
	b=plQGlrrzwudahuY6iQt9W0kpoEyMsiHbvB0ilvMnLoQ3tA0WfVCyCpUBHhICvzwpMmZC
	 JJ9+FlEvJVGn2eROWj2wvr3OaPttBH/GfV/5WuX8wrM2+dcQWy6ABYvqlVGZD2vEYcqBx
	 8VGe2y7k+ytjkIkBrQP7PP6RnEZLLFdSlpIfug3F/Qs4hyYCG/UNaAS/8//l31mmLV0y7
	 UgYVIUTfYy0WaEj4kGRKscqSufrhYiYYiGCx6a1gjniWeGlkAv0oX2UKSW1N7JfOuMIK4
	 iAiOQvXxJVbiCamE6jPXOfUwoKt1QqeiQ+6Pj/GnkdIhYvMSWjqEQKBy79yHVUbasfQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3298B1F000DC;
	Wed, 30 Dec 2026 08:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619696;
	bh=igjz2msV4CDcov2+k8Q19ZL/gw1ZxK1EzDXjqV6VHS4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GU7Qt6qp/u/bHpH0A0N63IFyX8VYVfjKleJ9y3s8zVfSY0Yluoo0p7mPmYwSzDSOR
	 v0R9Ppn8tf+bCAuyxqhluy5u2IhH6BCUGVjSX6/4hlUG16RGSEL5X+muFtzwaRoiyc
	 h+gEEmVIrBnw1wnDDvwQt+JpbmKDFKYR7w4b7jW3fCHuN76Bqsc4u07lsN86g0z2ls
	 WiUtMGnJjN6c28w8n7V0ziIRg0dPpkoRu6eIdsHXMnfJ/krSguvrp5sIx3o9xqt1w2
	 OAxW+T+wayqSzUN5rLVVi3YAbrUCbbh53ReM5ViwwAjQNpZ34GJudU+46tx3H/jdL5
	 YEJ9DG2kv8G8w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B507858A60;
	Wed, 30 Dec 2026 08:34:55 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 16:34:56 +0800
Subject: [PATCH v2 2/2] Input: stmpe-keypad - ignore key data outside the
 keymap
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
Message-Id: <20261230-stmpe-keypad-keymap-v2-2-6ffdc4d740d6@gmail.com>
References: <20261230-stmpe-keypad-keymap-v2-0-6ffdc4d740d6@gmail.com>
In-Reply-To: <20261230-stmpe-keypad-keymap-v2-0-6ffdc4d740d6@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 linux-arm-kernel@lists.infradead.org, Maoyi Xie <maoyixie.tju@gmail.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 linux-stm32@st-md-mailman.stormreply.com, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798619694; l=1379;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=3Xwa+qfEMI7jtnnLEIfZ/hYN00yWmv+QUlllyU89GFQ=;
 b=YhPiALIfymXGNQmhdXcWxUklIeAaoYPMD4hxPmosu2k2GeprVMmqe6HJMgnO2934S38fgryH6
 V6eJs9QIq9OCY9qH0uZff1K5i7+CZmAXw43QLEPiLnTiUTgbas3Wed3
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

If the keypad controller reports a key in row 12, 13 or 14, the
interrupt handler reads past the end of keypad->keymap[]. The value
read there can show up as a key event that did not happen. A faulty
chip or a corrupted bus read can give such a row.

The handler skips only row 15 (no key). Rows 12 to 14 give scan codes
96 to 119, and the keymap has 96 entries.

Skip key data whose scan code is outside the keymap.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 76f10845318b ("input: Add STMPE keypad driver")
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/input/keyboard/stmpe-keypad.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/input/keyboard/stmpe-keypad.c b/drivers/input/keyboard/stmpe-keypad.c
index 70ef4a5813a2..617c9f6adaa3 100644
--- a/drivers/input/keyboard/stmpe-keypad.c
+++ b/drivers/input/keyboard/stmpe-keypad.c
@@ -184,6 +184,9 @@ static irqreturn_t stmpe_keypad_irq(int irq, void *dev)
 			== STMPE_KPC_DATA_NOKEY_MASK)
 			continue;
 
+		if (code >= STMPE_KEYPAD_KEYMAP_MAX_SIZE)
+			continue;
+
 		input_event(input, EV_MSC, MSC_SCAN, code);
 		input_report_key(input, keypad->keymap[code], !up);
 		input_sync(input);

-- 
2.34.1



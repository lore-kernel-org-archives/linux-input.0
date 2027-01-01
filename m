Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798783766;
	b=QUY34e8pICnUvzZi8krE+/Mr6ISru2BaHMe8/hw1E5ddvNgZLNQzqugh5su3WmZncsaC
	 duycZ5ZHYi7wlm06RXDRNaA5TFX2A9D91czCUbuqLKGpzj67opQ1NucWIeSX5UD10eMcK
	 T3v2ApvVXJXmeIcZl31Fy2ulRNhwFvu8DzKzqY+yYVY7UuK50WENiiV6Lru6KZqZ+xGaT
	 PJVBHPiZVa6rEMG7sNfAuCVSZSiypi2m3cCLK3+vP1Ded7B7FLOe/wSXdvGCwRPZ7E8lD
	 /mt/D/M9copT5MqHCARYbtj2ucLLvU9KFQO5IngeQ877DP75y0aNTtAzku3NdZWgpUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798783766;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4cB6DB78a3hFymgpUigZJ9WeQFHsCqRQ5QgnsOSoelo=;
	b=gHhyfRD7GaJ5Nb7y7WtX2Jdy+mIQ3W3XMn1RKUt19DC0L0nPVSEoe983DC/I4hCqs7Te
	 EJSFl2dnGe1au4IGigDddcwO1kL2Iw508eWLpIvaJU/aAwhiPtylTxTW5hlYgxZW+V6OO
	 KlPA1RZvWXqh5W8mlrDx/cUvAg6go7p1z0jOksYaxRtHcpzWeOU+xBcppC3REm3cmStlv
	 3xL/R6ZouiiPKg37scstRxQQwij8HErU1kdbsEqj/PCC0pg6gGpc4hivmEuZanjzO+E0H
	 +g8puaAK3oLf1gdFfi86x5AlGoiL9ZCwsxFnxoml/H/AQnSQA/ODPU+OpXVamY5ZPvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZFbDVK4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DACB606A685
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 06:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZFbDVK4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798783765;
	b=MkQ1NC4PUoBcrYHE5mkxZnBpEQcbWec6D1F3EcMlVGastsPnIgSOYScZIpNgJZF5BfLp
	 zadTlUgHSHCEzaob3ROeSuvji6p1rinahbiulsskl4qUlj5u8LoByk3YSw5l6ZuEtolx6
	 B8Sb0u1+USmODaEWo0ysEKkDXObAebZV1JQc0XBSmnUmeoWlji2Kkjg5H1O7L6AWdeiVl
	 auJbI/OwpsLbfP02eLD0lDnmaO0m4BvWwC5hafmykfOHgPGsmu+vjKGVyLo64C0liLdGI
	 +UgljfkJSkmWbZb/Rton+F+p3ff9nO3kJlF3C63Y2vqRqXZTXd/1mLg2Y6QGsG8FTlQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798783765;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4cB6DB78a3hFymgpUigZJ9WeQFHsCqRQ5QgnsOSoelo=;
	b=Bxmf8IxjChLFSf6MTUO6aQ8kH1WVPUGyHoBU865pkwao4mRj16fWkbZJvNjDyGXOTGyb
	 Lnxw759zVSNyXzLLQSjAhERrjUBgQq5RhNwZnBQc0jjPKx2aYrcjMRKJU3beLLrVykhIs
	 Q4J7qpq8xabPQp17Hka6FHHXFjg0T9RJztXajiEsibUk3CW1WKl0y6jE77EULCNK2GCZq
	 Y/uvINt5OuL9Q+3mwl/L+kXPtoOIEDAYqnunB+Lgz/uuYPruHvrpDiDjEldpVIDPU8JXv
	 5VsORgJTT/btgZxG8BMxAAXASdX3DAl59YQrIyTgYhsMxnm1pWknVqPIMn3RDb9spcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6B9AD1F000D0;
	Fri,  1 Jan 2027 06:09:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798783765;
	bh=4cB6DB78a3hFymgpUigZJ9WeQFHsCqRQ5QgnsOSoelo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZZFbDVK475hlN6XZG9/o3Q7XBD0WFpOWhk9EThIAHnfKdvTMObZTcM9+IXh/Ok6h4
	 8NOZ3/cwBBGVpF0CGBF9jOe+TFDDimcTFul7kUr/fDqfezrYVyUe+1cXc2fPECtfRj
	 SroB3HUlv5QFjlyd8WsTKXGc6EXhZ9/ssdtSxDB8r/zPujknzYCXLyoJMEDMH2cvl/
	 ZXBToTWVbX5PWAy7jTDECxJrjCXKSOFsxPhGnnWBBLe8jT+npoNgxUdFcuxZBc3Bai
	 CFAHQZxa8P9mz7wcbSIC9tJiG5zo7ATsJy4w0fM0MaaGV9b+yHUC6JyVbDQ77BeZWH
	 txI8aGIZ37ufQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EF3C054FE6;
	Fri,  1 Jan 2027 06:09:24 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 14:09:25 +0800
Subject: [PATCH v3 2/2] Input: stmpe-keypad - ignore key data outside the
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
Message-Id: <20270101-stmpe-keypad-keymap-v3-2-62ca78e3e65d@gmail.com>
References: <20270101-stmpe-keypad-keymap-v3-0-62ca78e3e65d@gmail.com>
In-Reply-To: <20270101-stmpe-keypad-keymap-v3-0-62ca78e3e65d@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Maoyi Xie <maoyixie.tju@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798783763; l=1379;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=VYy6FKGzxJQm+gBZBv/7rVJe3kLN1e+tJDgjEaOxz4E=;
 b=9mm7dBfJbqVQCuKFDvmnU4QnkxtnPoqncUYP5QH61Ri8GozgY40N+8EL4hhIi2u+Q174ekwl5
 T4PYlzRzt84A8iHwU2/d9ei3ymBuQnui0HDxtYD366NZrRdWHDK3JIv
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
index f58438bc77ec..3ed53ff85dee 100644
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



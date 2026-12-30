Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798619696;
	b=mqXDa4BA2MXRtFBSU8j4V1HWuY/gRyUHFLuqUhzTTSvLyrzdDXNKsgGe1NFqO2dfUAi8
	 Jg6XVsir4pqnWeEbYSaD4yuoId4w0Z5MiYxsHX3Jb2VMlnvz7GIfbw23AzBl6fCYEmMp6
	 iIA10kBkhB92YomAaiDrWoL0fC7EByIMMng39zuHumNBCDa+k0Xk0QAu1jjqpzy+/f9/f
	 D7GodmXHGni3TFg1NKgGj99Lcx23HQTjqeURrTdEDubfcqjDDbwB14QB2MVhUFFvgBOnA
	 5fr5+wR+Ws61CKTJuPTpe1Vfxx2RMGOsC2MNvtAn/KB0m0ES1NxuQ8zV+OH9lMoCe4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619696;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w2sCPNEH7rcWrwknjr0c1G385grTeG/FN1ASQevQ6l0=;
	b=MnNc/jV48vGU9oRHQQFHowtNPUvnDUyJ5GQ2TUm6OEDfAl9Nr/hZS6fmqT3KCCS7Ozbv
	 GlpdYh5qmLyhevGMLoYpWO7RCf1GwmbDIa7M1Zo6pc+vijHfmG2kdyRtnFhVE8zFUYV6m
	 /2k40xSy/qIcINRT4Upl4paeuOSfZZmFkKJeh6YJs/pHzHx/lEOZ0/CK6upvfUKvpAfB1
	 TKua/qhKwLMHOoH7znmhTECqYCsny+vyeU4YclpBAE0zlZ+Sdsj2bEWTTQyl5CLa8Ydls
	 Ko8vm/e/Uj6GAoKgoEPRnAKBch8vrKeOq/dpLhPsJjcSlYYm9Cndqtw2+KLcLCHSyHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INhAvt79;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C342606A68A
	for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 08:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INhAvt79
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798619696;
	b=hz4p37amFiwLqbZnN08sB7CvL5zC7+wLyBxf0NVsADg8wCytfk0BH8WktHuFJoDXZSmv
	 L6KR/cO9crXbpHpwZm39z3R2vQM1Xhtf/Zldc9w7f1Q1BVfBnk5skynMnBewtKWaW9/DM
	 55L/s38vZC0RrudivA+vM/pOcGEMwjjPjsNG+44uws1BHuCxibmyhPZLZExtb7fEgn9Sn
	 P3kbid3swy+s5ojEtVQ63jsh5vXtw9sUhLxV4Kz58t2tWIhtL/ZYVCiyfNgHBg4pJ+K78
	 pXeeD5XC5wXgx7WwozcM6gbYCH0HL6oSHB0M4SngK8FJq9YsOHxflEh+mSlz1UpWWtA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798619696;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w2sCPNEH7rcWrwknjr0c1G385grTeG/FN1ASQevQ6l0=;
	b=oRklnUs6rroXZuOmsHmhC7eDCKrRYU3vyOHwKcE40I1RePCcJY1kT0+XEjn/ZeWpcpYm
	 +Ooh7NDZvqCdFPmEV+NCCPbEFCQi/vaSRuQ+gS7mKr3jJSJcypuThtLOlB1OW9Kl/sTfh
	 Jh4HudSUgPVsQL+AbvUIG0uvmmdTnu0fWdPhxREzi3Cy0tD16f/o8DPGlkCt+Ww2MvUul
	 o0l4dZPlEAZ7mldSaba3TlYGCGeH5neqgkU7C5RmW6aGrX5jIbjNlncexPm9lf93WC3CY
	 M3pBqYGtP1n5kvSjIebCzz//YBtNwtfRxr1o89DlbrbHjyv/rbh0kulOMDlU0ZT53LA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC6271F000DE;
	Wed, 30 Dec 2026 08:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619696;
	bh=w2sCPNEH7rcWrwknjr0c1G385grTeG/FN1ASQevQ6l0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=INhAvt795r+pBj1a9y0sUpBK789AXgcH8BzaS09HarGI4CHPtefsS73lw8Nfvm6za
	 H5tTMaGuU6ts8JncyhDhxXRtnVmzcfocwNXhnMjzTlhzDFs8R5Y8DTa8OiPZv47IrZ
	 HXdzv8aGCmINaJSxQ/sVaUElo+mpyDC6sWwkLW9YdmyTN4SdmiR0nzGYkRBHRwHCB3
	 sy5XY1LjmxWgi3Ldq0hX50yh+OQhV+ir8GX39IEdMqE7YouZempYJBKgJsCpnqn6L8
	 q+Wc0EX+ZnO5MT2krfWMH2yaodetGv2sNkjJmZUIN5A4Gl38E0kBDQ0SOI5eZRP5UP
	 dwiL/G+WLF99Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7A0F358A5D;
	Wed, 30 Dec 2026 08:34:55 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 16:34:55 +0800
Subject: [PATCH v2 1/2] Input: stmpe-keypad - size the keymap for 12 rows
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
Message-Id: <20261230-stmpe-keypad-keymap-v2-1-6ffdc4d740d6@gmail.com>
References: <20261230-stmpe-keypad-keymap-v2-0-6ffdc4d740d6@gmail.com>
In-Reply-To: <20261230-stmpe-keypad-keymap-v2-0-6ffdc4d740d6@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 linux-arm-kernel@lists.infradead.org, Maoyi Xie <maoyixie.tju@gmail.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 linux-stm32@st-md-mailman.stormreply.com, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798619694; l=1690;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=SYdALsdBABWtMws/a90QnAAF0TIM7dOpINp8ogA/KBo=;
 b=RW+KrOZq/HRb2iyUOHTeDhsbqOFB2BTw/+VytbZPp/wXvDdkX6dS5Kkzqqc8pulYq8wEb7w1A
 5eNPaG9Bi8BDiG/DcssJ4gwAWUTnQHqTRPCmUHWMeTz+X/Jh4CL1CJP
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

STMPE2401 and STMPE2403 support 12 rows, but keypad->keymap[] has room
for 8. If the device tree has keys in rows 8 to 11,
matrix_keypad_build_keymap() writes them past the end of the array at
probe.

Size the keymap for 12 rows, and reject a larger matrix.

Reproduced in a userspace harness under AddressSanitizer. Not tested
on hardware.

Fixes: a4164863e150 ("Input: stmpe - enforce device tree only mode")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/20260804151530.8D0881F000E9@smtp.kernel.org/
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/input/keyboard/stmpe-keypad.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/input/keyboard/stmpe-keypad.c b/drivers/input/keyboard/stmpe-keypad.c
index c295caeecfe0..70ef4a5813a2 100644
--- a/drivers/input/keyboard/stmpe-keypad.c
+++ b/drivers/input/keyboard/stmpe-keypad.c
@@ -43,7 +43,7 @@
 #define STMPE_KEYPAD_MAX_DEBOUNCE	127
 #define STMPE_KEYPAD_MAX_SCAN_COUNT	15
 
-#define STMPE_KEYPAD_MAX_ROWS		8
+#define STMPE_KEYPAD_MAX_ROWS		12
 #define STMPE_KEYPAD_MAX_COLS		8
 #define STMPE_KEYPAD_ROW_SHIFT		3
 #define STMPE_KEYPAD_KEYMAP_MAX_SIZE \
@@ -365,6 +365,11 @@ static int stmpe_keypad_probe(struct platform_device *pdev)
 	if (error)
 		return error;
 
+	if (rows > STMPE_KEYPAD_MAX_ROWS || cols > STMPE_KEYPAD_MAX_COLS) {
+		dev_err(&pdev->dev, "invalid matrix size %ux%u\n", rows, cols);
+		return -EINVAL;
+	}
+
 	error = matrix_keypad_build_keymap(NULL, NULL, rows, cols,
 					   keypad->keymap, input);
 	if (error)

-- 
2.34.1



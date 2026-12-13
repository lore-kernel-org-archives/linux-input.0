Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150862;
	b=kClnUm9L7javnlSo5sZIj6vXqbwdMZAUMUlpzTZl1dt0/Yl/EFwres0npgzgrK0WJ/nQ
	 Mxy6eOoWyKlihZLJhT3XtJ3dDqIcD+yXr4fpggVPtAVOVkz2dGSLBtEeuzba+mt2KjPhl
	 qIHpmABWbx8yB8jnWzwSkJ12SQJmHdcqUPXBPDZxmn2bAwg5b6TUMwa+/U4i5l0wkNyyK
	 xRrvJtpUwh0JjHUZRb7R39aLmuwz77DvBKdmaOvRrfxZEL8NS4O4lVssxHB8Ufd4Km06O
	 av2/E7gioLb1U6sYCFxnBQZhtK91CsApxeauoIVv80l2U3u5TV5gx3qmCDTW4aUJj0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150862;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2SwFxMSCeHIWCFd4y3cop0dECvcJqL/gjz1oS5+OMNI=;
	b=Pqan85wHUvlkt03E+Oo/0icBoWM5mg+9VjCBlTJTw4hyaRlo+Z+gXqGCsgr7D+h8eK9E
	 OLrsJ0Bvy6/D2kqmYoIlJE6yJZyWzPyaVZzLPWOlNEHdKZPfkEo2hgp79XSrgkz0roJjV
	 5nYFuOxkqc6snYY+rpYoL2pDvYgMv85c9y674ZuOojJjVu8Ew03GtMl0DRFrnZmc9GqfX
	 glbLlvu+f7t+G18BCo7D1vt5GtwdsgAfWH7BmZmPEajZ72mi+8Ca+Hj2vQ3G4xgSrgM+j
	 rlcx69+0y0r4xXjTydPaN9RZxWDEqP967ay+5APS7v7Wio7zOHFFAgPLnm7Tunm37lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFQaXfLu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8522C6077901;
	Sun, 13 Dec 2026 08:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFQaXfLu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150862;
	b=egF/RXWhAxz2nsivTZ4YHrKsqrVWpC68yiVIohdwO97f58ildN6R/k4klOCt98zAk22v
	 mrz3HxMtEGZ6ILfuh/tEW/PaAnt6Q2OTvhOTfrwNjXmeGvI7WKPqYsycv2iWzjgyy1Yv6
	 QJTL6nFT9fS4VXIpS7hxaaGGZ1XtSuuG9HEqzvMiswRg8C9X17ivJh3t62WsO6J5BR369
	 L3TZflzx1KLJdBkiEKKs6FkfptQRx7nQvYd8WVu1RtZByeSbRSe63O+ar1l+6PVwt+08L
	 +5BOMYylSrCqNrj1V2JvZ06ys6DQr+JXZ4y+mCOeHSIF6l9dd/cJz8TJICis2YQd6Gg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150862;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2SwFxMSCeHIWCFd4y3cop0dECvcJqL/gjz1oS5+OMNI=;
	b=ueKBCI0mpK107mvq4q/kdnCkbR4sBqjHEFuqY1zPGZgKiD4B3jCcwckfBF5bVxK+ztnv
	 Oh5dqJU8ZBoXvH6/Fkaa6rYc2egnvDi5X84xfyyjmr3CJO3Qu64+qIjWHUazDq4oR7Xiv
	 3mM8UX7BZbN7ECvoSjf+oAUFwMzJsMtyNbk79yX4kjthKW3x7S7y0PtOn6BXVczq6Yh14
	 II7sVv4MIpNNgqw9Vy2ZMPwk0uGZHspjOTiyelziAgmasTzr3/eSvr5JecZIC/utV1SKv
	 ZhXD8NLCYW6LdsEbVKkTtuQCj5Z9NFwwl9JO+G+TTYu9JgS1yIqbFZgTlq4YcXNq7Bg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1028B1F01569;
	Sun, 13 Dec 2026 08:34:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150862;
	bh=2SwFxMSCeHIWCFd4y3cop0dECvcJqL/gjz1oS5+OMNI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BFQaXfLu+4xDUtt67PSdJLVAoOHt5qBlWdwIm8qNmzX34DoiTQJgwNfnHVJmc4Kfd
	 C24jIC/OZbUFGiSF2cqV8EFcQK2usu40WlBKrGgBRGojvXEO/hE9A0wAsNkJ6EpVyt
	 f4i1Pw48VeiMxAbYyXy553J3jG0nS7g6roYv+/nrQykRFNbbHQilzJ91Pt6Vm8KDxO
	 lV9dmqfN19+xKKJp5qyK2zUIT6Q1ZshbT9i60ak5bYuNQElfs7XT1dDUt9d72fGhX7
	 nvopnyW8M1dYSqFXx4+LMCC6k2ZGcQEZFPVgbHWaX3EWE1285EPM22H6TOrameHUna
	 CFm1+RmUJw9Rg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9226F5334C;
	Sun, 13 Dec 2026 08:34:20 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:20 +0530
Subject: [PATCH 2/3] Input: mtk-pmic-keys - Tell press from release by the
 interrupt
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
Message-Id: <20261213-aries-keys-v1-2-1ba26a95e838@yahoo.com>
References: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com>
In-Reply-To: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Chen Zhong <chen.zhong@mediatek.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150858; l=1599;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=2qgfb/up7q3jxQpMeiff6R42qLPLYEwYo7XVu6lQ+xM=;
 b=DG8ZqrUn89f4z3W0IRcVdDaAc6t71Yxi0QmZ6YIYHi7z059HKku0Iy8exIidjGn9wTH3IAqzK
 bnAbxrjIcc+DvmHhsCiJOnQP9RSnNu2/4fu5zp9GxpW4/JSARB97VXd
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

With separate press and release interrupts, the interrupt already says
what happened. The debounced status read back may have changed again by
the time the threaded handler runs, which is likely on a slow bus such
as SPMI, and a quick press is then reported as two releases or two
presses.

Use the interrupt when there is a release interrupt.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/input/keyboard/mtk-pmic-keys.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/input/keyboard/mtk-pmic-keys.c b/drivers/input/keyboard/mtk-pmic-keys.c
index 6f14318f3b87..401e7143185e 100644
--- a/drivers/input/keyboard/mtk-pmic-keys.c
+++ b/drivers/input/keyboard/mtk-pmic-keys.c
@@ -207,11 +207,18 @@ static irqreturn_t mtk_pmic_keys_irq_handler_thread(int irq, void *data)
 	struct mtk_pmic_keys_info *info = data;
 	u32 key_deb, pressed;
 
-	regmap_read(info->keys->regmap, info->regs->deb_reg, &key_deb);
-
-	key_deb &= info->regs->deb_mask;
-
-	pressed = !key_deb;
+	/*
+	 * With separate press and release interrupts the interrupt tells
+	 * what happened; the debounced status may already have changed again
+	 * by the time a slow bus (SPMI) gets to read it.
+	 */
+	if (info->irq_r > 0) {
+		pressed = irq == info->irq;
+	} else {
+		regmap_read(info->keys->regmap, info->regs->deb_reg, &key_deb);
+		key_deb &= info->regs->deb_mask;
+		pressed = !key_deb;
+	}
 
 	input_report_key(info->keys->input_dev, info->keycode, pressed);
 	input_sync(info->keys->input_dev);

-- 
2.56.1



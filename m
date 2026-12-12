Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797099812;
	b=aTOF6+cHaYOdGBzyJ48mjOpJzyrAj6mGVWmw1JUMhwsR/U4aO5wkawkJV8/ouk7PD7R6
	 2IVY5jDKfduhx0VkDQnORI7crHNM7ttc22+sX5LwxT6tZZwCjXDtCn4OM9Ovke2fIrVAi
	 xWAts3AFShEa5Fmc/93b9JM/ArwcHZ9pDMRKPGn7pxPrj+CmtzQbTofXSNVQQfv4iUq1v
	 AJbCsMpLbCHGVJndjEtRX54bSTsywqeFuw8MGA2B4UQzaLayIGY7miTgb42/nlfY2vQgg
	 jUuCFjv8st/mLZGLPxfhqf1siZzMbJ6xLUrhvG7CbVvhiQaNW0fYw4YwYxv/5ptAuYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099812;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vor7Ol5wi+LCEQwt/p3epmuTXWaPs/7F6z5r/fyc/S0=;
	b=KamYemGuyTth2Q7eFqzHcB3NiXeCEserpwU1cbijYHXOrwjbxkaWvZqpr+SxD10Qyd+M
	 F3AIMz9CCFtRcddV6sY6zD1jeb6fvUgMpt9WWyl9/BUMvhPrwtCvjjA3RMsiMsG/l6kDb
	 RoEQOsa6GHdwdjemTeF3EWf2XloaKLmDmanWONNicmz+maIunCnBqtI+LDIf7KIcTs81e
	 9p1PF6xnkmnsjQ/jFx/CivmcOYfO0JfmAIxFWhOTRj91MiqCtxzFFyDN98oJhsrMv8TFA
	 6azt0BBpvA1iy99b3NqWjYbsccBDhRhabxKWEZ4Bavuodf/+7V6VrZWmgf2YKFvweoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgDGRjvR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989A6606A32C;
	Sat, 12 Dec 2026 18:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgDGRjvR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797099812;
	b=TXpwcPdQ2XzMDUBgZYK8St4p8QM68w5hW7iYhVlxUw6siRu7rCaSL7oMnd9U/Z+eubOA
	 8HHcgbMLQla4qyIcj+DsSINc9rc6WzzuPXOXqlNxmDWKSiKLIDmHi4HvVXt0cNba/1z7j
	 G3cGimEezzv5r0aY8qLXJxcf/0UqbqwTDigc8Cpc1iU1XlnB/CDrca2iSEZlOiaVDzeO6
	 3Gu8+BfpUwuBzfzVyXlOt/JdMLfAfmAu68dNpdK6Y3cyub+NPLUqsJIY7FMxXgm2kQ5Rt
	 3pfRTGbEC/TgfHKH+NZSKm3BtZIBXWB15MwtyvDygespIrqqWAgJV8TXEYSE3JVOceA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797099812;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vor7Ol5wi+LCEQwt/p3epmuTXWaPs/7F6z5r/fyc/S0=;
	b=1VdPjTAGUUZieu/0Vz76yWkKZF0tW66Q001/XvtHs52UYKdVv5iHU+CAYMiyoLG84ipj
	 xu+9b5udc+RnthaGqBSqsMCb1rPN8ph1oKWs9Pk8ZRFuOT7r/iT/B1bx+Q9OSQ9xqerp4
	 XpA6mrdbSrtSNLGeywRriU8F9bitAwwINALKY53LuKsdwwxzN/qngFvAU17w19qwgrgHk
	 01eOyYrpA1P4ewxAr91lOu7Orl+gt5CvmvWd2UNdjfxDnIhypsEnlyYgns0gnD2i0bXbP
	 oHW6jvAzOwQZAK6Vpr33XsaNn1swMc6k3OuHp1bh/+Wjbfu4QcIgvQ08MCu9eLA/3+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9FF441F01564;
	Sat, 12 Dec 2026 18:23:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099812;
	bh=vor7Ol5wi+LCEQwt/p3epmuTXWaPs/7F6z5r/fyc/S0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QgDGRjvRy2yDKmy72xv3zRPQHkuxEBWlz/XAVHzkQSOLAKTtAAlhoSQ//nF4TewZS
	 t6mWowMC6OZvvGrw9FyJBCh4chHr1PmMbhoVeaa1bY9a0wHyXXheAWMzkigGNmA5lS
	 8BebUEl6LZ+PW3AY/yJfTZIqigUEJqta2kmbM4rsKIo1ZwMtOIs3lLmvtjfs+WB38m
	 /jfJ6k5KNzRPE55ijYorXctV0yGMAhYKYlsq6ua0v3Mhh00buBY1GwWSyYFbQWl46O
	 ICxz4ZznOOrdifLrZcVRqmpTfR1XSqCZaVt8fXoVMwOUyZei/6E/l8Q6YYcGuHqSBx
	 XuFjYi0PtqwQg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C46A52FEB;
	Sat, 12 Dec 2026 18:23:31 +0000 (UTC)
From: Marco Mattiolo via B4 Relay <devnull+marco.mattiolo.runbox.com@kernel.org>
Date: Sat, 12 Dec 2026 19:23:17 +0100
Subject: [PATCH v2 1/5] dt-bindings: input: touchscreen: samsung,s6sy761:
 Introduce reset and mode-switch GPIOs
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
Message-Id: <20261212-crosshatch_touchscreen-v2-1-fddfb2c4ab62@runbox.com>
References: <20261212-crosshatch_touchscreen-v2-0-fddfb2c4ab62@runbox.com>
In-Reply-To: <20261212-crosshatch_touchscreen-v2-0-fddfb2c4ab62@runbox.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 Marco Mattiolo <marco.mattiolo@runbox.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1030;
 i=marco.mattiolo@runbox.com; h=from:subject:message-id;
 bh=IB/tagEcc1He8rJ2Ovhwgs7tnYIS5U+W/JEy8EFwIfo=;
 b=owEBbQKS/ZANAwAKAXOPlyqe18XHAcsmYgBrHZEf59kg6ulB7BPPN0fvEiu7s8Pn2Q6exSlQR
 zGHS4LM3pqJAjMEAAEKAB0WIQQa0L7o5CIZYebcNTFzj5cqntfFxwUCax2RHwAKCRBzj5cqntfF
 x+Y8EACU0/PXXfjJDXajA3Xc/UEE3+nf8s2BDjomfL06Sj3/WH0G5hWjJnFvSu6upqp6wOicxsQ
 eQOhlAxWzWMm6JBzKvfGRebvyfpx8TynQ3D0gg5NGV75dD2LC4hfIF++2KjUZBTe5NOHPtf+qGm
 qD+NBGJaQNWXvRVJ7FYQ0x2Rg9GqUtTaagD+OVle6lyYjGTHlgYSZcO1rFv7j0OdxdobW071LGg
 WLWTh4WJWfusEF/M+iJAdUiHgGOyHywxEHRf0Rab3JBiw13wBkEVlk0M2SBnYQ66N0R7l59RS2U
 WtN7qGKG6tOdh6KENla7WeijLX5Wbx0XG4PtX0xR92xhesWTzr1fu1PFzwYlLEvyS8hsgdtEnQv
 +c7bmHUtrXpH+MIYv4a4IaHukoHj7CKpp/3PQXvkf1PNIG2R8Tt139es9lylBFb5ifMTGNMTyF2
 bzjcM+YpQB2bzMU/QeJ/a6tDsVKrxeBY2LFXbBXZTkZFGBA4fL0MnfuS/uMqsDYVyEf1HwB0Umc
 DLHcqRbkwuu8uD2nVUyunOgF6PQp/1HN5qSPn2E4m14po+dzGpMIdgz+P6IxHoQwjN4mzdsuug5
 tnSqG/q8rmTpiYudZ7wmThwvl1N/YBMcfzz+wena+8gUNB3ULH6k9aRwJOGfxqLAyoaw3pSKWER
 M5QzZD/3IYpuumw==
X-Developer-Key: i=marco.mattiolo@runbox.com; a=openpgp;
 fpr=1AD0BEE8E4221961E6DC3531738F972A9ED7C5C7
X-Endpoint-Received: by B4 Relay for marco.mattiolo@runbox.com/default with
 auth_id=1746
X-Original-From: Marco Mattiolo <marco.mattiolo@runbox.com>
Reply-To: marco.mattiolo@runbox.com
Content-Transfer-Encoding: 7bit

From: Marco Mattiolo <marco.mattiolo@runbox.com>

Pixel 3 XL (google-crosshatch) features this touchscreen using reset and
mode-switch GPIO pins.

Suggested-by: David Heidelberg <david@ixit.cz>
Signed-off-by: Marco Mattiolo <marco.mattiolo@runbox.com>
---
 .../devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml   | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml b/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml
index 1ffd17af3c53f..0754195a1a7dd 100644
--- a/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml
+++ b/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml
@@ -25,6 +25,15 @@ properties:
   avdd-supply: true
   vdd-supply: true
 
+  reset-gpios:
+    description: Reset GPIO (active-low)
+    maxItems: 1
+
+  mode-switch-gpios:
+    description:
+      Switch between touchscreen SLPI and AP mode.
+    maxItems: 1
+
 unevaluatedProperties: false
 
 required:

-- 
2.53.0



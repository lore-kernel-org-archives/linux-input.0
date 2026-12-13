Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150700;
	b=11dzs/8JKWS5gqlFLho4QLAow6WEYu5nv4TOqEJ1KPk5l1Ofb6LB674s/ZcXT8FswWoj
	 iBWM7xDvl6IdfA8E7w/ULTSgW0cQb32Kas5pAditGpoS2GaThuFeZNmI7ei610eg8XbpI
	 nqFS4KbLzcGfjwwOWWsdvSO1Ytyh3shv6+rGgCk4s9f/HDk2Dfpm+McyHOCdhliI44Xpp
	 SqUvfr1kQr5SpAPcKXArbc1qJfOSaC2wHc6luVXpISJ0tldI9Qf5+rpf4+orNEI3MgEQT
	 qDgAyrePdcYt8zqg+d2dfPP36fb1b+PPFNRS7pniJvNo+OSbz+zUf/rxfd2AY9r6wAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc:
	 X-Developer-Signature:X-Developer-Key;
	bh=q4KJyrkwFpZDmJFONsmRJWwjR+QH8qUA6Gb8VzDVdiQ=;
	b=UnfcXsA40IMT1hECmBOKcamHouGLzVSMum4kxoVRoOYeX7h+tafmTZo7GUYazYPfM2XC
	 rU5cNzkFNDhYGfzAfhcIJcrLZf7kWJrkqHbnP7fw7IkNxvBq2iz66i9uyOwHJErP7BGYd
	 xrE3c5GbQW6i8I0yJnZcxCF14hVFMgjt4uyJ+AVBkSZ15/I4frOSSA/XyN+zfhbTiamYq
	 t0KHnofQZayhleMp5uqo0yLrcT51ixGL/xuVryWDkdl3iWGKYrGR4Ytsr3LA2kkmfHuhG
	 dqE3sbqCNsMayYtGS4+zOHpdXrn87Wo+JHRLam5tOVUs8P8BCUvDkXzNi7MN8XsdJNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PazTYs4v;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5727E606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 08:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5727E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PazTYs4v
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso2117050e87.0
        for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 00:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797150699; x=1797755499; darn=vger.kernel.org;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=q4KJyrkwFpZDmJFONsmRJWwjR+QH8qUA6Gb8VzDVdiQ=;
        b=PazTYs4v4ufiKlxqdLiwBEG5H60kIbl/6ToTc6TL1a1aA8l/h3eOP6ONz61H6GQkfZ
         WQ68fwPRCTNgbvEgMJuxm97bqRulaC1eTeVNgysV3vP1w6cAMfBMjWgC7JbNx8wLnsZY
         TQ/zsPaGhAJQyUEZaC2UeWgg5G3S76h7YxxGjNyGernlfUCJEh4AGtdhiqT+UTntD0Im
         lNCe0XsJ4r4vrtMhD9gOMhkwNwJkBtF6igK1V59LolXpGKUZk04tL6BB2fBnvWZUXPMp
         uFGcBprnDZvyzz5OWCV8Jc2HWrMwGh7Cf60DdQDTviQUyDpSoNhOSXHAqrebtPYjVa5h
         /Q4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797150699; x=1797755499;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q4KJyrkwFpZDmJFONsmRJWwjR+QH8qUA6Gb8VzDVdiQ=;
        b=HoQcne/pMLIGBZNJd6ZQtvnpHYWmYjn95k5aUnN/L7UMc5lK81vDJyplyu8O0f0JES
         U+VxVbM41LMxXygtAKWOYrVJixNquxwCWOCEzuEf4fd7/diVIbvqQIa1ShzfWYC6fcQk
         SLI4HSjTbu9ydpmXHpcYtj0tQenNzrMWIRs3SDQniZ+8gMDanzgBG13Jed6R4YytYgq5
         Djza6/hLOO/XYk7fVE6hYU4aM5qoB5iqRxhzqA6ID/L7QMPlSUdYBKfnxnxrM5UQzoZm
         vx1an2C/HRtqdIWR10rFAuRCHo5Whla9YLMIirNn5y7Zod/kaHIp/uMoWp7mFd715V4O
         AcAg==
X-Forwarded-Encrypted: i=1; AL+hErHaDmrvUw4E51xOPLDdn1jZ1TneU8mx6+EDxQ/WWudCJgg4uzIabHPUFYbXzlEwZ3cGS1RQrkt/YCbd0g==@vger.kernel.org
X-Gm-Message-State: AB4q+uE6JLA4iaB9xJ+AZ6neqYBtnpcSe+p2SH3ApI5DRKIgJRZas4tg
	VLu7WPYcn5FpqT3rk4jkyWW8mN4SBFEYVo5CZsIvQV/CiKC629/nvJxL0uO4Jen/yb0=
X-Gm-Gg: AZFdTZfWRMEhlSbi7e/QzK2EDW3fyS9xmEJrWpfkZlQh/8BRJD20MYl5VRlRsU7p2XL
	EViHO6bTdPrN6xOndIPEks+qUl/QDn/njQiv3UVtCvn0JDt34McpHVZAfHCHh9p3u42h8ZlkCY7
	GvEoSAwJUCgPorZaE+oAlOam0RsntCyUdph3aknMsDHQB/KltltHqRmeTD402kENlYYQ35pXf6k
	Q8JCR62m8vzStClqFHRN5MfuMQPvL7MpkANoLEcJLB/vBantALWvgCUFRJ4kbRkNls0gh6txEqJ
	wBOjQj06usBqsRocqrkanc8DlgnbrM7joz2run9kFJuG6K9e8f9oaIcoM7Ot0+YzoVvBlLNPzCD
	lpAGmgqP0HvI7bbHxsmZ1JaHpo2PjFiYhgpS/1AEkp5x23NwZqbQb34BLnUx7VeWhmZydFUYvk7
	Zt9I6gpIRrPUQdSwX8esKLbUh7AR+1UjcpXq/lG27zFTkqnMEdnYOXt0DZb9BvhsuA5WMTCNVCw
	vddljJqQ5lPhw3zAYOBhnDw8fog7qsmgIvjLPysBewefykZ0dc5ja2FiZiu4eU/MiJaD9e0J7Ix
	s2/JYp6raR+EyA+cYhDHBt0vUphbvREysm/MSLdJOC16Eqi4xYW63ZA=
X-Received: by 2002:a05:6512:3d94:b0:5be:3c86:f24a with SMTP id 2adb3069b0e04-5c51897cf3fmr576822e87.53.1797150698423;
        Sun, 13 Dec 2026 00:31:38 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51ae135a2sm554741e87.9.2026.12.13.00.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:31:38 -0800 (PST)
Message-ID: <623c9c1346da99b0f720c25ce8a1ed76c02a6ce9.1797149811.git.filipp.dunsky@gmail.com>
In-Reply-To: <cover.1797149811.git.filipp.dunsky@gmail.com>
References: <cover.1797149811.git.filipp.dunsky@gmail.com>
From: Fil Dunsky <filipp.dunsky@gmail.com>
Date: Sun, 13 Dec 2026 11:16:12 +0300
Subject: [PATCH 1/2] Input: sx8654 - check the I2C operations used by the
 touchscreen
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: =?utf-8?q?S=C3=A9bastien_Szymanski?= <sebastien.szymanski@armadeus.com>,
    linux-input@vger.kernel.org
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150638; l=1390;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=d0ysBNRODgluK8e8EBy5bGR1nsFSJgKa6FFNSHA3s2g=;
 b=Rc2iT+LkvGkQsUjSqznE0xsHTCMhT4uJstX4gA9ud9uRD/IzbT2j5jLI6v8CE01sMsSDIEbmI
 UAdH6iz2cZXDGcAbmRPpzYTeqlg5DMCGIf9qGyWIH0OJS9k8/TOCjcW
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

The driver checks for SMBus word reads, which it never issues. This
rejects an adapter that provides all the required operations without
word reads. It also lets probe access adapters that cannot handle
conversion data or register accesses.

Check for raw I2C receives, SMBus byte data reads and writes, and
SMBus byte writes. All supported variants use these operations.

OpenAI Codex assisted with the change and testing.

Fixes: 902cb3afab8d ("Input: add support for Semtech SX8654 I2C touchscreen controller")
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/input/touchscreen/sx8654.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/input/touchscreen/sx8654.c b/drivers/input/touchscreen/sx8654.c
index 902b794da7485d0b9a53785351ad157e4261e732..d95c4ea0b19265d4f6afb1e679cf859c033113e3 100644
--- a/drivers/input/touchscreen/sx8654.c
+++ b/drivers/input/touchscreen/sx8654.c
@@ -315,8 +315,9 @@ static int sx8654_probe(struct i2c_client *client)
 	struct input_dev *input;
 	int error;
 
-	if (!i2c_check_functionality(client->adapter,
-				     I2C_FUNC_SMBUS_READ_WORD_DATA))
+	if (!i2c_check_functionality(client->adapter, I2C_FUNC_I2C |
+				     I2C_FUNC_SMBUS_BYTE_DATA |
+				     I2C_FUNC_SMBUS_WRITE_BYTE))
 		return -ENXIO;
 
 	sx8654 = devm_kzalloc(&client->dev, sizeof(*sx8654), GFP_KERNEL);

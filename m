Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796526538;
	b=LQJOdekx7TMuX88jhIS4hGlVQSapAIjvpckXisep0IvaV2SMWgbhVLzRk7dzPtdhb5lc
	 8SUm2GYV4ozhh6eAXi/x8yTH0TZJuHkGaVeR5e/AQ2G4tdCbNAZOoT49NgihdS5FWGHKz
	 XyGhHzRTPwmhbEaW0i9C4SCjTt+zAyIdoXfQu+B7JnzBfarN1JA99PgnY3qbCM5hm+Q+Z
	 /dZHE8GHUuCEiE0sXzYe3uXIopt9IoSCCDWhsfsO3yV4f91K9demZy2I6ZHN3xecBWKZp
	 XbB0nFrZrSVVReGlVoARsgzStrjhcaaxZg6IJgb5y7cYkFEabIE/F+cuEi27V16ZvTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796526538;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=YRl2NlillbxaMnuqAi2sAPqsWwgLattJ3wrRnQqGK50=;
	b=olRibY9kT2psS/B2Z17e/HE82Mzbik9dsuSBCfWi6el5mFwuvpIqSSLG0Xl5ObgbQH+5
	 H9KRmqKWeltW8X2PCIyuZqaAb7ruNk9Rmf/hp9hrTdU2ImZCvKiCdWTNWYnNkSulXjHj/
	 FcLC4/DRQTlZhcdfIXFrwBvRWm6UxEUQrFmWwm9lGP5Ncwscs7rRLnrD5bN3IkSSWtl+M
	 GMJMW0/t+kLYfFfVDGgux7AJ1FE7bewFttGZSvL4GrhwMPTOiJwepzEIaygAcmkUF5d+D
	 IgkN33iZx5tr+hkArUhKHIItzVdydF5MTt1JI1lIxJXca7l/NW2dQtnfW30W91oA37g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFJdhQoH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A86606A33F;
	Sun,  6 Dec 2026 03:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFJdhQoH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796526537;
	b=JjXG5bVUAA1Djy97JXrGqqozj1FCrM22MVzZaavTTz8M/mjW3mGx7bRbzRgRR9UeiSsD
	 duzv7wDdNtYFv5AfqFfAGofNXyMwQC4bpaItyiRO4ujBHUavGP8fRh7muD/OoMPwx9ESO
	 jM8rJAljSSfypH1koxbCLYhSZtgVglkob/NdoFPlRgZ/4sVWae4IYpoG+8HqYprXaPig+
	 NvCDoyybaZ1g1LwY1VtBXX6dkltNC2nSg8MxnsMaIX2p1nwuCfjdkp+YWFHkiyvjW/roS
	 8xoQ4263aUcHbHTCJZUGrozvvUc8Efa8Z/wnDEQjs60zUSJ7UzzMe/2IbpTw1om7tiQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796526537;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=YRl2NlillbxaMnuqAi2sAPqsWwgLattJ3wrRnQqGK50=;
	b=di2ZLXlqwjCu/uoqCt5nVZxQ5DnSdfNaRaQS0WaKSZ0vonL7UzZM9l6A/inyf4C5sh66
	 gOfN/ZknjunVti0iAYWmWCYLLkG/PVf81S1KNRfw+urYDYHnYSBIdqBtOXBD01IIzu9bW
	 pRcd0/x8xN4JU4F6zspUFvfpZKKE9sCsWu9Hv6RVrR5uuCcKUoxKdwKdi2ZME5SJGXTzw
	 b2onT9sjkgfZB9PYWO+Xi9yVpvWwq2Rm/jP9JNgCa+0zLSdIairab74ptsJOhMB+E7kfL
	 +JZRwfh+WrOTgJ4sUGIFZctkKpXYjxWm/6v4tqHaSAGS/A0m+l0WdO+uUuFdrP3sNIw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A31071F00A10;
	Sun,  6 Dec 2026 03:08:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796526537;
	bh=YRl2NlillbxaMnuqAi2sAPqsWwgLattJ3wrRnQqGK50=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HFJdhQoHW22b3iWw5/9SoXlyRDNp6cJ7fF+TEkPWAlVcV/H8rGN6/j61Qm9nEuBIU
	 D45UhkRo9TR60cb/HLQHVcgQL+AVJOEX2sqAz5CmWLz1smWT4EDiKBdzIT98bG1WlH
	 9Ahn0ackjk4W3roOia7i5utYO+R3Cqrzpe0k9IQOGOwi+gJ174J7z11H8PUlJnt13T
	 T7kUKw+xpv559d0iEjo66VRtA7pEARhujOfhs/X23zk8LIOWQO/W7iD8FyScqM6PQT
	 u+u82y7pXsWYESxuVOjKADR9aDLAoi5t+eA2PtQKDnJ6gr0ehhVJhpI3B1UunaqgrN
	 2J4fn0UmR9vvw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3283850594;
	Sun,  6 Dec 2026 03:08:56 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?= <devnull+matemolnar88.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 04:08:54 +0100
Subject: [PATCH v7 2/9] dt-bindings: power: axp20x-battery: Add AXP192
 compatible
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261206-axp192-v7-2-0200fc77da53@gmail.com>
References: <20261206-axp192-v7-0-0200fc77da53@gmail.com>
In-Reply-To: <20261206-axp192-v7-0-0200fc77da53@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Lee Jones <lee@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
 linux-input@vger.kernel.org, mfd@lists.linux.dev, 
 Aidan MacDonald <aidanmacdonald.0x0@gmail.com>, 
 Alex Bee <knaerzche@gmail.com>, 
 =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <matemolnar88@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796526534; l=1106;
 i=matemolnar88@gmail.com; s=20261206; h=from:subject:message-id;
 bh=dtAJFoAHR1PaL7rUxysIqxelAPj0C5S4J0H+yLWl4J8=;
 b=qrOc9Cm2vy9XeEGBthEyMPlhTosZGz6LAVjcF4pMuAVLgsHBl7MZUweag6ilrthECUTNbJOcP
 wj3YJbKrr2yA5ZiuIVezAZUm6JZ/MGAR8hgeKuoFsUFblhUAQXBugkL
X-Developer-Key: i=matemolnar88@gmail.com; a=ed25519;
 pk=o0eaP3d+Tu4uOuWOIB+3z9PU2PVp44IJx39jgd4q4F4=
X-Endpoint-Received: by B4 Relay for matemolnar88@gmail.com/20261206 with
 auth_id=1759
X-Original-From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <matemolnar88@gmail.com>
Reply-To: matemolnar88@gmail.com

From: Aidan MacDonald <aidanmacdonald.0x0@gmail.com>

The AXP192's battery charger is similar to the others supported by
the axp20x_battery driver.

Acked-by: Rob Herring <robh@kernel.org>
Signed-off-by: Aidan MacDonald <aidanmacdonald.0x0@gmail.com>
Signed-off-by: Molnár Máté <matemolnar88@gmail.com>
---
 .../bindings/power/supply/x-powers,axp20x-battery-power-supply.yaml      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-battery-power-supply.yaml b/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-battery-power-supply.yaml
index a90d558e7..f7f6cd3f7 100644
--- a/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-battery-power-supply.yaml
+++ b/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-battery-power-supply.yaml
@@ -17,6 +17,7 @@ maintainers:
 properties:
   compatible:
     oneOf:
+      - const: x-powers,axp192-battery-power-supply
       - const: x-powers,axp202-battery-power-supply
       - const: x-powers,axp209-battery-power-supply
       - const: x-powers,axp221-battery-power-supply

-- 
2.43.0



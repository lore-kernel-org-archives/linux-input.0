Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150862;
	b=aKntT24MRbkOt5RZzySIwCEbXppWISOOJbUSt0d9zpUIAHskvqjWg/qu28SI3EsQv7ph
	 qpqC+FFf5qH1Vtq5rE8PxNZ4F2FfCk+Ka9Ovf7lQM3Q3jgib4znS/iPINlZSAdlKyYO36
	 llhGxQ3irgBTJL7jlrcHmVWBuavagcqESO/os+rAH3/iZZp6TOl2C4JkNPOWAB+q+B++1
	 ZFW5g3IyB5vpoA3XHOx1fqpfIpJJ4ExQD1brwV081ZdDYq1rGgM9kFN8QYOdOZuRtw9MJ
	 cq72wgf7/YIt3fpOxnbVy7xKd2WvPvtiB70rHwLtqduuk4JWrbBvTvJoI4GWXnAiXDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150862;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I5hYcd5nPx8qptTsyNmwOm3J2Iy09E4t7NO8t1cQNsc=;
	b=GFbNlDpAOM+zvAn42qWnqQ0Sis4Xh5PZk3XBulnc8uq21DqE5tZuEKELIMuWHH8qFiwR
	 V4UEoayEf1D6k+xMK3ijU28VhIlIhKKt8foUYIOVIlbW8g/KZlYAXBpX0dOhZgxuynOtH
	 6TQmrn8tQTSAUQYA1h+X96MvjYMvb4sSjH5r7Mgkw//tDUvgv2hjrjszxcKCXkKVExixP
	 dCViNpa3VFDLlxxMp1zlnJzsHk/Fjj+oldIGRSAiBxwspM5UoyS34XuBOM0vKeK21PwsI
	 A0k4grpqLe/LqxAT2rpktJDYGimB41ymCFaDLSD84DBCOXjcvbgx5sANh/hr+7+lHLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTEbmk7q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E89D606A331;
	Sun, 13 Dec 2026 08:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTEbmk7q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150861;
	b=W5xCoZmFo41jGGu0kn1jc4sXAASMP1rTxA7T/6g+w+uKkWgYOP3GdwHwJ/rlZxoI2Igr
	 mNGojfLIa18g7lIDAMiaGCzA61rrnYFbufEX3Hn8Wp3N9oLS3x4pk7A25LLzms1hK6emT
	 65wKmfmyX/233zGC/EsUO+fFlJhPDj/0gTDuyCsqhWc+DwZ+2oyHENFapcHHCnS288beF
	 gq0SXNtCqIYo45QQn1JE6evkKtyZzledhiMDOte37oFbTSOgDweimf2w6FeDFzVO/DpdO
	 6Fdl5qk8CAE+jBuHEB2G1AIUdAVkfwdrI3LEQVszvYMslw60fy8kmaW6HuCAxvHaOAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150861;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I5hYcd5nPx8qptTsyNmwOm3J2Iy09E4t7NO8t1cQNsc=;
	b=FkgBJgHSZSFYPzYvXpoM9ps6OZ2f7gww1OK9uUxf0m7X41dmSrnBIhjgMZsd5j9It9wx
	 yTnn+OQph4xUh9b/7iK9fhf2sfOY8wc62KPjBZWfM0VEcEL5i7QY/c++guw6Bl/6Vhom3
	 2slZLJYzufDosttfw+WVm3i3zPe2DHgSvMyjLumtJ5ZG48UQjG8f9CKLsmsneQ+Y0XCfm
	 Vkw1vcqXOH9y2o+IqnpkVNQovPlAQugPTe6Q8Ihjm4dDpIyFCEYrsW27MMRUn+JkXl5Sj
	 Z7+nzV1Pxk3p/f8hhwxYDw43dz2tbX9xn7zI7RDbyLFE4bd5nEb5zHbS0iLduHn1JqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D1FA51F01566;
	Sun, 13 Dec 2026 08:34:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150861;
	bh=I5hYcd5nPx8qptTsyNmwOm3J2Iy09E4t7NO8t1cQNsc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RTEbmk7qZ+pmSFCBWc+3CPdtVmlzTP/BZqQIX6PW+DaTHPx+kOE3ridm+m5vWlT/e
	 qlW0bAh0TmMoObM1+AegKhK0OC3xL1CmX2bcaJWqpxs6IW+ew1sOiekwiDJarhmNG8
	 KpCxTbrwKuxYqho/3tD/WS672YFPXc3z5Oym2iuqmKFIanC+QQcJIwnzuQuE7xQCKU
	 9Z+s960wMw+jdGAk3cpT8Z5t9w1U77RE8TVl1BIkLrC05lOjYqgpAwMG6czUwEGMhl
	 DRumHmIdAIFdSz2xSTL3rI0zq0UqjCFvG4P/7u1DRNH74UOQpWreT+LOx8yyiOOq4g
	 FTRe+SFoTUTAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5F66253350;
	Sun, 13 Dec 2026 08:34:20 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:19 +0530
Subject: [PATCH 1/3] dt-bindings: input: mediatek,pmic-keys: Add MT6363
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
Message-Id: <20261213-aries-keys-v1-1-1ba26a95e838@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150858; l=1918;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=oAI3qEmNjzsToh0eJoX0nyjUn6vg7VpoiVRy0gLmfEo=;
 b=XcP371LRhu1U1v3eLYDmrSFrBl344v8jAPWw0hXT14P3RYIhmAc3HCn4RMkfSB0ixnBStMDQN
 uoXWtfd6Zm3A8ar6XvkMbQC/w5r1CzynnviihEi7qy8UWoU1Q0kO4KT
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add the keys of the MT6363 SPMI PMIC. Their press and release interrupts
come from the interrupt controller of the PMIC and, unlike on the MT6397
family, are described in the keys node.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/input/mediatek,pmic-keys.yaml         | 28 ++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml b/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml
index 140a862ecfbe..920f6510fb2a 100644
--- a/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml
+++ b/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml
@@ -11,6 +11,21 @@ maintainers:
 
 allOf:
   - $ref: input.yaml#
+  - if:
+      properties:
+        compatible:
+          const: mediatek,mt6363-keys
+    then:
+      description:
+        The interrupts of the MT6363 keys come from the interrupt controller
+        of the SPMI PMIC, and are given in the keys node.
+      required:
+        - interrupts
+        - interrupt-names
+    else:
+      properties:
+        interrupts: false
+        interrupt-names: false
 
 description: |
   There are two key functions provided by MT6397, MT6323 and other MediaTek
@@ -31,12 +46,25 @@ properties:
           - mediatek,mt6357-keys
           - mediatek,mt6358-keys
           - mediatek,mt6359-keys
+          - mediatek,mt6363-keys
           - mediatek,mt6397-keys
       - items:
           - enum:
               - mediatek,mt6365-keys
           - const: mediatek,mt6359-keys
 
+  interrupts:
+    minItems: 2
+    maxItems: 4
+
+  interrupt-names:
+    minItems: 2
+    items:
+      - const: powerkey
+      - const: powerkey_r
+      - const: homekey
+      - const: homekey_r
+
   power-off-time-sec: true
 
   mediatek,long-press-mode:

-- 
2.56.1



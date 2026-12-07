Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796647165;
	b=Z6cGEfLpimSMbWe5t/ibXaZRPan/giaooDHrcnAu7+zjs02oZP+angBrmO2zf5cxTKiI
	 6wBUce0FylgoOfZkVkrsf6fLNP+85sJYzbM+u8n98YUuLF2v7Hc+KBtGUqZCmB/OeHCPS
	 ghvkqAcqKMtwRMpq+/O2tED/VXGXlx3kmiPf/GttWHW03GUkvoUfS515YMBuU1ZlOQ0IU
	 d2ds2oDoOKzaF6e6mejJQT67XvBtwYdWzSdS+WfcQUlTpjdCAmjkErzcIolLJJhbuBjJF
	 EPLvl8NZ8/+HWn4OH9SREx6Xjn5qN9jRAtJUhZMCiKwBkttfv9zgQMRrwv/F41jNEsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647165;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=K/CSb9DYb1vM7wKYlTI0XPgezvC/7SDzu7TYyjO4TbY=;
	b=VMCvXmvipDNYEoFt6gTc9w9zsOhGHPfuCM0PcPTq+Uda47sfgQWuFGAOkH05mRaXVnvL
	 DP31VQi+W0iMd06hK7R694FHY30YxN+QdSK+sjweNiqA6daIs32Oe+0Db/4XBk4iC8Um4
	 x450k6sMOaa0WPaX7ACPbLMGw79H7rPjJHq9pNRr7KHRGyv5CK5T/Y6rCLQDQQMxLOAzR
	 7D1m+c6C9S4oopoh0WqWeOEnKD8IvayQwfjAkNSdD139jPWOztecQkWxnM0tdoUgWcm9r
	 g5X8qqVrPnDuNx7zs9zK7qtRocx6sy82BQV+Iiq8e4/21aMTEtEzd1LTyl9VPLv53TQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkHC2QoI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACD2606A339;
	Mon,  7 Dec 2026 12:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkHC2QoI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796647164;
	b=ILPOO0p+H3QDJaIsC2afgzkbnjKO+H8U5CgnjzT6/nPlupEYshv7jRddRPqq2zIVRo35
	 mivEVJjARwYmljxHE+GuDLctmO6MA6Zq2SQU7vTTlJ69tUX901wUrA7Nwmm5Ga33UpNrA
	 oQfYvuEF5wur02fIGK5ihcEjESsr+MProbrFAIAIu/IVY2UywxyKRcTfwnQkkr+YiJjjm
	 GHrs0+yga5MlKCv883hlcePlH5mQm5C4FWw/nud0DMTdpYFgsU5hRUdcYMB4sYsF/AGhI
	 OWF7RSahzEGUXa72vFtTss/C3iNq3KgfCbCNQmN5AIt7tRh1CzeLOAAe5Luq/NXUDQQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796647164;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=K/CSb9DYb1vM7wKYlTI0XPgezvC/7SDzu7TYyjO4TbY=;
	b=iP+bZRjn6q0laEF5+3n9fOcbwqXVt5g3WH9pVxY2H2NwvvJys6nR/xoxei20ji+vCggk
	 FjywyDCw/YTT96DQH1XBcjjBbzVEUwsKXTDhI2/BuzjIugfXqVTlcPEGr6AeUV7YyJXgm
	 VGBjiCFC9B3uc/o3czra7oRs7947daCAYdpBrwM+4xzfXy0Iy5mnNKkvSIh3Y2uVev0OO
	 zzREW8OhKY/pKug3PkjF0bB7Fin0F2ZM4JQvjsyeBqYFgkmIB+Fvg1XT24aFdGJGzUd2D
	 3KunF3apBCt2pFk+KyN/nDj7injrLGwXskucQLgqDgfJXL5h7dKIML5Ygd0qEiV+HnA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 38FFD1F0093B;
	Mon,  7 Dec 2026 12:39:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647164;
	bh=K/CSb9DYb1vM7wKYlTI0XPgezvC/7SDzu7TYyjO4TbY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EkHC2QoIBqUCTDQoN8tBBY+2gfUR4s5JRs3gT/2p5PMdFDfyN51LGNN1zLkgYHzhg
	 5/IqrWH8gU/aZNI8TIaCDo+PMLcdOckpqlUkr2EPlxSO/IXTzrfmeVl7vW9nD1hFir
	 T2fvQWKPBlhmrIjoiDa6iWfTWYviuBwo52gEdEIojXltM3KOarxZSoJcp0tBg2/LXe
	 RRNX98yDUXcDWNJcYsOdlRJ+s1kaxfHNGyhut1BKVVmQqQ/2UyysPIaAlHk80RYknm
	 y0EKA9PAnCmWUD4o8N08zKUzULaFyNqX3RW+YiGxKs4GU5RoTco6MHQfVkz5KrlHtG
	 bBMsoMUemlzWw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B9DBB50CEB;
	Mon,  7 Dec 2026 12:39:23 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?= <devnull+r4nd3l8888.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 13:39:22 +0100
Subject: [PATCH v8 02/10] dt-bindings: power: axp20x-battery: Add AXP192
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
Message-Id: <20261207-axp192-v8-2-26fc6a4890b4@gmail.com>
References: <20261207-axp192-v8-0-26fc6a4890b4@gmail.com>
In-Reply-To: <20261207-axp192-v8-0-26fc6a4890b4@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Lee Jones <lee@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, linux-input@vger.kernel.org, mfd@lists.linux.dev, 
 Aidan MacDonald <aidanmacdonald.0x0@gmail.com>, 
 Alex Bee <knaerzche@gmail.com>, 
 =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <r4nd3l8888@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647162; l=1104;
 i=r4nd3l8888@gmail.com; s=20261206; h=from:subject:message-id;
 bh=4S4djuwTDZSslUrHyWWQrTJZZWYkD38rjNr8YEHiq3o=;
 b=Izy7w0WntzgT7kNZ4R0P6LFIAZnngv5SMSWrxtsgDBeS4hLYyYWCxL3P5mcSQraPk15p6bq9v
 77LdAayJNoOCNVcDbQngLIUHYZNovSUmmuDHugJZzJEC9DS/kUWqfPh
X-Developer-Key: i=r4nd3l8888@gmail.com; a=ed25519;
 pk=o0eaP3d+Tu4uOuWOIB+3z9PU2PVp44IJx39jgd4q4F4=
X-Endpoint-Received: by B4 Relay for r4nd3l8888@gmail.com/20261206 with
 auth_id=1775
X-Original-From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <r4nd3l8888@gmail.com>
Reply-To: r4nd3l8888@gmail.com

From: Aidan MacDonald <aidanmacdonald.0x0@gmail.com>

The AXP192's battery charger is similar to the others supported by
the axp20x_battery driver.

Acked-by: Rob Herring <robh@kernel.org>
Signed-off-by: Aidan MacDonald <aidanmacdonald.0x0@gmail.com>
Signed-off-by: Molnár Máté <r4nd3l8888@gmail.com>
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



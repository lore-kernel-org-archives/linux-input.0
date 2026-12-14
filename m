Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797240987;
	b=vXTC90u2FZ0riVBSatAUSCPtAP8/km0GfHL12mmXXyl/p+Dyoe8z9lMefjfXkSUi7DJh
	 3g1uEnKWOKOBK8+11z9QpLiE9Msu1kxDWWSnDzO4ae05IT/2bItzdu5nXWUkDnftNEGFb
	 f1FLMR1vKFH4KakhuuHOxF5bpcOqOd1obbnlMleKMl0y8DtpGBIOh719REcd1NKHI3hh7
	 ky2AsjsjeDkXWMTEG0PiOz5YeOfrHUvE5yK/8lzg/eA1kRY4h5IBl5QxjGXH6ztz3HsZB
	 ex4IYIYSXFXe2653TxKNxyPexfycfYfbyPvGgYb63htq6AJNWOntniS3cUBonhWTiGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240987;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DAkebFWFnO4NdxaiQnorxQLdR3vD8LE6OrpZUuWhM1E=;
	b=Az9qw/2SWfoSKt+nRCCu5dT7qrW1UW+Qkr+UK7pY0n1r9oNLs2z8JNAKO80qQBLdmiNM
	 vG7X2Bnga/VsWNal6KA45wwklKEUN7MsSOn4Fdml29y9fpGNGQAYrne8Ut4daCZ1G/+8I
	 BAT7pFoGKgydKzJwIb5SubHkewl+ZUTxUsIKvF471ZQj/c4r7lypa96mTs0YkhqoYe/XW
	 AnaM9dW7pHI0wEpSphK9xSghnDEBS9NbOU65v62S2pZWJFEZWKtf7StBu/05mUCaqeIRS
	 A4QgXBU2k5+IZZdDPZEQN65hxHeDfN2j2AS42JpJx5TTIi7Tm8B65HAZEoimEJQztMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0BhqE97;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C108606A334;
	Mon, 14 Dec 2026 09:36:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0BhqE97
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797240986;
	b=e9y8k9wdjq2/sHAmKa2YcascWLD10wz/mJ2nxJ2zvOvjxqwY1IUx21hDApzLmVWisvb8
	 1IitM8ewtK+WFzjIVtVT9P5JWSI+epmub4IML5q2Z6eHbV1aMmiVNNfOh+jUa2tiNaQgd
	 0Qkn8ANu36e9/jVvHDE+Y3J2+eogJlKkGFvWCuCcNwUfaATRyLbuw81uYkVnc7T2Pt/CV
	 ZNMb8yZvMu5V8uFK8qn3FtB38s1wAgfAHljBHZOfcIy6U39UprEdPu1ow9+Ybp2oXZ0Hx
	 089hW09DzFQEdWpWxOxo3FEK6ZAU2DPP3GOXnHwLLx4DbIP19aOTQa7ivdN08ltQTqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797240986;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DAkebFWFnO4NdxaiQnorxQLdR3vD8LE6OrpZUuWhM1E=;
	b=mW755OeR0seTxMu1jHfzETB56UeGfYhBLZkZbpodIA0vll15licqC2u10gZN93d6aoNT
	 uPVQ0jMB8dQA0l0tGDNCRjbxYCs4vn7ypc8TA0TENBXoevzISAkcAyqO027NduwF1rn/i
	 uE5k1FdFXBTQ0XN+QjPOolZ3snHm57UeNEBUQwilZARzEpAfYpkyrfbEsUte98uLzgNYR
	 TMGsySTXQzEfitOw1l9uLuVPtvD27kZKIKh8X5WqPqDzBx6YJkAqu4BpxmO+I9hh2/E4Q
	 SueFuT3QW12T6qk5+hjAkolqo9DTviTnJF55fF/lPHCBnyZSoN0x2rhoUwWBIIaLjyQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6E9651F01566;
	Mon, 14 Dec 2026 09:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240986;
	bh=DAkebFWFnO4NdxaiQnorxQLdR3vD8LE6OrpZUuWhM1E=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=B0BhqE97Z+OPZ5RtGAYsvqZmPS/N7eQYS8/HZG6a5pg5yapiGgKPZTOOVeg9RwSwi
	 pO4mYVjGTi07EGjk6pMVeyn1zng5iq9AF9aJg5d2LGdavYfVoweWGas0qNmYunGhi2
	 tXBu1Hat/uXO0m8vtWpfh/DeM/TJhfVrd7wLLIEHZrRxEpf3KRORt8gjGqiyJvzOXy
	 ZDD20qEYsSz6BWY2KVxiZBLc/xuAfzPiklTalzE1neVNIXW4WvHz6SQCH/342V3LO5
	 0fQEceq0SBGnIQV2jjmLHATXduI/DWsK8ffeKUTjYtEDsBB0mCZ5NQUgsaiBOlGLQk
	 gsG9Ac8ndEw8w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C24E653AB4;
	Mon, 14 Dec 2026 09:36:25 +0000 (UTC)
From: xbtom via B4 Relay <devnull+cucumber.salad.best@kernel.org>
Date: Mon, 14 Dec 2026 17:36:03 +0800
Subject: [PATCH] Input: i8042 - add quirks for MECHREVO Yilong15Pro GM5HG7A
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
Message-Id: <20261214-mechrevo-gm5hg7a-v1-1-edd2b6b1a1a2@salad.best>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3dzU5Aygwnzd9FzTjHTzRF3LxDSDZCPT5KQkcyMloLaCotS0zAq
 wkdGxEH5xaVJWanIJyByl2loALlkWjXQAAAA=
X-Change-ID: 20261214-mechrevo-gm5hg7a-9af0c25cbb72
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, stable@vger.kernel.org, 
 xbtom <cucumber@salad.best>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797240982; l=1624;
 i=cucumber@salad.best; s=20261214; h=from:subject:message-id;
 bh=tL1t+/VWWRj44xwzOBiya4eLc6Bl/kEi2EV+ANt1SxA=;
 b=jnPqbLpNxNAN8YBJSG0cqne/jWvh1x9+xV88nbdbyd0paeOELRpxAGe4DUyk/pABL0r4qS4HU
 AEB6xbAhzzEBBe+gLFKHLChTf3fQt6MTYSkxgE8/uTDJT1v/nVka6Dw
X-Developer-Key: i=cucumber@salad.best; a=ed25519;
 pk=wmL+1yTeHzEssrS8V/vcw2BjIcXQd2bphy2nHlK8c6I=
X-Endpoint-Received: by B4 Relay for cucumber@salad.best/20261214 with
 auth_id=1872
X-Original-From: xbtom <cucumber@salad.best>
Reply-To: cucumber@salad.best
Content-Transfer-Encoding: 7bit

From: xbtom <cucumber@salad.best>

The MECHREVO Yilong15Pro Series GM5HG7A laptop (Tongfang GM5HGxx
chassis) experiences an unresponsive internal PS/2 keyboard after
resuming from s2idle suspend, reporting:

  atkbd serio0: Failed to deactivate keyboard on isa0060/serio0
  atkbd serio0: Failed to enable keyboard on isa0060/serio0

It is not matched by the existing "GMxHGxx" entry because its BIOS
reports "GM5HG7A" as DMI_BOARD_NAME. Testing showed that i8042.reset=1
alone is insufficient; all four quirks (NOMUX, RESET_ALWAYS, NOLOOP,
and NOPNP) are required to keep the keyboard working after resume.

Cc: stable@vger.kernel.org
Signed-off-by: xbtom <cucumber@salad.best>
---
 drivers/input/serio/i8042-acpipnpio.h | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/input/serio/i8042-acpipnpio.h b/drivers/input/serio/i8042-acpipnpio.h
index 1b1c5d4ac..6ac9e19bc 100644
--- a/drivers/input/serio/i8042-acpipnpio.h
+++ b/drivers/input/serio/i8042-acpipnpio.h
@@ -1183,6 +1183,13 @@ static const struct dmi_system_id i8042_dmi_quirk_table[] __initconst = {
 		.driver_data = (void *)(SERIO_QUIRK_NOMUX | SERIO_QUIRK_RESET_ALWAYS |
 					SERIO_QUIRK_NOLOOP | SERIO_QUIRK_NOPNP)
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_BOARD_NAME, "GM5HG7A"),
+		},
+		.driver_data = (void *)(SERIO_QUIRK_NOMUX | SERIO_QUIRK_RESET_ALWAYS |
+					SERIO_QUIRK_NOLOOP | SERIO_QUIRK_NOPNP)
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_BOARD_NAME, "XxHP4NAx"),

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-mechrevo-gm5hg7a-9af0c25cbb72

Best regards,
--  
xbtom <cucumber@salad.best>



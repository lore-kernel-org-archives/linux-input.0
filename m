Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798730540;
	b=olcObNUqbwKiDA4iM+T4ykGNMi/v/5MOJ7GD4/bftv+d0JD1SPX8hz45/pujjI2unf2X
	 HFLl65e5dqgscdO4qvaxslw+3KMxD5T1gM8WXBO5X1yNNVAkzMWrEeIdPvs3oJJCJSG8J
	 z0hArcXE4y9BnOpjtb4BTPO8LYqSHN/jVqO+cxwlJgXAw/D7nozS4msMVasjRtYAHPjfT
	 QGAC8LDPGVCBSBwunIRim6JVzXKVvJwi3T4fkRYBw6mHNKLv4vMyQzDBcHVZbJczwgLCy
	 k2qbcz9/gyFDctuRpAQ3R65knihT9b0BWkz/CPg3Kc0DYFxMevxN/BJo3Jb3ZHF3zCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730540;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=24MGnOHHvWSPPckUR/W3r8183Z1G3uWhsl+8jR/3D/M=;
	b=H+S6sC4MtL/kPzF8+pMc7YupD7DKn+EGL6mU784c5PzleeCvM4qDAbPjWtv1QfK5m3DH
	 AcZpBRMaeVCDxG4DpsmmDehdzB5Iru5y5kNJ8UndTb1j0/wCTvtarZ15na3Kt2Z02+9iM
	 Ke64kFoECuJTjNQGWGsK6mM57W9XRvDoCnRZIwCsZ5Mkt4/ztV2u/DsjUl/i4b2tZw5M2
	 3bxsss7qZ8d3r+uqUwXbqDT75ii6PaUCyUms7pEetFXg7p/UNGuNe1Cjf68MBwWOKd6D/
	 /eoOXTuAwGbMM4czA7CIdps5WcEQ+1ELhFom90bn7YUr5w5bKHiA5F06QIu3uvyXoTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWS6iqhz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC42606A31F
	for <linux-input@vger.kernel.org>; Thu, 31 Dec 2026 15:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWS6iqhz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798730540;
	b=e+3P5ao8P1TIjRHlSN6JbZ+rKrde6J+k1J56b/gYrIMIKDrfDq0ZJcqtUecZpu0kXivq
	 hU3ns77jrNsXpW8sRKXIRqhFV4Vk0IWe7mqLkC04GcXtOtro6WcnSzYWe7vMYDxraceVC
	 MPKHIFcGU59qDmB6hCp327qoKvT6d9U6LiFQZN2mKj44tidTWT6gYiIAk+QebboApzw37
	 WpV/U0Yh3v31EpP20hFxRej0OHzFcvDsv374xaMovI8IZOshtWPEOs2p5rJ+3IweecOhv
	 BQHkitqN1gAPZBAqG8P/6qG5s0Q3Cj5D3lOLIuimXU74KvptsZ504dDkv1Qb+rM6T+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798730540;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=24MGnOHHvWSPPckUR/W3r8183Z1G3uWhsl+8jR/3D/M=;
	b=aESk49yWclbOgdI238qgHWeU56tWe3BHmeU6YW9drnEbyHqEk//ADmcUsgfx0/FBAPEI
	 m04VZC24y/9vfEWgLKrzhWtCyOBfzuyIt+MtKKCD850akY1YjDlq9RRbzjbtgq0AbS+7x
	 qFBKQFx9xyY6Ig4+Ylh0PmMInB4+YS+y4OSFKwdBZyoL0Bivt0fY/b06P+BtKdLPgBV6l
	 QKUOeQ6o+IDZYwLrZlZ7H+FImG4a808LoHDGBdHjIPUnm0GRzGLf9yaGPp3j8Aj6aTlWY
	 pM9R/kft6L7S4Pju6rIcWtoVFnz1H1dvr2M54eYsYMp83TMuuMfLSfqIJJBR+EQDDNA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ED3AA1F000C4;
	Thu, 31 Dec 2026 15:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798730540;
	bh=24MGnOHHvWSPPckUR/W3r8183Z1G3uWhsl+8jR/3D/M=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=CWS6iqhz9i8YrHjfD9VBbQ8lzUOP1v8BZMAZBJFOI4jRid6YdwhhkFmiAbiub1fy8
	 ZSs583Snmh/q1ZdJhT4vSmZZ74fWbPi+iRgmV3NFMtBLOrnDVzlnr8jwTKVu+OpWUX
	 Mm0JGHP0KprTNBXMXTq0ychkpGkVH/h36UGlD7xUwBrqBcsDaasToZW+CMs1rX07IP
	 RrJp41qkIferujtgbxsZ9GPj4GPI0bTdpssm0mB/5x8n6UrHyd2M59HLZjlzbKQELC
	 ePGfBrYLP6IrPf+GDd4KuAkVADMDeYnnIPMyvlYkzHCy+FEU18kwFmnyUFwfke6HAA
	 l4bFODwreSqZQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 67A9958F0A;
	Thu, 31 Dec 2026 15:22:19 +0000 (UTC)
From: Chanwoo Park via B4 Relay <devnull+pcw1658.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 00:22:19 +0900
Subject: [PATCH] HID: pulsar: return static power_supply properties before
 USB EP0 transfer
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
Message-Id: <20270101-hid-pulsar-static-props-v1-1-bf5ab806bbc8@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQqDMAyA4VeRnA20HSrsVYaH2GYzMrQkdQzEd
 1+3Hb/D/x9grMIG1+YA5ZeYbGuFbxuIM60PRknVEFwYnHceZ0mY96eRohUqEjHrlg0vHYXQD6l
 jmqDWWfku79/5Nv5t+7RwLN8dnOcHHNArhnsAAAA=
X-Change-ID: 20270101-hid-pulsar-static-props-35a2267d5eab
To: Nikolas Koesling <nikolas@koesling.info>, 
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, Chanwoo Park <pcw1658@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798730538; l=2016;
 i=pcw1658@gmail.com; s=20261231; h=from:subject:message-id;
 bh=F4oMauw29H7SkZc6vv+FlOmI9dOQkqZ0gGHzM0BrkS0=;
 b=8b04Epe7MArkD33PTfIQKJKFrjFh0DMgxpS78rB8EprJxl0hPSw2C5pXXlylE/3QHEOvrfXPs
 WvY3B6aKlPqAlnbx/Up0FAfe/4V0Lz5DprH02/EeRX86Pzk4nH9Yeyg
X-Developer-Key: i=pcw1658@gmail.com; a=ed25519;
 pk=nhPk1g8Olo1Anc9sKGQp99ThZKX06Z4+sUzzZslmvmU=
X-Endpoint-Received: by B4 Relay for pcw1658@gmail.com/20261231 with
 auth_id=2066
X-Original-From: Chanwoo Park <pcw1658@gmail.com>
Reply-To: pcw1658@gmail.com
Content-Transfer-Encoding: 7bit

From: Chanwoo Park <pcw1658@gmail.com>

battery_get_property() currently invokes read_power() (which performs a
synchronous USB control transfer) and acquires lock_bat before inspecting
which property was requested.

POWER_SUPPLY_PROP_ONLINE, POWER_SUPPLY_PROP_SCOPE, and
POWER_SUPPLY_PROP_MODEL_NAME are immutable once the device is probed and do
not depend on live battery telemetry. Returning them before read_power()
eliminates unnecessary USB EP0 traffic whenever userspace (e.g. UPower or
sysfs polling) enumerates battery attributes.

Tested on Linux 7.4 with a Pulsar wireless mouse.

Signed-off-by: Chanwoo Park <pcw1658@gmail.com>
---
 drivers/hid/hid-pulsar.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/hid/hid-pulsar.c b/drivers/hid/hid-pulsar.c
index aaacc0550..06559a1d7 100644
--- a/drivers/hid/hid-pulsar.c
+++ b/drivers/hid/hid-pulsar.c
@@ -366,6 +366,20 @@ static int battery_get_property(struct power_supply *psy,
 
 	drvdata = power_supply_get_drvdata(psy);
 
+	switch (psp) {
+	case POWER_SUPPLY_PROP_ONLINE:
+		val->intval = 1;
+		return 0;
+	case POWER_SUPPLY_PROP_SCOPE:
+		val->intval = POWER_SUPPLY_SCOPE_DEVICE;
+		return 0;
+	case POWER_SUPPLY_PROP_MODEL_NAME:
+		val->strval = drvdata->battery.model;
+		return 0;
+	default:
+		break;
+	}
+
 	ret = read_power(drvdata);
 	if (ret)
 		return ret;
@@ -392,15 +406,6 @@ static int battery_get_property(struct power_supply *psy,
 	case POWER_SUPPLY_PROP_PRESENT:
 		val->intval = drvdata->battery.available;
 		break;
-	case POWER_SUPPLY_PROP_ONLINE:
-		val->intval = 1;
-		break;
-	case POWER_SUPPLY_PROP_SCOPE:
-		val->intval = POWER_SUPPLY_SCOPE_DEVICE;
-		break;
-	case POWER_SUPPLY_PROP_MODEL_NAME:
-		val->strval = drvdata->battery.model;
-		break;
 	default:
 		ret = -EINVAL;
 	}

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20270101-hid-pulsar-static-props-35a2267d5eab

Best regards,
--  
Chanwoo Park <pcw1658@gmail.com>



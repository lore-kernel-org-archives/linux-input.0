Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796098538;
	b=wACv91jtO2JBWvY/yjP5glyU2C/NA0xJwF4OzNK/yZA98wIpInLznETgW8uUvx+Vxapd
	 CLHi4XEi5D4EzrwdRDmJMrPN7J6NaYeHgrgEoRf3yRoKI0Tv8z9zzm6lxa8UAgNjN27+2
	 1YWITuPViH62qT1yuGTD316MRG8BOIrmr21pRdEJQCMYIN0vFhiDKJwxqKvTEFVmxIPHK
	 ukmYp5C2vXE5oIeft1mTPTR5oFOOAoNJKqQDAoD+33pV+cTlii2LbQbGt1lEh1K/8r8JN
	 x+dS+BevUcQfraSsVR98JLuNy2z/5WYYNIsg6LrfeFULpeFIrf5nGh+T3HYVPTJDb4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098538;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=SPaazmCpiihqV3VkvHGe4dJjELy7UatnIQ10XKyka9Q=;
	b=3S9E0zeu8bYsQPAhCFXG+BB1U9iiHKRlrXxRLQURK0LpiGI8YBUxEPEGC2gafh6rXv6X
	 B/uegmhCS3O8N5cOMj/hB2HgilSPyoAQXQhRWAsCwnYpsWtW/rdxjyFfgb4oEx/IsMUIf
	 OfU6hpeS1GKo78IQOC6TqaPbOtj1pr2QzfAzN7Cnx7MP447bzXvwbR9BBIt59WsWHLP9F
	 BSrqGzlLgBtIqz6pF2RiMBj/YkSbWQIsJlOQ2m+qmfa0qb45Kha1dRlYAs9J6AFQKMSab
	 MgJzeIH7v8zCOiQWrHdKS2I6HXZfYmRxaRiAqSI9GhjC2YpSt9c4EGq4Rcs8H7j0B4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nx2GwtyG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96FFF606A31A;
	Tue,  1 Dec 2026 04:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nx2GwtyG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796098538;
	b=aL5lu6KP7d0JBW9AOK6TQZZ7hfmOj3q+h/22FbgiNGBf0dQC6Tr6hVFmF2Bf5Y3gAx2+
	 YKyaajVyktmXLIV/8X2C36Bv8kZCaz8ZN0At3ZkGyhaqVQ11h0GgB0KVaM9epM1xHWhA+
	 5hb79nW+LI4Lhw7afB3vODUkMjK2ZoHxFwnMcJa0byBaZMtd0OldhF5w3h/XhWXvWBiZt
	 jfWAJTsxpjWp+SCskbyisN1B9qHrDO2qQqG9VAd00BA0wkCW+5mqt3NPHE95ndCZ/NTXE
	 DqAkuMb7W1W8cta/haSbVLnMvuezmBdXrX889u11IavTz4oOjLCVJSDeD/ZmIGNSI8g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796098538;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=SPaazmCpiihqV3VkvHGe4dJjELy7UatnIQ10XKyka9Q=;
	b=UQzjsfkQH16SS1gH+0eULILUHBYTOwyzVBArGP9PHuQvLZD1UHYcEY6V/aHiLGf35Wbw
	 NfBpnxy5Xu/Z6+D8ampUVZw3hk2Xw1IrHZ7MFWhMbPe1sn11zJ2FOIRgzQQS1mffQQ8h7
	 Vltg+A0wubPewoc26vwqUXMu93nWt3W7aLz1vYC6VoUqgqD0zffSQRrQYbVRVI7Ua+bq5
	 vEXCyqvKas98yqfY1PRGImcRRMHzTA3pXWey4NxleQ4ATKJgPWj1BU4IH+sfSCeocDiXK
	 O0m/EZUpqbS9egGpTZ8aVqhDeKBaipTJmLZCkSA997yLt4mAOirfhkw+zwxodSkQWDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A48FD1F00893;
	Tue,  1 Dec 2026 04:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796098538;
	bh=SPaazmCpiihqV3VkvHGe4dJjELy7UatnIQ10XKyka9Q=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=nx2GwtyGQxaEm9gmpV0wVVsnrsaJrfNgNVM0RyowXVghRXset3BnM6ponuaE/t25I
	 OCUBeOtTg8tT1gSjTzdfv3l0wpgXcDqLlrFEKVyH0Dkx9LqmGIpzT5UdcsWXsvVEeP
	 xwphe8GXZgBtY15IxA5Mx+J+R9H2j5s+XZo46u1jfK4u9yVlMvhMOzIE+F1OCZm4EE
	 7FXvzhgqq8WZyqu5BhNjgEe9uDkMhbLKv24nCvq/ae/tip/esrpRQEr4EN0JP6XZ0f
	 CyNbx3Itn0RaYDkiGcSLgpSk0kQC4oZAEIxCMzQNOrY6yV4loKCMXxOZBWNysv3ve/
	 VVrf8yrSWILmQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 03CB14EBA5;
	Tue,  1 Dec 2026 04:15:37 +0000 (UTC)
From: Zamiul Rashid via B4 Relay <devnull+zamiulrashid1.gmail.com@kernel.org>
Subject: [PATCH 0/2] HID: battery reporting for Compx and Keychron Link
 mouse receivers
Date: Tue, 01 Dec 2026 10:15:35 +0600
Message-Id: <20261201-compx-keychron-battery-v1-0-d5210d82dd67@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqEMAxA0atI1gbawjjoVcRFrHEMYiupSEW8+
 xSXb/H/DYlVOEFX3aB8SpIYCmxdgV8o/BhlKgZnXGOdsejjtmdc+fKLxoAjHQfrhe3XE03mQ+1
 soMS78iz5HffD8/wBqlE0iWgAAAA=
X-Change-ID: 20261201-compx-keychron-battery-97caad05a9f0
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-input@vger.kernel.org, 
 Zamiul Rashid <zamiulrashid1@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796098536; l=1940;
 i=zamiulrashid1@gmail.com; s=20261201; h=from:subject:message-id;
 bh=E/SzSHiMnARl1hJ3di8jwBz61N7hbJiut6Ip5U2cb4Q=;
 b=4fS+Cm2TUcHHSmRT39yu6squSXBRpKHSEBRQl0eyHioeWQhVp+0upcc6PLPjSxbZF1GD3kL7f
 1tWTVtJ3/TUC1tXMvRKx3MEUl+zCUZRjU3dQFcHPi/PCBh0cgRzrcQt
X-Developer-Key: i=zamiulrashid1@gmail.com; a=ed25519;
 pk=oNKaK24DcWwTOvR2guXezYsgZ96DsNoOCT8zLoJuows=
X-Endpoint-Received: by B4 Relay for zamiulrashid1@gmail.com/20261201 with
 auth_id=1708
X-Original-From: Zamiul Rashid <zamiulrashid1@gmail.com>
Reply-To: zamiulrashid1@gmail.com

Two common 2.4 GHz mouse receivers do not describe the mouse battery
with standard HID usages, so the battery level never reaches userspace.
Each uses its own vendor protocol. I worked both out while writing
whiskerd [1], a small userspace daemon that reads these batteries
through hidraw today. These patches move that into the kernel so the
batteries show up in UPower without extra software.

Patch 1 adds hid-compx for Compx receivers (248a:5b2f), sold with
Ajazz, Delux, Genesis, Inphic and other mice. They answer a status
query on feature report 0x0c, which the driver polls.

Patch 2 adds hid-keychron for the Keychron Link receiver (3434:d031).
It pushes the battery level in input report 0x54 when the mouse
connects or wakes, and the driver listens for it.

Both drivers register a power_supply with scope Device once the first
reading has arrived. Tested on 7.0 with an Ajazz AJ179P and a Keychron
M6: the levels match what whiskerd reads, and UPower picks them up.

One note: both receivers also expose keyboard interfaces, and the
Keychron Link a joystick, so UPower currently labels the batteries
"keyboard" and "gaming-input". That comes from UPower's sibling-type
heuristic, not from these drivers.

[1] https://github.com/Zamiul-rashid/whiskerd

---
Zamiul Rashid (2):
      HID: compx: add battery reporting for Compx 2.4 GHz receivers
      HID: keychron: add battery reporting for the Keychron Link receiver

 drivers/hid/Kconfig        |  22 +++
 drivers/hid/Makefile       |   2 +
 drivers/hid/hid-compx.c    | 330 +++++++++++++++++++++++++++++++++++++++++++++
 drivers/hid/hid-ids.h      |   2 +
 drivers/hid/hid-keychron.c | 236 ++++++++++++++++++++++++++++++++
 5 files changed, 592 insertions(+)
---
base-commit: bb9d297a5b045256691b68ddd3aedd25595f527f
change-id: 20261201-compx-keychron-battery-97caad05a9f0

Best regards,
-- 
Zamiul Rashid <zamiulrashid1@gmail.com>



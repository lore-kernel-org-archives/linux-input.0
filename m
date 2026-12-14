Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797285244;
	b=b4606Dwp/Y1802cyoN+3jgv67BPcvgPV6cwc/B/rfDV9FwbnCSYkIM/sEL4QMzgEE/PE
	 T4i0yQ36CyC/o4X1xXGeZlTzyK7dqG581KvljirHLmH92S+VqgIzTVEYTDEIN2Qzg5vfo
	 DurvORW1BpRxqN9AzVw/NWCn9qdH4B05tkbSuWFli/LrQwtidsHnbtdOFdgorzhPwqoq1
	 EMwWg4ULKI1Raznbl5piHgLmXq38O3/lRmH2PgC70S6rUGXEpxAqIIENPfJwLoUzY3Hea
	 jhOB8daUfX8VTIz1cpVGj0I2FkV20RAhXQ6rB5GmE1H3aj4vjGiG9nM1cxEHoYlzlgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285244;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=si0nXCMfCAbMzKsKwi8rGFf6vGqFyEO0+i0ugcq2twI=;
	b=jw+amMFcNK98L4b+SrDTKdobK3BpGr6GStVA7LkU3Xnb2sH5+rKZJNWiuMy4rt2ONLYA
	 QjQJrXldbQIPPqBGsxeiibQjqZqQowjdq5x2QzscTTQ+zsf4xQl4gWggXtpUYBz3KSgFY
	 TqQAdiIlruEPr9dOucgbkKgvT8W3a5pO1CLtBHltsRrgN2SGp3LHQ+x5k7IUt8BYTZ/jS
	 Bh7JXtQc1I1+LUNvuHjevK6TaesIhjLiY0S6Nt0RUVy3TjWpYKAXgcZX1jyraXClZG2kS
	 jV0uaL/L4xuKiJlt3XI2cC3K/27tA7K662yoAPk/03lNabBNHdQkTIG7Ll36B4PjedA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dedx1jyl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6789606A322
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 21:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dedx1jyl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797285244;
	b=0dEzBT+PhtraTCtNdhigy849PL+wsTNM35FXG4qoGYYW4uHOw5lcoFvBchgo6R7QGwhD
	 5ig3oX3VhXeCUG4wHdSXgNenx6DBp1ZH/W+lSLeklgsaAXCuUOugYyu0IPw37AyjqZNyq
	 /kFDGGC4e2rlm9SL3+efU1yMrxQ6k7ok+NWSWkHJcJC80BgSP63XgeTgQVuRWp4XJzH1n
	 Trgh39hneJCC2kAXx14Q4ZrMUGZB0NlrhnnReaK4HH2QrRgbz/lt7UFr4gaR5r1YBCwis
	 k6efCWpVjrSR9W/YNbMLTJxz2CgK8VwrV7T3uBsEKNez4EZpXS5/iBCpZNakRUYQizw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797285244;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=si0nXCMfCAbMzKsKwi8rGFf6vGqFyEO0+i0ugcq2twI=;
	b=c3R+wJlKjEQaL6hB0A014n9BI1kvQbx+PXzyJe1weAceu3hGM0gTbZdQoLWcvvx59dbw
	 N2261ZfP90mM24H9qBZhzPJa+MXcIoeD/uU6fJFf6lomJVQhDeqzrJmc/opWn5I+lRum/
	 syWK1gLqIUfcQRdtoV/PF9UzatK1Ml5GREE6NfdyClUZAAr6AYbG8F/MfB1nCz2ZETfkI
	 xZi2IdyU7tQHzU404th1m/HCSsmihoGyK3vmppE7o54sp+yTp3lV0H9ANzdE6QTtordBY
	 AGgtuQWt4XCx/U1lHgOtEsXt2iGhozmQi31MdHF3awMvabhpMJiXE9tFkUIbo2I9HFw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 03C431F01564;
	Mon, 14 Dec 2026 21:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797285244;
	bh=si0nXCMfCAbMzKsKwi8rGFf6vGqFyEO0+i0ugcq2twI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=dedx1jylDKI0n2G3mSDGWLGbN8e9foc1MR543MZPikCAD5nsQWfn7XuiQOUeSzdF2
	 CknQk8aC+2xdCclEo50Cs4WbUbg3AWSlNsqmSFvYj9eahK3lpnriBinWty6Toemy38
	 lX5tUeOP4Q/aV8ZbnyvKHCPPHp7FB1vx5N7ET7wsEFTwcech+dxLP4fPt0Qk59Yieb
	 DIKSJgoPnGcna06VS8opLL8czPM7aEytsohk8adXJCp0FQwDxmWKgc0JtH/NJpVvGh
	 kPuEpAftNfdnATWf/I2WPH3+peU/bf19Nz+ynIruxvGO8Eluzfdclxm1O/ObHsO+4R
	 bLhRIomM9Fy5w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5968253D5F;
	Mon, 14 Dec 2026 21:54:03 +0000 (UTC)
From: Alexandru Marc Serdeliuc via B4 Relay <devnull+serdeliuk.yahoo.com@kernel.org>
Subject: [PATCH v2 0/2] HID: asus: Support the Zenbook A14 keyboard
Date: Mon, 14 Dec 2026 22:55:03 +0100
Message-Id: <20261214-b4-hid-asus-a14-v2-0-515a167c5295@yahoo.com>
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
X-B4-Tracking: v=1; b=H4sIALdlIGsC/x3MPQqAMAxA4atIZgNN/UG9ijhUG20WlQZFkN7d4
 vgN772gHIUVhuKFyLeoHHuGLQtYgts3RvHZYI1tyVKNc41BPDq9FF12VxnqO994IoJcnZFXef7
 jOKX0ARJwjAhhAAAA
X-Change-ID: 20261214-b4-hid-asus-a14-830198d5d111
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 linux-input@vger.kernel.org, Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797285303; l=1689;
 i=serdeliuk@yahoo.com; s=20240326; h=from:subject:message-id;
 bh=IqY5AUqrBwlRt4rYaEfoNjlIs8SEd5uiAv3RgPlcJl8=;
 b=1YFDkSXxB9I4zzWP98oSw8RykdKdLvk1nWVZidOYX36o1aCgmakNuJCmcru0XU8RdO23Zd0VY
 bv/j6v8xV92DZvlrVKDgNZwghsTgOvagKH+SBfCDSPwYSxrS5m0VsC5
X-Developer-Key: i=serdeliuk@yahoo.com; a=ed25519;
 pk=aWyveUE11qfDOOlRIFayXukrNn39BvZ9k9uq94dAsgY=
X-Endpoint-Received: by B4 Relay for serdeliuk@yahoo.com/20240326 with
 auth_id=147
X-Original-From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
Reply-To: serdeliuk@yahoo.com

This adds the keyboard of the Asus Zenbook A14 (UX3407QA) to hid-asus,
with the Fn keys and the keyboard backlight.

In v1 this was a separate driver, hid-asus-ec. Jiri asked to have it as
part of hid-asus, so this series does that. Sorry that it took so long.

The keyboard part follows the Zenbook A16 support from Konrad Dybcio.

Tested on my UX3407QA with GNOME.

Fn lock does not work yet, the EC does not switch the F keys on this
laptop. Fn+Esc is only reported as a key.

Note that the airplane mode LED patch for the ExpertBook P5440FA uses
the same ID 0B05:0220 for a different device:
https://lore.kernel.org/r/20261212051522.83096-1-abu378072@gmail.com
Both can share one entry, the backlight is only set up if the device has
the report 0x5a.

Changes in v2:
- Move the support into hid-asus, no new driver and no new Kconfig
  option
- Report the new backlight level to userspace, v1 was sending fake key
  presses for this
- Enable the backlight again after a suspend
- Link to v1: https://lore.kernel.org/r/20251221-add-support-for-the-asus-hid-ec-v1-1-35d7d70fbbfc@yahoo.com

Signed-off-by: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
---
Alexandru Marc Serdeliuc (2):
      HID: asus: Add support for the Zenbook A14 keyboard
      HID: asus: Add the keyboard backlight of the Zenbook A14

 drivers/hid/hid-asus.c | 135 ++++++++++++++++++++++++++++++++++++++++++++++++-
 drivers/hid/hid-ids.h  |   1 +
 2 files changed, 135 insertions(+), 1 deletion(-)
---
base-commit: 8904c4efc91bbc1d80f86a095b3daa17079440d9
change-id: 20261214-b4-hid-asus-a14-830198d5d111

Best regards,
-- 
Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>



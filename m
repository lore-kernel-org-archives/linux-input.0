Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549194;
	b=oDO3u+L804rG2oj9P2D5IDiZSD/QX1X0tMRLnAb+gpNVr4Am0dB9orAEROjdY4kbEfnW
	 ufBFo5ECDRaHLmX3chdz2C884uO+ZW47urT6qmo4R0eXauhjZFAwkp8mP8mOLDmCCMv1v
	 t+R0Vdjs3hQx856gFYoTpUaEzCA37UfiaO/S44qjIHQ/8Ntlx71XryvjjH9Uf5EvFKtit
	 Yzy509WSDp+KGoU6AIU0V2rvBjr9K0W/YVlaHIZ/c+1QJS1Yba0SUsnq8dFFROHs1Anpg
	 RK5rCM2XbIPCSJ8Tn/aLZcG1bEev7goz555JG3r1jf0tSpKY8oJAmjJDuM82v3zwdBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549194;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=aAWcoxSJnjEreifcsHjXkFiYbGkfJXjGPbXQMlvs39Y=;
	b=vJuEbTMPKSgVCcPhrE2lkfORjFGzfn819yynPN5OJiFuleQAuxi7F8YAoYBhBUDj/WU7
	 6EUUAYjR9VfH9d6y/6wnQ35zFP0cTyArSNtGveFsPt3sjGCVdICYvyQg4UuHlK1hPvoUl
	 RUZwyaZZIjekxYr7/ipTPVfzVhISch+zjAYQHAUCZhGBYZhu3XeAvjBRvW5ut5dsDsUbs
	 /z03jkDC1MFpAAeivlWxAmP/xl0H1v1lTsxVa7XB5ploFzOTLXf3bmSdXODErYHes5ekq
	 xApi9L3QJGYIrL4irYKoO4QPXBQQ7sXF5NrlT4aF8RY6DlVMn7T8Y+4EeEoqxH0lQrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iT7IOXlm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E727606A31F
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 12:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iT7IOXlm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798549194;
	b=L8GtL0y+TSeTbON4D0mNkxMic8BfGjPCfYe+ZjFPr2wRAMKw9eMeDw6yKZQUqpmVB4da
	 428yCXo++1cBr5ZXOqQRCsn6SGX0WTOMaNYm4vAYMuloQlbSJIe9Ect8zpE/qlikmalJD
	 Nzara7lX8587pJcXlYP/I4rnlPRbCJvFlxXYjTuiOJlXHFTYLR33jNM0ZOHgr1834LqMg
	 qjaGCy6AOx+ZVhYNY3DCSrdDp1way7DhRA0g2tzafwHSzPfFGeOFCamFC4L3ycf5rdlH7
	 oHjdroFFwyDh6OH5rX3hWe8XeJxbUA9sIiLH3+Fgdc1h1rhx9s+EwZdCaS0x5D1hYnQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798549194;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=aAWcoxSJnjEreifcsHjXkFiYbGkfJXjGPbXQMlvs39Y=;
	b=MCtUUZZH+8hfoRp2XL+mr9nkqTYuuIA/B5OPd3R2tayoYtB6WeiARqgYVYpb3Ko45Jcj
	 ej6HdVdmRJOVDpC8DPGuA386wgM3scTyoXgjtNWePZH+gCbJeKr07U6Tmb/Kat8tCfRR7
	 RVoPYGH7eQPaZ1tjI5PKPI6Va8OPS7JaHWbwS9Mzt+L5gSXORAqmf/mZH/bCICGnYq5zs
	 kczklsUU1d28MDu8Rc/okwzdMZoIWePX5jP2b0PoqK1F+sLEQtoiKyQ5fkFqMCZF+NydZ
	 2vpSInR9MT3aWk0NiSDYaq05oHZiedyqsf7d0dLDK/olkMzxivyK6CRm4cHmrIP1IyQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B558C1F000D9;
	Tue, 29 Dec 2026 12:59:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549194;
	bh=aAWcoxSJnjEreifcsHjXkFiYbGkfJXjGPbXQMlvs39Y=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=iT7IOXlmDv1DDYLMQlCtTpqdldDbdTu0lFo0iVuMuT1lm5QtUi7Q1cqtOT/xMA+IZ
	 WTEYORthA36Vszg2KO/Sg8OWVkHljlPBxt+G2D6ufKmBbCkI6jeBwlZc2Dwoqs9aw1
	 KReIouNai0FUaipV8c6IDLVtmsYKiiRxK7pCvoQsWEPf63PofYygfcnT14JmbXG/Hc
	 D2sWf15+5cRtRsek7hmLS3Ap8IaCZ87nAaLaOtUkAoKSirlGyZaRFBJlIM5vLQh2ib
	 GES/v3C9jTljucHaUKcLDxPH3kAYaTCVrY8J8E9gye8YFftq4bru7efY3it79fAg4R
	 sl38H9/+ayVqA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 446A6586A2;
	Tue, 29 Dec 2026 12:59:53 +0000 (UTC)
From: Nomophobia via B4 Relay <devnull+contact.nomoworx.com@kernel.org>
Subject: [PATCH v2 0/2] HID: logitech-headset: add G325 LIGHTSPEED and full
 battery status
Date: Tue, 29 Dec 2026 14:59:52 +0200
Message-Id: <20261229-logitech-g325-v2-0-789a06b9137f@nomoworx.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrDXRoRKuIhaMUSOCtIhE3F2xf
 Iv/L/DshD2U0QWOD/GyzAEYR0BDM1tW0gUDJphrxEJNi5WNaVA2RaMSNqRNpqnLEUKzOu7l/H5
 V/dvv7ci0vRO47wfzOmc5cQAAAA==
X-Change-ID: 20261229-logitech-g325-0e5c1541cd62
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: =?utf-8?q?Filipe_La=C3=ADns?= <lains@riseup.net>, 
 =?utf-8?q?M=C3=A9ven_Car?= <meven@kde.org>, Michael Neys <michael@neys.be>, 
 linux-input@vger.kernel.org, Nomophobia <contact@nomoworx.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798549192; l=1837;
 i=contact@nomoworx.com; s=20261226; h=from:subject:message-id;
 bh=iLunkrhR/OWC101Ng5tpPGRBbP0yZVZISN2IQZDie1Y=;
 b=/LVP1oysgLIRL3NiEo1zVA2nEedSInN0XA8CBsBkU4/HcQJLwbCktvzMpAgT7N/mEJfWd0kw8
 gFMDMAYGxlBBmgrBl3dOY5J4haU7M/yOpH/gzMW7cdmlOhZkdhJ9APO
X-Developer-Key: i=contact@nomoworx.com; a=ed25519;
 pk=hQvTQc7WNSrJe3vY0txgvhr+orcqicepfVlWPN4L5S4=
X-Endpoint-Received: by B4 Relay for contact@nomoworx.com/20261226 with
 auth_id=1999
X-Original-From: Nomophobia <contact@nomoworx.com>
Reply-To: contact@nomoworx.com

This series adds battery reporting support for the Logitech G325 LIGHTSPEED
wireless headset (046d:0b21) on top of Michael Neys's PRO X3 LIGHTSPEED
series, and reports POWER_SUPPLY_STATUS_FULL when a headset returns battery
state 0x03.

Based on:
https://lore.kernel.org/linux-input/20261224-pro-x3-v2-1-be4bc7b52ed8@neys.be/

Companion systemd hwdb entry (merged):
https://github.com/systemd/systemd/pull/45641

Changes in v2:
- Rebased on top of Michael Neys's PRO X3 LIGHTSPEED v2 patch, using the
  model table and validated enum index in driver_data (fixes new_id safety).
- Changed the G325 battery request length byte from 0x0b to 0x08 (verified
  on physical G325 hardware).
- Read the 1%-resolution battery level from byte 11 (same offset as PRO X 2
  and PRO X3) and included raw request/discharging/charging/full frames in
  the commit message showing bytes 11 and 12 differing (0x36 vs 0x32).
- Listed G325 LIGHTSPEED in the drivers/hid/Kconfig help text.
- Split battery state 0x03 -> POWER_SUPPLY_STATUS_FULL into patch 2/2 and
  noted that it applies to all models handled by the driver.
- Moved the AI assistant disclosure into the commit messages (Assisted-by).
- Link to v1: https://lore.kernel.org/r/20261226-logitech-g325-v1-1-8e16bf170248@nomoworx.com

---
Nomophobia (2):
      HID: logitech-headset: add the G325 LIGHTSPEED
      HID: logitech-headset: report full status for battery state 0x03

 drivers/hid/Kconfig                |  1 +
 drivers/hid/hid-ids.h              |  1 +
 drivers/hid/hid-logitech-headset.c | 46 +++++++++++++++++++++++++++++---------
 3 files changed, 38 insertions(+), 10 deletions(-)
---
base-commit: 10db3a465715ab2cc7a65ea744918cf996b6b72a
change-id: 20261229-logitech-g325-0e5c1541cd62

Best regards,
--  
Nomophobia <contact@nomoworx.com>



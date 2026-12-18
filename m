Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797607348;
	b=3U+Qg7nHYt6tPekAO44JwaDgBkys8s4tcZ2LxU2PrKRBQbMQRjPi0gVvbjggPV+UpoCE
	 vYwpLLR332QlDm14yIplmTVsHIL6gWJS4L15j5VMqA1Li62p/yyNDlagyFcwAs4prw4KH
	 ekdiDGJvxpLGBS9u3EgKz6vCcHFy4udFj3vskQqvyR76mANYBX7t0c9KrF78MohejPzl1
	 XkaXVXLRpdyCntptRbP59kUHbcqkxdxdI9tJ/Wa5LyoGWC18tCrvNZLnHK1j5zLkF08AP
	 3GpuHxCzBEFQl51uFlpR910VWc0scOGP6eql5xWSMJAd//m7T/+BqJAn7K4+Y2h8ZvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607348;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=gYs49Yqm4/Z/s2xXB0iUydtO09AKfExoWankCd7p8HE=;
	b=Ddb53BzNdpU0ktQYiu5ZmEW6/ohhuZLzPAMGQJaUaHFbS1sTlHVhsgCLvtTRQhyXZbUz
	 z5CBaR81WnzfhB6TyrbW8EdYjtL/4WURZXGffY5MmUTOMOL6IR/NF1C9rG5vpDFcAgsnR
	 Ep6lN6sveO8QxSWpt/NEBVKzU8TOUqp6mDLczJbQUzq03AmGBJ0okLNnVPSmui2BxavCY
	 BQ7gQQjZvlOXsKxYH7ZYQ73RqXTY7Y25nZjrz0+kkMdfaaKhiHgnWnrmWLoNVuVQK0PpQ
	 DhcomrYayoywoJKLdeTwhzy9nodkzoAzRi/8Z1XHAh5hZX2QqPL8VZHY7277t/jV1Ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahX2DtYz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860F6606A696;
	Fri, 18 Dec 2026 15:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahX2DtYz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797607348;
	b=ymhWJRWEf3NovdG8sIExQZ1TlcAiZtHUP9a1zzFqDbAjFPnHsRVB2DWPwZFZOmZGkEg2
	 mKMO1MC2F17TTUrRgV00uraA/8STRRPDrmEGhQ7xISdR8TppE48AS0hvMJzF+uTx6vq6R
	 VDvvdKFI8ckxM0mwggw0ZRF84BfuR9Nu1eht8fmGMECJEIFXBd7Bj4sqBQBLjJ2u7gE3n
	 12s0iIIudtZz+8zqqm2VPgtJq9d+BQW4KhJ68/AWOXjgTKpa6jrEzdVqtSfcYplvUS+qV
	 N5Gy6KGhiAg2qH8QzYJrDjoqiZqq5Df/Q7hCerbgPaYERAUbi7UVnp7qdbz5phGJfBA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797607348;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=gYs49Yqm4/Z/s2xXB0iUydtO09AKfExoWankCd7p8HE=;
	b=DO8e+DdnMsaeyDNls/jHQFTsQF2wBK1pmjO3rqtbypxeNF+/nRv+C0bEexFiCjYCrqOA
	 Mbc3L2ASaRRrb/F9s6/7XkYi7jHC6tcHPsOUSy4CQianE5EAx7Vv11BZOhVcUI/sBTHyA
	 2yx0lHp98bf0LJZaDzCdViNa3x1yL8wNBGzqtX3hMxSB1PoGVVr3G/aROxTeF9XD9BA3m
	 mJR4/FoegjCF60++/KyJRB6XVKAupdTJ9nkLwfZB7qRJ8DttM9ipCKzLpilg9/9vQsfjH
	 RKD4oJoxPftp8OnwliAweXTYlqfP70arxnmnN29iFwpFDB0ejs/QTySBWjNJyQN5I2Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AEE5E1F000DB;
	Fri, 18 Dec 2026 15:22:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607348;
	bh=gYs49Yqm4/Z/s2xXB0iUydtO09AKfExoWankCd7p8HE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ahX2DtYzmBK/6qVOLz7roz4Vy2R/CuEW6U7SjvuGD/5E2kP1tWrs/z+PdZr4X2Ef5
	 7sYwvHVwIr+YC7mJO9dQq9u2c0uCBnZwmsyxPfbukAyIP7ehKNkLVARPZpJmp4rpPv
	 0SazNdcSKJeaHfonG4AeGkVaNboMZIjQ7vRoiH7F6YACff8nmDVL47342n/VBDgE6M
	 AHtCUTyIajJ965Yy1ZQ4biMiCBMq74n8m25RcSyj1jkvEoX6hdrj4rBKZW8C1gNO5d
	 HAC8VzcQDbso67hYMN5abxdi7oJxQpiFfygtY6WymEupTWCIQ4ikW0Ws82HNPH5mkU
	 DVGBp41W9hmiA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 397B955392;
	Fri, 18 Dec 2026 15:22:27 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH 0/2] Input: tm2-touchkey - add Samsung Galaxy S6 (zeroflte)
 support
Date: Fri, 18 Dec 2026 15:22:25 +0000
Message-Id: <20261218-input-tm2-touchkey-zeroflte-v1-0-b3bba093bcc6@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSw6CMBAA0KuQWTsJHdAQr2Jc0DrI+GlJOzUC4
 e5WXb7NWyFxFE5wrFaI/JIkwReYXQVu7P2VUS7FQDUdDJkOxU9ZUZ+EGrIb7zzjwjEMD2VsWmP
 3Xd1Tax2UYYo8yPu3n85/p2xv7PRbwrZ9AIi1CVB/AAAA
X-Change-ID: 20261218-input-tm2-touchkey-zeroflte-341b580a24bc
To: dmitry.torokhov@gmail.com, conor+dt@kernel.org, stephan@gerhold.net, 
 robh@kernel.org, krzk+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-input@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797607345; l=1001;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=WFFTDX+NnU/HKom5t5vmluTqgl/puv/U5P1DPSzZi58=;
 b=kl8l6nK69L/80hdlw5cxfTlz+1uyEYUi/kgJsEgygDsa7YT3tAtExBMG40APgo56HAxMLqohu
 vgPffSOmvTZCkovtf8H7cVrVryT3p1brLtsAGchpbzg0enEBWEfot1b
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

Samsung Galaxy S6 (zeroflte) boards use a Cypress capacitive touchkey
controller on I2C that shares register 0x03 and the regulator startup
sequence with TM2, but reports two-bit per-key press/release status
fields and omits the TM2 I2C LED control protocol.

This series adds the "cypress,zeroflte-touchkey" binding and extends
the existing tm2-touchkey driver to support it.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (2):
      dt-bindings: input: cypress,tm2-touchkey: add cypress,zeroflte-touchkey
      Input: tm2-touchkey - add support for cypress,zeroflte-touchkey

 .../bindings/input/cypress,tm2-touchkey.yaml       |  1 +
 drivers/input/keyboard/tm2-touchkey.c              | 70 +++++++++++++++++++++-
 2 files changed, 70 insertions(+), 1 deletion(-)
---
base-commit: 84dcc1f44aec1b253e71cba5bc064595fc9cc14e
change-id: 20261218-input-tm2-touchkey-zeroflte-341b580a24bc

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797608918;
	b=DBfA78gLj1hlgaojmnY1ixe4c+VMtMuoIQ0v7oYUSXyvMUe4+6Tez0rN5fderYLvAsPK
	 aAA2lWn9JJU7iGDuNYITwqV6ABA97bybm6wBqj6aKjQ1nAufZn6DV5/xFytlHITS0ncBY
	 10sUCf8ZUkVCyuA03DC6afZVjJ5HYvOFNirTGb4f/UCrfff11eFkKSE83g1XpgBkW42MZ
	 7R0nDq/LVDsAtfVQH+wvPW6L05VjSKsOAIfewQNw902n9P8m/TYPfnffwk7nubsyC0ELk
	 xJsS5mJbORldPYEr5vw+DQYGvw10Psvk2Kaz3U824lQ70uD0fLPNBunO+vuDSRcoQjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608918;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Q2zuSAZsvOlugyyUR2cl3IdCVElCt9wBakde6kih15o=;
	b=zMbTeoH7v3xvXV1zIQs+P/SY1wWOMhzGx2hfp8j0xAgybsFvCdRFkhDp07BvIoFywXYm
	 +lvwVa7bv0+7o2y6PqjNbgD8O9LaUFtnf25PgF4jggx/o4TWG30mjju1XlSZFVkJ63ON7
	 s0380n5LW7EWNWVwviodg2yvo8o+Eds8ZSyvxwWvNReQvahtGe+pS3F1Jgsm54WYvn2YC
	 4FX3LONg8skUeAiG9IkAC79v/2tmXU/y+aCcbz4VcT55ykSIjzPixVJdRfSDFc0MeZXIT
	 fWahBfESH9pL1aHf0AHKVrMEDbi+ai8Q5vPYQ1V2ESglJ8cUchnVMnqHHtThD1CtY5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmXE+DnZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2902160A5BE3;
	Fri, 18 Dec 2026 15:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmXE+DnZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797608917;
	b=FgEXrTlxt+dr16RvOBaBKIyJqrxwf7IyDLoD8F6/cwhPLL5J1TKIIRULtXIOCE3NXord
	 EPkR55XbJrHCJ0GEwXI7qAR79njrYuKUeNU+eewxdmEtelTXHkEeVnQZ92YpsSf5j/0w9
	 B/oM/qJc51XIdNneiuWFdjTAFJl2/MIiu8PZK6MQesKrfShHJYQN3d8FasEI5QUZI7r7Z
	 P0+uVnbkXN5zv015EQCMZJAhOD2RY3ejKTxd25jzzLglPpB+rM2rq50eP4QGNyQaUSonI
	 1zBSqHnEGriovJHqZChlVbY2fAeMxpSh3aTv5rxkDTgbCfMliP+mgjiOs+CHR55LScA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797608917;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Q2zuSAZsvOlugyyUR2cl3IdCVElCt9wBakde6kih15o=;
	b=G50Qx5GIfQNSgyTy0VhCazOG0y8xtqmlbkm3pM9+iDdX47RtXAzmP9/znYJ/fK6Ypy3w
	 StwyTccxS82TCwwTS9T7MuazMssw5qXWkqx+wgUUy1SsQsoa3oU2gVXO09lrcMHSUzIlj
	 fL9YK9tKFK1wn27o1IxHWSDD6AjxDrlE9OIzNTydtgSfkRgiQAdtbtV69lij5DX4AR3UQ
	 bKRnOBz1Ns+U9O7aufYoa6RtvBlEW/4K125oPSs2c+1yG8WRH5mJhuN/Pr+0xDKSVSo9i
	 RIckMvwD/eVynyOtqZQ1E0u0RYs3BjMoKInm9tMdFTmm8JbxBK2YIgQXckaX/uTqiVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C7B841F01557;
	Fri, 18 Dec 2026 15:48:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797608917;
	bh=Q2zuSAZsvOlugyyUR2cl3IdCVElCt9wBakde6kih15o=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=LmXE+DnZD7I3qY6BPEnIvHup2E4b7AiPWCI1IiZkxVQ33/SqevvIbkqdfPNKBo7/U
	 rAZ5yuMb0Y9wTzB/uA/IK7oFy32Deu0Ufe0R/Ui8IN82XgV4pHIkzGksIHbuM82b0f
	 at/jA4bvPv0/gVcmLiFvUsJIj1CunmQUVZ5w+PsgrNI55mC/qJscT9zfzexkQLNeSo
	 S/AOjzRj9rR1thZkGqZsANHGnzkNDzHETG/WYCpbfj/WhcuCR7c4Ar+PMANEiEwkuT
	 az7/wIqR/j6l60+EGvxaq1ZzYjUPuYVR9jvNCBNBKMhU/hcDOtw+xgWnfX2LeMuBuM
	 kvpPsYxFVpC5Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 50950553B8;
	Fri, 18 Dec 2026 15:48:32 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] Input: tm2-touchkey - add Samsung Galaxy S6
 (zeroflte) support
Date: Fri, 18 Dec 2026 15:48:31 +0000
Message-Id: <20261218-input-tm2-touchkey-zeroflte-v2-0-3fd597b5c092@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSw7CIBAA0Ks0s3YSh/ghXsW4EBzs+IEGBmPb9
 O6iLt/mzVA4Cxc4dDNkfkmRFBvMqgPfn+OVUS7NYNZmR4YsShyqoj4Naqq+v/OIE+cUHspIjtw
 +0MZug4U2DJmDvH/78fR3qe7GXr8lLMsHpuK3Y38AAAA=
X-Change-ID: 20261218-input-tm2-touchkey-zeroflte-1b1b7f1485f8
To: stephan@gerhold.net, robh@kernel.org, krzk+dt@kernel.org, 
 dmitry.torokhov@gmail.com, conor+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-input@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797608911; l=1384;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=hR9H5Hqy+d8VosC05zvdkuosIAaSl2mUn/wFLf+sPt0=;
 b=9DxwxYrAaQ7yX3XAFpcDWEL8kkgEtSe30bvxiJco0UI8mmM6Fhki7PnGId9t54p/ulrD6Qabk
 GFsM4WYpDDTBH8qF6B3uOnVsWAmOs0RlkRPwfQLhfRdMYX1Ux4VxBmo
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

Changes in v2:
- Explicitly match 0b01 (press) and 0b10 (release) in
  tm2_touchkey_report_bitmask() and ignore invalid 0b11 states (such as
  0xff reads during resume) instead of decoding them as phantom key
  presses; also skip input_sync() when no key state changed.
- Link to v1: https://lore.kernel.org/r/20261218-input-tm2-touchkey-zeroflte-v1-0-b3bba093bcc6@gmail.com

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (2):
      dt-bindings: input: cypress,tm2-touchkey: add cypress,zeroflte-touchkey
      Input: tm2-touchkey - add support for cypress,zeroflte-touchkey

 .../bindings/input/cypress,tm2-touchkey.yaml       |  1 +
 drivers/input/keyboard/tm2-touchkey.c              | 80 +++++++++++++++++++++-
 2 files changed, 80 insertions(+), 1 deletion(-)
---
base-commit: d89398cc2a16cd7ca54eedc5754d632280ea3cd9
change-id: 20261218-input-tm2-touchkey-zeroflte-1b1b7f1485f8

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>



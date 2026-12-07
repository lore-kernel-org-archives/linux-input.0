Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796629865;
	b=uyqyjN41I5qjum5YH+CAC39YULq+obnF6LBCMT5gJWJKyRZ21dq6D9X2/31GDoWsuLyj
	 Q3EanjYxpJjp1DHfN9hxGcBfSjQpj/A/YDwbuOwJS7Q9OVs7IpQMg8dGIUbe/Vh/BlZhf
	 9t82m8GNtpNy2n+/NGQWhc0e/jOxudFYr2x1tOcfjkMpf4SxY+OXc9Bz/Qv1igL7JEqns
	 SEMEFANGbku/YJhKf0cFgtRIxIEecUiZBdcknqFPSZRF11BIrygxVv8fCC2mlEzbfaR00
	 GnF/fkEYVjpZ/hS2dDOn6NqRumFXyok/6S+NsB9WjprCuwg/Xy7HuPIlyN4mWVyPofA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629865;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=PdS5LCBpoKTgnfpJbeuYRqeR2EFhSBfA+bnTIdEF9qQ=;
	b=hDeY+ACBTlnO9+Q3OO8WlT4lGBRJqYUEzBvxE1/DRgfUSqNuUEt74VFTL/YJ5WwMc4ZP
	 lFAWBjRtjobXRgw+LXHBtQsTUoNp0aWCQwE1MRCEsQmfFZsV0eC62Bv/T6cJf6eyk1BA+
	 oKqVXrm0TdoLZqA74r6BZ2jRoUIzC+qSr+lqalKEOTDOXcFQqIrFfuASxVmx8f4Va7gyT
	 454SsEJvMTF1Nn7SakCOTg2l1Mqoxm5BbfW2fZ1fXRydyUmyHDuAav6YeXGtnWUuc4T80
	 jGl41N2Ymg+DniffCGRmCWS3t+okf2iyX1oMCTB5qOIeoYiYnsDJZtSY6w3N1/LJz9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=SsZIv1oM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA0F606A31D
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 07:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=SsZIv1oM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796629864;
	b=fgG1fefSRWR5Udl8Dyd7BZQejY3UR61CO6QN65t6FRnRokQaHSKsQ6jhP/XhgfbYrBUU
	 +BmnbxQ/ada//ycLRK43X0UwwWEnowZOMg94CKwru/kkKnGCBCcOuh/y1szmOr4vbw+J+
	 egUE+Zkju/bI959CBY3/MoUCBFS/XBJRUoi7aIPW1iYInR4Mydh45NLqMhM88/B+SeJvs
	 uoitzB7iIQZ4z2mP5kVYVgO68jWn279F13nvSrlI7W0Oyeo+/4ewgOCbWH2aZk4eod4ub
	 4uNJotqKDhYMmpzMJLrfboXTZlouCHYRKqUlhkAdBJjO37rWYSA88c8rskN/sk3AqQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796629864;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=PdS5LCBpoKTgnfpJbeuYRqeR2EFhSBfA+bnTIdEF9qQ=;
	b=gjsrDifqiVN6oEWKZZV9IYUdQzBmgs4XVyMaCBfdjb663szw1xV6dR9H/3orcBNqDgHA
	 SfmyUohgJml1gFwHB5NfxlfvmoCQq6kIaX1QEN0WIg+cjV9wMECRL8nWqsjQM44sYldDL
	 1/cEF6K6G6a1N/0pJ7hW3yjBKRWng1t6b0H3h4plSgFWHuI+JKHW1dqcJ/F/hWcAdz375
	 7dF3SvaldJDFQyw3lfO6+pPmUMm5zmxvaLRiwfdg3dRYk3/SWhNb1LaPFUHeHX0WgSYX/
	 ODSi8xFyfZoijsLQxmTddXgr7mRls/lBoEIwn9iYMg+0/m34ptV8QYY9Bz8Em6YLYwg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 27DD71F00936;
	Mon,  7 Dec 2026 07:51:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1796629864; bh=PdS5LCBpoKTgnfpJbeuYRqeR2EFhSBfA+bnTIdEF9qQ=;
	h=From:Date:Subject:To:Cc;
	b=SsZIv1oMyj5cVwiZfZLM+PvnXElStkA7AcfKVX22Q/HNxUVpOFYmf5FvKX68vLouP
	 vcigDjz1HR6EzagfEo1dxchGkK9kxB2jb1fHxkGwS7tIIkx7HAadC/91ytNDoeCJBn
	 uh12SgjfQ5zN0M2iWGqQ1pDU69ch0k+gtn/iApXs=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ADC9A50B66;
	Mon,  7 Dec 2026 07:51:03 +0000 (UTC)
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Date: Mon, 07 Dec 2026 15:50:56 +0800
Subject: [PATCH v2] Input: atkbd - skip deactivate for HONOR XWC-P's
 internal keyboard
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
Message-Id: <20261207-honor-v2-1-cfb8cc88b8ea@linux.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12NwQ7CIBAFf6XZs5gCAY0n/6PpwcIqawwYaElNw
 78L9eZxknnzNkgYCRNcug0iZkoUfAVx6MC4m38gI1sZRC80F/2JueBDZHi2XErNe60kVPcd8U7
 r3hnGH6dleqKZ27gZjtIc4mc/yrx5/83MGWcTGqWkRIvKXl/kl/VoMcNYSvkC8oMDtawAAAA=
X-Change-ID: 20261207-honor-e8d133610653
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Hans de Goede <hansg@kernel.org>
Cc: linux-input@vger.kernel.org, Rey Sky <2649730335git@gmail.com>, 
 stable@kernel.org, Cryolitia PukNgae <cryolitia.pukngae@linux.dev>, 
 zhanjun@uniontech.com, Mingcong Bai <jeffbai@aosc.io>, 
 Kexy Biscuit <kexybiscuit@aosc.io>, kernel@uniontech.com, 
 Donglin Lyu <donglin_lyu@outlook.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796629861; l=2194;
 i=cryolitia.pukngae@linux.dev; s=20260401; h=from:subject:message-id;
 bh=135yBaRevJAGpPc8KRgGoBlUTm+q6CalKNFvLZox9pU=;
 b=G+ljGeOw8mcQc4JwaE3pscMaw5IEmAWG7wRcS367Qxdf0edaHFM0LqO+KgJoVVVQ7ZY6efkz4
 yU5dUfWpVciAu5lOiNq+4OzrXUuzP5WhE3j/Nwd33dq4w/kCMb0HhwY
X-Developer-Key: i=cryolitia.pukngae@linux.dev; a=ed25519;
 pk=kF6wBkp7j9167keuk8Q9RvPgMRPuHlJztbLy0vbJ3K0=
X-Endpoint-Received: by B4 Relay for cryolitia.pukngae@linux.dev/20260401
 with auth_id=712

After commit 9cf6e24c9fbf17e52de9fff07f12be7565ea6d61 ("Input: atkbd -
do not skip atkbd_deactivate() when skipping ATKBD_CMD_GETID"), HONOR
XWC-P, aka HONOR MagicBook Pro 16 2026's internal keyboard stops
working. Adding the atkbd_deactivate_fixup quirk fixes it.

DMI: HONOR XWC-P/XWC-P-PCB, BIOS 1.09 03/19/2026

Fixes: 9cf6e24c9fbf17e52de9fff07f12be7565ea6d61 ("Input: atkbd - do not skip atkbd_deactivate() when skipping ATKBD_CMD_GETID")
Tested-by: Rey Sky <2649730335git@gmail.com>
Cc: stable@kernel.org
Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
---
We have encountered the same issue across a vast number of HONOR-manufactured laptops—in fact, it appears to affect their entire product lineup (we have yet to find a single model that does not require this quirk). As it stands, the keyboards on these devices do not work out-of-the-box with the kernel. Should we consider applying this quirk to the entire HONOR brand, rather than waiting for individual user reports and adding them one by one?

Cc: zhanjun@uniontech.com
Cc: Mingcong Bai <jeffbai@aosc.io>
Cc: Kexy Biscuit <kexybiscuit@aosc.io>
Cc: kernel@uniontech.com
Cc: Donglin Lyu <donglin_lyu@outlook.com>
---
Changes in v2:
- oversight
- Link to v1: https://patch.msgid.link/20261207-honor-v1-1-bec5533ede5d@linux.dev
---
 drivers/input/keyboard/atkbd.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/input/keyboard/atkbd.c b/drivers/input/keyboard/atkbd.c
index 019cfa8553f9..9e77abcf6031 100644
--- a/drivers/input/keyboard/atkbd.c
+++ b/drivers/input/keyboard/atkbd.c
@@ -1919,6 +1919,14 @@ static const struct dmi_system_id atkbd_dmi_quirk_table[] __initconst = {
 		},
 		.callback = atkbd_deactivate_fixup,
 	},
+	{
+		/* HONOR MagicBook Pro 16 2026 */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "HONOR"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "XWC-P"),
+		},
+		.callback = atkbd_deactivate_fixup,
+	},
 	{
 		/* HONOR MagicBook Pro 14 2026 */
 		.matches = {

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-honor-e8d133610653

Best regards,
--  
Cryolitia PukNgae <cryolitia.pukngae@linux.dev>



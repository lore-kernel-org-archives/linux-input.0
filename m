Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796764600;
	b=Fm+5ZU1no2KBKt0uP5PZhNNs8EMAVyiyccKvtiGmRjZdEH6K5FbzYymf0CPaeRJQKck0
	 MTa/zN/ptCvoLPHY/iZthXe8sIxTBnc63TRP5CRBkSfF8zNmu3KvxanSYgFreshEGNkH4
	 dmSwl7yrp3+aRWgi6MSu+jGEUzyWWmv7HTOKm+PYnPa/qpXHifK0ZzOLD3kVk9Q1wwXdr
	 yhuEYq4kBbnzZONNOyY4fykcmvp1Rq0dNZuNCEroq6a5+N9e4tf97x2carQkjTnunBYZK
	 a5u/c2mefJRMj4NjJmUgHnUp12WKJbUL+6c+jJmpB/9a5xFmW3ohJQ2ktfuWXLM9vDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764600;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cl6d13eYtdRdobrJrwsKnWzyjUShfElt5Q11Mpp/Pxo=;
	b=B677RZ3p5b2SMXwdpq8a1hAhRVdy+syreHXtV2wbFgMhBnmt6MIEy/fjOaoRbHW9Q8wh
	 w9jsyoOwMfsA5RfQ/eD5LV2MGrWV5w8W1s/P783K+LVBF0EhX85ov/ngIXMo38UGgucUk
	 aYB7GqRKelAsWvXcZiB27WsSW+g5Xb5D/Sx23lEVQwemojiXyPJDvMH/dojpOxgVWZRht
	 BAJhzJrNy8jCL7OMKq3e7Xb/ZvK4UAG3MUU39qY7xgAfDp5zw75hNzfBpWXLvRWfzlPI/
	 t5fwpOdazislXyzx0KvWAcMrgaWzWHbQapveaRU3kDlrzllfXHzTE3q+xLxWzBUY6kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFPor5bi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 988D7606A31D;
	Tue,  8 Dec 2026 21:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFPor5bi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796764600;
	b=HHw1Bjic6+cjzbEsHsLNnYt+VwV8y/mpKHg5civJ4ru+Pt5FKgC6b6ESRCsISfyjTPKh
	 YvazUZvj31E431Gw+hbzawIM6GCSIQkzdncaKEZHGYeEAEWR/hhg4+aXjWLzb+VKrDlho
	 8c6DkNSpWcH7wakWZ8/IXY3roTZVpCF4G5OLVuxFizSjA94bMfUiZ1OHzIVPwCHb0gNu7
	 UuC10XQtuYcBqFsnqxDVAOCo0qmbvnDetOknbLTL9ELId1mDrc1cyn69Z4F0sygES5ruF
	 fuunKduIvGFTEeDlChMneV3Mzl/Y3dwNr1aI1dmpwmAxWQFxCeGf50iW3gg9md/MjIg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796764600;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cl6d13eYtdRdobrJrwsKnWzyjUShfElt5Q11Mpp/Pxo=;
	b=ws0lmwumEJN22JsPZ8jwwx7EAXVKE1YG0tLKRJloBliJ7XBWLa+55glghYJX9RdyY5Fs
	 SgVzndg569ioLR2VLYWDJOf11neK4/2la0JBudp1v2ADIzcmFYzTlc8dsq+GagMa/aFzU
	 xKgZcpgyRmkCK6DcOePjAASmGAG2gN4UsSruH7gVKuJf3o6AEkjg9HdtIKUgwWXn/Q96y
	 oG6k7GK8mnQ82XZbTaKqrpgU9hn9uHMNx1skCECxEIBzH7CdMn3HA14PSih3L70n7sFrA
	 jSTgePxWF+nstvPx1bk5ju/6DtCq2yK5GNK4Kcx8ySquhWarCt43CFKtMV8bYySZyOw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 86EBD1F0092B;
	Tue,  8 Dec 2026 21:16:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764600;
	bh=cl6d13eYtdRdobrJrwsKnWzyjUShfElt5Q11Mpp/Pxo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=bFPor5biFMBhAUb17CbDH9TXmxMWGK/KrbYsfdzv1hzYOTod/ToTC9KPz5K3FhGVI
	 MIF+/1xtOCG1T8i0233Byd40Hq1b8TWX/KFXSf5+31DPAq1HNC/Pdh/6YsQkClWMAp
	 G7Ygkd2hkY4X3y9pbd5Fwsaw4gP65FU8fxHlLFNbKWSsSJqK45T4woyo7w0TFjIle3
	 jYsGxJrTLNFyecq7ngEvtVCOIdKmCHP5o2YeSgtOaJJiB3dAi99fokw9LGfnZtOwQf
	 3Qpu5HRjf48INMnq65EHU2MPTYbtlyspYgo+KcNGWXdnIz2bPfCqloSk6aEQPishC4
	 UC1T7zmgbuyCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 151A4515C8;
	Tue,  8 Dec 2026 21:16:39 +0000 (UTC)
From: Mohammadreza Hendiani via B4 Relay <devnull+reza.hendiani.de@kernel.org>
Date: Tue, 08 Dec 2026 22:16:31 +0100
Subject: [PATCH] HID: Intel-thc-hid: Intel-thc: Copy every page of a read
 DMA frame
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
Message-Id: <20261208-sp9-101-thc-sg-copy-v1-1-bfd750976b45@hendiani.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MTQqEMAxA4atI1gaaOvh3FXHhZFLNRksjooh3t
 8zyW7x3g0lSMeiLG5IcarqtGVQWwMu0zoL6ywbvfE3etWixQ3KE+8JoM/IWL2zcp6JvYA5SQy5
 jkqDn/zqMz/MCQ2Oc8WUAAAA=
X-Change-ID: 20261208-sp9-101-thc-sg-copy-70431bfccfe6
To: Even Xu <even.xu@intel.com>, Xinpeng Sun <xinpeng.sun@intel.com>, 
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Mohammadreza Hendiani <reza@hendiani.de>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796764597; l=3485;
 i=reza@hendiani.de; s=20261208; h=from:subject:message-id;
 bh=VoHr3mOSgxb5LL0k9Tub7bk5IISU5rkYMfg8UDK6VkE=;
 b=44F0Qc0PU4sBY4JWTQIzfFlx/A7JxsiF6Yc394Ro0J/JDeqjO6nSYJ0ATL/P7qmlTPfwuo8fk
 cRnbVrZHliXCU58NKyztlPP9rJYkmCoH9O5vYHtXXLU3j4H2CWk/F9n
X-Developer-Key: i=reza@hendiani.de; a=ed25519;
 pk=Lr9XL4yor4Ft3kccyRWh4OOCBvUgoohhGf7yQ5DPw+U=
X-Endpoint-Received: by B4 Relay for reza@hendiani.de/20261208 with
 auth_id=1808
X-Original-From: Mohammadreza Hendiani <reza@hendiani.de>
Reply-To: reza@hendiani.de
Content-Transfer-Encoding: 7bit

From: Mohammadreza Hendiani <reza@hendiani.de>

read_dma_buffer() passes the number of PRD entries a frame used, as
returned by calc_message_len(), to sg_copy_to_buffer() as the number of
scatterlist entries to copy from. The PRD entries are built from the DMA
segments of the mapped list, while the list has one entry per page. With
an IOMMU, dma_map_sg() may merge pages into one segment, so a frame that
ends in the first PRD entry can span several pages. Only the first page
is then copied, the read fails with "Copied 4096 bytes instead of
requested ...", and the frame is dropped. Frames of up to one page are
not affected. This was seen with the frames of the IPTS mode that is
under review on linux-input; no report for the quickspi or quicki2c
drivers is known.

Copy from all pages of the list instead; mes_len bounds the copy, and
max_packet_size bounds mes_len.

Commit 0e13150c1a13 ("HID: Intel-thc-hid: Intel-thc: fix dma_unmap_sg()
nents value") fixed the same mix-up of pages and segments for the unmap.

Fixes: a688404b2e20 ("HID: intel-thc-hid: intel-thc: Add THC DMA interfaces")
Signed-off-by: Mohammadreza Hendiani <reza@hendiani.de>
---
Found while testing the IPTS mode that is under review on linux-input
(intel-ipts v11), whose frames can be larger than one page. The quickspi
and quicki2c paths read through the same function, so they are affected
whenever a frame is larger than 4 KiB and the IOMMU merged the pages.

Tool use (Documentation/process/generated-content.rst): Claude Code
with Claude Opus 5.5 traced the "Copied 4096 bytes instead of requested"
error to this line, wrote the change and the commit message, searched
intel-thc-hid for the same mix-up of pages and DMA segments (the other
users are correct: the PRD fill walks the segments, the unmap and the
TX copy use the page count), and ran checkpatch and W=1 builds with gcc,
clang and sparse.

I tested this on my Surface Pro 9 together with the intel-ipts v11
series. Without this patch, using the pen dropped frames with
"Copied 4096 bytes instead of requested 4404". With the patch, the
error is gone: touch and pen work, also tested after ten suspend and
resume cycles.

Written with the help of an AI coding assistant (Claude Code).
I reviewed the change and tested it myself.
---
 drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
index c80ef8c2057..28b79094674 100644
--- a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
+++ b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
@@ -640,8 +640,14 @@ static int read_dma_buffer(struct thc_device *dev,
 		return -EMSGSIZE;
 	}
 
+	/*
+	 * nent counts PRD entries, which follow the DMA segments; with an IOMMU
+	 * one segment can span several pages of the CPU list. Walk all pages
+	 * and let mes_len bound the copy.
+	 */
 	sg = read_config->sgls[prd_table_index];
-	ret = sg_copy_to_buffer(sg, nent, read_buff, mes_len);
+	ret = sg_copy_to_buffer(sg, read_config->sgls_nent_pages[prd_table_index],
+				read_buff, mes_len);
 	if (ret != mes_len) {
 		dev_err_once(dev->dev, "Copied %zu bytes instead of requested %zu\n",
 			     ret, mes_len);

---
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
change-id: 20261208-sp9-101-thc-sg-copy-70431bfccfe6

Best regards,
-- 
Mohammadreza Hendiani <reza@hendiani.de>



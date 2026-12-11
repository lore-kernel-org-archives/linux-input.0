Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997738;
	b=e4au4dvoWDEN8jTvpple7FPglsc8F4ZGToJgntxHO335ZC0ITzKUkmYfxM19cJsf5Rce
	 Xwtsef47c2lZs47jmTuqzZXj3CDxHvRtVNXvzDnDabezv/OvCF3uqb4o1+B9XQ/wQ1aZt
	 97xd/ppmWwTtzjsLRHUuC2EvErFOpw1JcFuDfFqkBPtRYoWD8sJCbGEudULMR3ypvSXMk
	 fN16PSbIfr1VokcaNyeJKuNp3qDpuVaZC+XO/nF9GvlJqNmXjnnjvJkC7Lp+Ro0wQK97/
	 7WYcb31K6eBZVf4NoK8bUJBH1jmNRCO9dMfvDdvG7djwKh9gm4kkL2u96fAhMIwds9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997738;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=a4UH7HX7dA6iMQYDvtW7kBRg2+G88TOpo+9Q9iqI6Ow=;
	b=a97mAMZADWZ3hAYC8gLKOtYb+ZH4baDKc47nQGYInPcMaiZAWotvc4TXNlcs66mcihSr
	 XbjOJlNiv2Gm6oDmX++uRfIY5VV6dMBF/xehpeUPrlt169lLYuRQBVZ9HIN1tiFE+bqNm
	 APag/eZkqhl7WQ5Q2ckmJQ12qA9GUhhXJXDo98srYACPNnI71odg3ZDMwlMPcTZF22WT8
	 h6sNZRysiPdjSIsK7UoYRvSq0nHqXodpd96DFajrjwztHTJPjQT9L6L2FOlYDJXsM0Lsv
	 IfkkXYMSJ76ZfPZ2+oLk78FX8SFmBIOPpZ86KjzysF/oYig6BXWvXwxuRL1EUNaBEZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHnR7FHr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F25A0606A31A;
	Fri, 11 Dec 2026 14:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHnR7FHr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796997737;
	b=y7EOSNQwrw3+LWxGI8/9RhY0hQwYk1q0W4S6uHvHTywl7IVFTbng2DaRNXLuYaWvz8oA
	 at98sjLfyUBKPRCxJEaBwe+lFEAaFVlYklLlhuIT5NnJJmVVNQaFUQsrCXTa+eII1xqGg
	 oMIcsj31iDadysKJsnmy6QDvOreyvO2uI7/XXYhh2GmG0GiAbGkLp5aAx+tg7aX7wN12U
	 Dcw9HnpyL6yheg1LjperZWCccDbxYCOpnilEoOj7sP+httAxT3YkOuIryS3GRh9pzd9P9
	 HXGqJ0D6xtJM9GbwZx7uC8iKUrNuZ+eXuC3I0RHF7ZspXcnLqxUo3e27HkqAYaX3CTQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796997737;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=a4UH7HX7dA6iMQYDvtW7kBRg2+G88TOpo+9Q9iqI6Ow=;
	b=ErzuSAGNcJ0NUPZvXiLjwgLLHfz3pOyI4L6hXE6RzY9Dx1UIOTAstaQCVcZnRWQzGBOQ
	 1KoWHOWRkjFN9KZdZl0XUd1uu81ZO0g5fs939B/WU2X9TW8cFI6ZoLsWEC1gOPlnI71lv
	 FuSOqrp56OzWC1J5M0zU3kxzCR/UBr/VjenaJPXe4yp7r9Jz9Dz7r7YHsQN7keu8V/cTC
	 nYS8gFvH5BT9jq9x6Bzn71Vd1gFUidLvQMipMoZxCvjm07nm4bBaJp6GA6R2Kwat/uSKl
	 3cm8VXwJaCsDkl5i66st40dxY/IpG8uGMvy7kXISAzBAGHZqW5kYXt8gxCPjicfi9sA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 58D181F0093B;
	Fri, 11 Dec 2026 14:02:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997737;
	bh=a4UH7HX7dA6iMQYDvtW7kBRg2+G88TOpo+9Q9iqI6Ow=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=FHnR7FHrSPcY2XNpoSqy4x38Ns36U79iJk/ll7TU4qlHXRx9e1X3rFfSX9xyjGVBR
	 Q17+As7/kbaAYlgz0CsXDx/LFdAIE577QN/JT6lXXDKdgh53ZSUknlNQ1Zmwf2LcS7
	 o7oiLjOKYLsH1+1bl/fcrXDaGyvVXjGYPkElCAzDIibBDSUnWXEzIrpL/aryK4xCir
	 QdMn0/NXbhMoZUkw46riz/p2oHBL8tVy0Cbky0RHUihqJrQWjjMBRJSeV0s2/W3R5t
	 uAiPXje1wW775/fh59DHzZ7HXmRaMY2eiAeCM7DW9rL/eTGrpdN1wtvoVF1BKnSid8
	 AEDWfuWTz+3Uw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A985452846;
	Fri, 11 Dec 2026 14:02:15 +0000 (UTC)
From: Mohammadreza Hendiani via B4 Relay <devnull+reza.hendiani.de@kernel.org>
Date: Fri, 11 Dec 2026 15:01:50 +0100
Subject: [PATCH v2] HID: Intel-thc-hid: Intel-thc: Copy every page of a
 read DMA frame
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
Message-Id: <20261211-sp9-101-thc-sg-copy-v2-1-760842325c8d@hendiani.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NSw6DMAwFr4K8rqs45VNY9R4VC0gc4k1ACUJFi
 Ls35QBdzkhv3gGJo3CCrjgg8iZJ5pBB3wowfggTo9jMoJWuSasnpqVFUoSrN5gmNPOyY6PKB43
 OGMc15OUS2cnnqr77zF7SOsf9OtnoZ//3NkLC0dmmUm1Tj2X18hysDEHulqE/z/MLxcczZLgAA
 AA=
X-Change-ID: 20261208-sp9-101-thc-sg-copy-70431bfccfe6
To: Even Xu <even.xu@intel.com>, Xinpeng Sun <xinpeng.sun@intel.com>, 
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Mohammadreza Hendiani <reza@hendiani.de>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796997735; l=5186;
 i=reza@hendiani.de; s=20261208; h=from:subject:message-id;
 bh=uR6EELXTlTrDe6eXeUtm93L3IOt08vymLV7zMAeWgU8=;
 b=L8Wq2EljeJqdNQaJs588efXKl7jVHtG72E2KJt+UWRUjbTnVi0mPaCYDgIPFBYJ1bM7SGwxFn
 oNwD4wqVzHuCzVtm9/q77+Q9Q7NZ/WdcS0nAgIyjjTrCP3MSmWoZvQu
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
max_packet_size bounds mes_len. calc_message_len() then no longer needs
to return the number of PRD entries; drop that output.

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
Changes in v2:
- Drop the PRD entry count that calc_message_len() returned through a
  pointer: nothing reads it after this change (Sashiko review).
- Reword the code comment, which named that count.
- Sashiko also noted that read_dma_buffer() and write_dma_buffer() have
  no dma_sync_sg_for_cpu() or dma_sync_sg_for_device() calls. That is
  older than this patch and is not changed here
- Link to v1: https://lore.kernel.org/r/20261208-sp9-101-thc-sg-copy-v1-1-bfd750976b45@hendiani.de
---
 drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
index c80ef8c2057..de5325192a5 100644
--- a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
+++ b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
@@ -456,7 +456,7 @@ static int calc_prd_entries_num(struct thc_prd_table *prd_tbl,
 	return 0;
 }
 
-static size_t calc_message_len(struct thc_prd_table *prd_tbl, u8 *nent)
+static size_t calc_message_len(struct thc_prd_table *prd_tbl)
 {
 	size_t mes_len = 0;
 	unsigned int j;
@@ -467,8 +467,6 @@ static size_t calc_message_len(struct thc_prd_table *prd_tbl, u8 *nent)
 			break;
 	}
 
-	*nent = j + 1;
-
 	return mes_len;
 }
 
@@ -619,7 +617,6 @@ static int read_dma_buffer(struct thc_device *dev,
 	struct thc_prd_table *prd_tbl;
 	struct scatterlist *sg;
 	size_t mes_len, ret;
-	u8 nent;
 
 	if (prd_table_index >= read_config->prd_tbl_num) {
 		dev_err_once(dev->dev, "PRD table index %d too big\n", prd_table_index);
@@ -632,7 +629,7 @@ static int read_dma_buffer(struct thc_device *dev,
 	}
 
 	prd_tbl = &read_config->prd_tbls[prd_table_index];
-	mes_len = calc_message_len(prd_tbl, &nent);
+	mes_len = calc_message_len(prd_tbl);
 	if (mes_len > read_config->max_packet_size) {
 		dev_err(dev->dev,
 			"Message length %zu is bigger than buffer length %lu\n",
@@ -640,8 +637,14 @@ static int read_dma_buffer(struct thc_device *dev,
 		return -EMSGSIZE;
 	}
 
+	/*
+	 * The PRD entries follow the DMA segments, and with an IOMMU one
+	 * segment can span several pages of the list: walk all its pages and
+	 * let mes_len bound the copy.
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



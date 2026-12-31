Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682661;
	b=Yevp4/zgAjqn+2W8GwknQ8T3+pPJambBBc/BCLznBDo4RGKzsMRqEEhH3qZH2DzvzLJE
	 JhSyEnExlIQKrdbCHDTiPNh0Cy2Le5HGkwriobLP+qk66TLUu91wdNNqrB7XfZOSFjiZ/
	 qjmI9AgDb1G3EM4T7kMP4PK4zonlfRJoZCNHsbqdDa3MPCZNVljJFbi5xg/mxSpEfUUMb
	 us6LgWVGszlAkdSdifL2wd8htuOedoRLRvFwLrQ4MtpedgHj1FT/gESiSxXGbyFr4f+KS
	 8d65kSgtBdcCZ5WSmmBnJnkB/h+YhDeHT6Ikbr8NNFDGVp0d3Wdixc3fyICFJ6MkQnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682661;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=kMgG/OS05i1pjHtlxdaUCzpsmREdwKQApQ8Fg+nWEd8=;
	b=sRxH2gZQmOt/1SmUJ9FoBu9Xq26F266b6ZqlyCa8B8/FRKYF87vIM9tNZY/7qkbEtvhj
	 7EW3J/LGYAKtpDVGqDSwZWHIDjsMRHg8rippwuGQckEwZRIcO4XqMPC+p91VeN2sZVA+Q
	 J/0Wnm/oLZWa96ja2g7vOBveb/yeVFx07EWbbUeaj8Des5Z5yUzNs128luykRQ5Sbe4tG
	 qEqBjq46ohZpmbGcOhyy4S6R1RnTRaUknX+9zV3qifAXQNWvDOWvLIObp3EzXLsKlIo5S
	 ww7K/KuGRhsKTZxBDGysCAhz67dkQES8b+jeGzIVfSotGBFNo7+fVePCEZpm9+eQyfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WWZ91Ybe;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9975606A31F
	for <linux-input@vger.kernel.org>; Thu, 31 Dec 2026 02:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9975606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WWZ91Ybe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=kM
	gG/OS05i1pjHtlxdaUCzpsmREdwKQApQ8Fg+nWEd8=; b=WWZ91Ybe4LJehkMp64
	iFjuWaDa2sXABhj2hW1rx3vnD4MHwLps5D2yl83CW6ML6EV5Py2ctnIqwx4mm9Zs
	RMRvmoZ38Ste/3PEzySBbHtPwwysrrqXmuV3BoRjxTjsyOHHBujYhJro1hb3gplN
	SLiPmxqklJ/kmyQgUMDUu63Js=
Received: from shaos-yushu.wingtecher.com (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3f6IhuDVr8VM0Rg--.64877S2;
	Thu, 31 Dec 2026 10:04:18 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: dmitry.torokhov@gmail.com
Cc: guozh23@xiaopeng.com,
	linux-input@vger.kernel.org
Subject: [PATCH] Input: xen-kbdfront: bound the backend producer distance
Date: Thu, 31 Dec 2026 02:04:17 +0000
Message-Id: <20261231020417.1225821-1-shawnq1@163.com>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3f6IhuDVr8VM0Rg--.64877S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZF1fJFW3WFyrZr17Wr1rWFg_yoW5Jr18pF
	Z8tryFkw40yF43twnFqa4jvFyYy3Z3Jay5Kw47X3yvvF17KFZ5Jr92gry7tF4DZw4rWwn8
	tw4jgr4a9ay8Aw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UBpBfUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzwJebGs1uCJOfwAA3K

The Xen keyboard frontend trusts the backend-provided in_prod counter and
loops until it catches up with in_cons. Although ring references wrap at
the ring length, a producer-consumer distance larger than the ring makes
the IRQ handler process the same slots repeatedly and can keep the guest
in interrupt context for billions of iterations.

Reject a distance larger than the ring capacity and discard that backlog
before notifying the backend. Unsigned subtraction preserves valid counter
wraparound.

Fixes: 4ee36dc08e5c ("xen pvfb: Para-virtual framebuffer, keyboard and pointer driver")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: With CONFIG_XEN=y and CONFIG_INPUT_XEN_KBDDEV_FRONTEND=y, drivers/input/misc/xen-kbdfront.o builds. An AddressSanitizer/UndefinedBehaviorSanitizer counter model accepts empty and valid-wrap cases and rejects distances 52 and UINT32_MAX for the 51-entry ring; checkpatch, apply, and whitespace checks passed.
Reproduction: https://gist.github.com/shaos26/d417efd498a0400e9acc7596969c48c1

 drivers/input/misc/xen-kbdfront.c |   18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/input/misc/xen-kbdfront.c b/drivers/input/misc/xen-kbdfront.c
index 25279aba6bc7..a9a98b9c35c7 100644
--- a/drivers/input/misc/xen-kbdfront.c
+++ b/drivers/input/misc/xen-kbdfront.c
@@ -187,14 +187,24 @@ static irqreturn_t input_handler(int rq, void *dev_id)
 	struct xenkbd_page *page = info->page;
 	__u32 cons, prod;
 
-	prod = page->in_prod;
-	if (prod == page->in_cons)
+	prod = READ_ONCE(page->in_prod);
+	cons = READ_ONCE(page->in_cons);
+	if (prod == cons)
 		return IRQ_HANDLED;
+	if (prod - cons > XENKBD_IN_RING_LEN) {
+		pr_warn_ratelimited("input ring overrun: prod %u cons %u\n",
+				    prod, cons);
+		/* Drop the corrupt backlog before asking the backend to retry. */
+		mb();
+		WRITE_ONCE(page->in_cons, prod);
+		notify_remote_via_irq(info->irq);
+		return IRQ_HANDLED;
+	}
 	rmb();			/* ensure we see ring contents up to prod */
-	for (cons = page->in_cons; cons != prod; cons++)
+	for (; cons != prod; cons++)
 		xenkbd_handle_event(info, &XENKBD_IN_RING_REF(page, cons));
 	mb();			/* ensure we got ring contents */
-	page->in_cons = cons;
+	WRITE_ONCE(page->in_cons, cons);
 	notify_remote_via_irq(info->irq);
 
 	return IRQ_HANDLED;

